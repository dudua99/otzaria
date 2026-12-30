// Temporary (winreader30, not for a PR): MSAA (IAccessible) walk, the interface the
// Flutter Windows engine exposes when it is built without FLUTTER_ENGINE_USE_UIA.
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Text;
using Accessibility;

public static class M {
  [DllImport("oleacc.dll")] static extern int AccessibleObjectFromWindow(IntPtr hwnd, uint id, ref Guid iid, [MarshalAs(UnmanagedType.Interface)] out object o);
  [DllImport("oleacc.dll")] static extern int AccessibleChildren(IAccessible p, int start, int count, [Out] object[] children, out int obtained);
  [DllImport("oleacc.dll", CharSet = CharSet.Unicode)] static extern uint GetRoleText(uint role, StringBuilder sb, uint max);
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] public static extern IntPtr FindWindowEx(IntPtr parent, IntPtr after, string cls, string name);
  static string Clip(object o) {
    var s = (o == null ? "" : o.ToString()).Replace('\t', ' ').Replace('\r', ' ').Replace('\n', ' ');
    return s.Length > 90 ? s.Substring(0, 90) + "..." : s;
  }
  static string Role(object r) {
    if (r is int) { var sb = new StringBuilder(128); GetRoleText((uint)(int)r, sb, 128); return sb.ToString(); }
    return Clip(r);
  }
  static string States(int st) {
    var l = new List<string>();
    if ((st & 0x1) != 0) l.Add("unavailable"); if ((st & 0x2) != 0) l.Add("selected"); if ((st & 0x4) != 0) l.Add("focused");
    if ((st & 0x10) != 0) l.Add("checked"); if ((st & 0x200) != 0) l.Add("expanded"); if ((st & 0x400) != 0) l.Add("collapsed");
    if ((st & 0x8000) != 0) l.Add("invisible"); if ((st & 0x10000) != 0) l.Add("offscreen"); if ((st & 0x100000) != 0) l.Add("focusable");
    if ((st & 0x200000) != 0) l.Add("selectable"); if ((st & 0x40) != 0) l.Add("readonly"); if ((st & 0x400000) != 0) l.Add("linked");
    if ((st & 0x80000000) != 0) l.Add("haspopup");
    return string.Join(",", l.ToArray());
  }
  public static IAccessible Root(IntPtr hwnd) {
    var view = FindWindowEx(hwnd, IntPtr.Zero, "FLUTTERVIEW", null);
    if (view == IntPtr.Zero) view = hwnd;
    Guid iid = new Guid("618736E0-3C3D-11CF-810C-00AA00389B71");
    object o; int hr = AccessibleObjectFromWindow(view, 0xFFFFFFFC, ref iid, out o);
    return o as IAccessible;
  }
  static string Line(IAccessible a, object child, int d) {
    string name = "", role = "", state = "", value = "", desc = "", act = "", help = "", loc = "";
    try { name = Clip(a.get_accName(child)); } catch { }
    try { role = Role(a.get_accRole(child)); } catch { }
    try { var s = a.get_accState(child); state = s is int ? States((int)s) : Clip(s); } catch { }
    try { value = Clip(a.get_accValue(child)); } catch { }
    try { desc = Clip(a.get_accDescription(child)); } catch { }
    try { act = Clip(a.get_accDefaultAction(child)); } catch { }
    try { help = Clip(a.get_accHelp(child)); } catch { }
    try { int l, t, w, h; a.accLocation(out l, out t, out w, out h, child); loc = l + "," + t + "," + w + "x" + h; } catch { }
    return string.Join("\t", new string[] { d.ToString(), role, name, state, value, desc, act, help, loc });
  }
  public static string Walk(IntPtr hwnd, int max) {
    var sb = new StringBuilder();
    sb.AppendLine("depth\trole\tname\tstate\tvalue\tdescription\tdefaultAction\thelp\tlocation");
    var root = Root(hwnd);
    if (root == null) { sb.AppendLine("# no IAccessible"); return sb.ToString(); }
    int n = 0;
    var st = new Stack<KeyValuePair<IAccessible, int>>();
    st.Push(new KeyValuePair<IAccessible, int>(root, 0));
    while (st.Count > 0 && n < max) {
      var kv = st.Pop(); n++;
      sb.AppendLine(Line(kv.Key, 0, kv.Value));
      int count = 0; try { count = kv.Key.accChildCount; } catch { }
      if (count <= 0) continue;
      var kids = new object[count]; int got = 0;
      try { AccessibleChildren(kv.Key, 0, count, kids, out got); } catch { }
      for (int i = got - 1; i >= 0; i--) {
        var c = kids[i] as IAccessible;
        if (c != null) st.Push(new KeyValuePair<IAccessible, int>(c, kv.Value + 1));
        else { n++; sb.AppendLine(Line(kv.Key, kids[i], kv.Value + 1)); }
      }
    }
    sb.AppendLine("# nodes=" + n);
    return sb.ToString();
  }
  public static string Focus(IntPtr hwnd) {
    var root = Root(hwnd);
    if (root == null) return "no IAccessible";
    object f = null; try { f = root.accFocus; } catch (Exception ex) { return "accFocus error " + ex.Message; }
    if (f == null) return "accFocus=null";
    var fa = f as IAccessible;
    if (fa != null) return Line(fa, 0, 0);
    return Line(root, f, 0);
  }
  public static int Count(IntPtr hwnd) {
    var s = Walk(hwnd, 20000);
    int i = s.LastIndexOf("# nodes=");
    return i < 0 ? -1 : int.Parse(s.Substring(i + 8).Trim());
  }
}
