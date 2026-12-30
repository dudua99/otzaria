// Temporary (winreader30, not for a PR): native UI Automation (UIA3 COM) walker.
using System;
using System.Collections.Generic;
using System.Text;
using Interop.UIAutomationClient;

public static class U3 {
  static CUIAutomation8 a = new CUIAutomation8();
  static string Clip(object o) {
    var s = (o == null ? "" : o.ToString()).Replace('\t', ' ').Replace('\r', ' ').Replace('\n', ' ');
    return s.Length > 90 ? s.Substring(0, 90) + "..." : s;
  }
  static string P(IUIAutomationElement e, int id) {
    try { var v = e.GetCurrentPropertyValue(id); return v == null ? "" : Clip(v); } catch { return "ERR"; }
  }
  static readonly int[] PatIds = { 30031, 30041, 30028, 30036, 30043, 30034, 30040, 30033, 30090, 30037 };
  static readonly string[] PatNames = { "Invoke", "Toggle", "ExpandCollapse", "SelectionItem", "Value", "Scroll", "Text", "RangeValue", "Legacy", "Selection" };
  public static string Line(IUIAutomationElement e, int d) {
    var pats = new List<string>();
    for (int i = 0; i < PatIds.Length; i++) { if (P(e, PatIds[i]) == "True") pats.Add(PatNames[i]); }
    string rect = "";
    try { var r = e.CurrentBoundingRectangle; rect = r.left + "," + r.top + "," + (r.right - r.left) + "x" + (r.bottom - r.top); } catch { }
    string legacyRole = P(e, 30095), legacyState = P(e, 30096), legacyAction = P(e, 30100);
    return string.Join("\t", new string[] {
      d.ToString(), P(e, 30003), P(e, 30004), P(e, 30005), P(e, 30011), P(e, 30012), P(e, 30010), P(e, 30009), P(e, 30008), P(e, 30022), rect,
      P(e, 30013), P(e, 30026), string.Join(",", pats), P(e, 30086), P(e, 30070), P(e, 30079), P(e, 30045), P(e, 30135), P(e, 30173), legacyRole, legacyState, legacyAction, P(e, 30159) });
  }
  public const string Header = "depth\tctype\tlocalizedType\tname\tautoid\tclass\tenabled\tfocusable\thasfocus\toffscreen\trect\thelp\tstatus\tpatterns\ttoggle\texpand\tselected\tvalue\tlive\theading\tlegacyRole\tlegacyState\tlegacyDefaultAction\tfullDescription";
  public static string Dump(IntPtr hwnd, int max) {
    var sb = new StringBuilder(); sb.AppendLine(Header);
    var root = a.ElementFromHandle(hwnd);
    var w = a.RawViewWalker;
    int n = 0;
    var st = new Stack<KeyValuePair<IUIAutomationElement, int>>();
    st.Push(new KeyValuePair<IUIAutomationElement, int>(root, 0));
    while (st.Count > 0 && n < max) {
      var kv = st.Pop(); n++;
      sb.AppendLine(Line(kv.Key, kv.Value));
      var kids = new List<IUIAutomationElement>();
      try { var c = w.GetFirstChildElement(kv.Key); while (c != null && kids.Count < 2000) { kids.Add(c); c = w.GetNextSiblingElement(c); } } catch (Exception ex) { sb.AppendLine("#child-error " + ex.Message); }
      for (int i = kids.Count - 1; i >= 0; i--) st.Push(new KeyValuePair<IUIAutomationElement, int>(kids[i], kv.Value + 1));
    }
    sb.AppendLine("# nodes=" + n);
    return sb.ToString();
  }
  public static int Count(IntPtr hwnd) {
    var root = a.ElementFromHandle(hwnd);
    var all = root.FindAll(TreeScope.TreeScope_Descendants, a.CreateTrueCondition());
    return all == null ? -1 : all.Length;
  }
  public static string Focused() {
    try { var f = a.GetFocusedElement(); return Line(f, 0); } catch (Exception ex) { return "ERR " + ex.Message; }
  }
  public static string ShowContextMenuOnFocused() {
    try { var f = a.GetFocusedElement() as IUIAutomationElement3; if (f == null) return "no IUIAutomationElement3"; f.ShowContextMenu(); return "called"; } catch (Exception ex) { return "ERR " + ex.Message; }
  }
  public static string InvokeByName(IntPtr hwnd, string sub) {
    var root = a.ElementFromHandle(hwnd);
    var all = root.FindAll(TreeScope.TreeScope_Descendants, a.CreateTrueCondition());
    for (int i = 0; i < all.Length; i++) {
      var e = all.GetElement(i);
      string name = ""; try { name = e.CurrentName ?? ""; } catch { }
      if (name.Contains(sub)) {
        try { var ip = e.GetCurrentPattern(10000) as IUIAutomationInvokePattern; if (ip != null) { ip.Invoke(); return "invoked: " + Line(e, 0); } } catch (Exception ex) { return "invoke error " + ex.Message; }
        try { var lp = e.GetCurrentPattern(10018) as IUIAutomationLegacyIAccessiblePattern; if (lp != null) { lp.DoDefaultAction(); return "legacy default: " + Line(e, 0); } } catch (Exception ex) { return "legacy error " + ex.Message; }
        return "found without action: " + Line(e, 0);
      }
    }
    return "not found";
  }
}
