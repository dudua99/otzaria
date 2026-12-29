// Probe for #8458: which WM_SYSCOMMAND blocks DefWindowProc when a window of
// another (non-pumping) process/thread is attached to our top window.
#include <windows.h>
#include <dbghelp.h>
#include <wct.h>
#include <cstdio>
#include <string>
#include <vector>
#include <functional>
#ifdef WV2
#include <wrl.h>
#include <dcomp.h>
#include "WebView2.h"
#pragma comment(lib, "dcomp.lib")
#pragma comment(lib, "ole32.lib")
#pragma comment(lib, "WebView2LoaderStatic.lib")
using Microsoft::WRL::Callback;
using Microsoft::WRL::ComPtr;
#endif

#pragma comment(lib, "user32.lib")
#pragma comment(lib, "gdi32.lib")
#pragma comment(lib, "dbghelp.lib")
#pragma comment(lib, "advapi32.lib")

static FILE* g_log = stdout;
#define LOG(...) do { fprintf(g_log, __VA_ARGS__); fflush(g_log); } while (0)

static HWND g_top = nullptr;
static DWORD g_ui_tid = 0;
static HANDLE g_ui_thread = nullptr;

static LRESULT CALLBACK TopProc(HWND h, UINT m, WPARAM w, LPARAM l) {
  if (m == WM_CLOSE) { return 0; }
  if (m == WM_DESTROY) { PostQuitMessage(0); return 0; }
  return DefWindowProcW(h, m, w, l);
}

static LRESULT CALLBACK ChildProc(HWND h, UINT m, WPARAM w, LPARAM l) {
  return DefWindowProcW(h, m, w, l);
}

static void Pump(DWORD ms) {
  ULONGLONG end = GetTickCount64() + ms;
  for (;;) {
    ULONGLONG now = GetTickCount64();
    if (now >= end) break;
    MsgWaitForMultipleObjects(0, nullptr, FALSE, (DWORD)(end - now), QS_ALLINPUT);
    MSG msg;
    while (PeekMessageW(&msg, nullptr, 0, 0, PM_REMOVE)) {
      TranslateMessage(&msg);
      DispatchMessageW(&msg);
    }
  }
}

// ---------- "other side": a window that stops pumping on request ----------
// mode: child (WS_CHILD of parent) or owned (WS_POPUP owned by parent).
static int RunOther(HWND parent, bool child, const wchar_t* hang_event_name) {
  HANDLE hang = OpenEventW(SYNCHRONIZE, FALSE, hang_event_name);
  WNDCLASSW wc = {};
  wc.lpfnWndProc = ChildProc;
  wc.hInstance = GetModuleHandleW(nullptr);
  wc.lpszClassName = L"Probe8458Other";
  wc.hbrBackground = (HBRUSH)GetStockObject(GRAY_BRUSH);
  RegisterClassW(&wc);
  HWND h = child
      ? CreateWindowExW(0, wc.lpszClassName, L"", WS_CHILD | WS_VISIBLE, 10, 10,
                        200, 150, parent, nullptr, wc.hInstance, nullptr)
      : CreateWindowExW(WS_EX_TOOLWINDOW, wc.lpszClassName, L"",
                        WS_POPUP | WS_VISIBLE, 300, 300, 200, 150, parent,
                        nullptr, wc.hInstance, nullptr);
  if (!h) { fprintf(stderr, "other: create failed %lu\n", GetLastError()); return 2; }
  for (;;) {
    DWORD r = MsgWaitForMultipleObjects(1, &hang, FALSE, INFINITE, QS_ALLINPUT);
    if (r == WAIT_OBJECT_0) {
      Sleep(10000);  // not pumping
      continue;
    }
    MSG msg;
    while (PeekMessageW(&msg, nullptr, 0, 0, PM_REMOVE)) {
      if (msg.message == WM_QUIT) return 0;
      DispatchMessageW(&msg);
    }
    if (!IsWindow(parent)) return 0;
  }
}

struct ThreadArgs { HWND parent; bool child; const wchar_t* ev; };
static DWORD WINAPI OtherThread(LPVOID p) {
  auto* a = (ThreadArgs*)p;
  return RunOther(a->parent, a->child, a->ev);
}

// ---------------------------- watcher --------------------------------------
struct Watch {
  HANDLE start = nullptr;   // set when a test call begins
  HANDLE done = nullptr;    // set when it returns
  HANDLE reported = nullptr;  // watcher finished this cycle
  std::string report;
};
static Watch g_watch;
static std::function<void()> g_unhang;  // called by the watcher at +8s if still blocked

static std::string Symbolize(DWORD64 addr) {
  char buf[sizeof(SYMBOL_INFO) + 256] = {};
  auto* s = (SYMBOL_INFO*)buf;
  s->SizeOfStruct = sizeof(SYMBOL_INFO);
  s->MaxNameLen = 255;
  DWORD64 disp = 0;
  IMAGEHLP_MODULE64 mod = {};
  mod.SizeOfStruct = sizeof(mod);
  std::string m = SymGetModuleInfo64(GetCurrentProcess(), addr, &mod) ? mod.ModuleName : "?";
  char out[512];
  if (SymFromAddr(GetCurrentProcess(), addr, &disp, s))
    snprintf(out, sizeof(out), "%s!%s+0x%llx", m.c_str(), s->Name, disp);
  else
    snprintf(out, sizeof(out), "%s+0x%llx", m.c_str(), addr - mod.BaseOfImage);
  return out;
}

static std::vector<DWORD64> CaptureUi() {
  std::vector<DWORD64> frames;
  if (SuspendThread(g_ui_thread) == (DWORD)-1) return frames;
  CONTEXT ctx = {};
  ctx.ContextFlags = CONTEXT_FULL;
  if (GetThreadContext(g_ui_thread, &ctx)) {
    STACKFRAME64 f = {};
    f.AddrPC.Offset = ctx.Rip; f.AddrPC.Mode = AddrModeFlat;
    f.AddrFrame.Offset = ctx.Rbp; f.AddrFrame.Mode = AddrModeFlat;
    f.AddrStack.Offset = ctx.Rsp; f.AddrStack.Mode = AddrModeFlat;
    for (int i = 0; i < 40; ++i) {
      if (!StackWalk64(IMAGE_FILE_MACHINE_AMD64, GetCurrentProcess(), g_ui_thread,
                       &f, &ctx, nullptr, SymFunctionTableAccess64,
                       SymGetModuleBase64, nullptr) || f.AddrPC.Offset == 0)
        break;
      frames.push_back(f.AddrPC.Offset);
    }
  }
  ResumeThread(g_ui_thread);
  return frames;
}

static std::string WaitChain() {
  std::string out;
  HWCT wct = OpenThreadWaitChainSession(0, nullptr);
  if (!wct) return "WCT open failed\n";
  WAITCHAIN_NODE_INFO nodes[WCT_MAX_NODE_COUNT];
  DWORD count = WCT_MAX_NODE_COUNT;
  BOOL cycle = FALSE;
  if (!GetThreadWaitChain(wct, 0, WCTP_GETINFO_ALL_FLAGS, g_ui_tid, &count, nodes, &cycle)) {
    char b[64]; snprintf(b, sizeof(b), "WCT failed %lu\n", GetLastError()); out = b;
  } else {
    for (DWORD i = 0; i < count; ++i) {
      char b[200];
      if (nodes[i].ObjectType == WctThreadType)
        snprintf(b, sizeof(b), "  [%lu] thread pid=%lu tid=%lu status=%d\n", i,
                 nodes[i].ThreadObject.ProcessId, nodes[i].ThreadObject.ThreadId,
                 (int)nodes[i].ObjectStatus);
      else
        snprintf(b, sizeof(b), "  [%lu] object type=%d status=%d\n", i,
                 (int)nodes[i].ObjectType, (int)nodes[i].ObjectStatus);
      out += b;
    }
    if (cycle) out += "  (cycle)\n";
  }
  CloseThreadWaitChainSession(wct);
  return out;
}

static DWORD WINAPI WatcherThread(LPVOID) {
  for (;;) {
    WaitForSingleObject(g_watch.start, INFINITE);
    ResetEvent(g_watch.start);
    if (WaitForSingleObject(g_watch.done, 2000) == WAIT_OBJECT_0) { SetEvent(g_watch.reported); continue; }
    auto frames = CaptureUi();
    std::string wc = WaitChain();
    bool hung6 = false;
    if (WaitForSingleObject(g_watch.done, 4000) != WAIT_OBJECT_0)
      hung6 = IsHungAppWindow(g_top) != FALSE;
    std::string r = "  -- UI stack at +2s:\n";
    for (auto a : frames) r += "     " + Symbolize(a) + "\n";
    r += "  -- wait chain at +2s:\n" + wc;
    r += hung6 ? "  -- IsHungAppWindow at +6s: TRUE\n" : "  -- IsHungAppWindow at +6s: false/returned\n";
    g_watch.report = r;
    // modal loops (move/size/menu): leave them after 4s.
    if (WaitForSingleObject(g_watch.done, 2000) != WAIT_OBJECT_0) {
      if (g_unhang) g_unhang();
      PostMessageW(g_top, WM_KEYDOWN, VK_ESCAPE, 0);
      PostMessageW(g_top, WM_CANCELMODE, 0, 0);
    }
    WaitForSingleObject(g_watch.done, INFINITE);
    SetEvent(g_watch.reported);
  }
}

// ------------------------------- tests -------------------------------------
struct Sc { WPARAM v; const char* name; };
static const Sc kCommands[] = {
  {SC_MINIMIZE, "SC_MINIMIZE"}, {SC_RESTORE, "SC_RESTORE(from min)"},
  {SC_MAXIMIZE, "SC_MAXIMIZE"}, {SC_RESTORE, "SC_RESTORE(from max)"},
  {SC_MOVE, "SC_MOVE"}, {SC_SIZE, "SC_SIZE"}, {SC_KEYMENU, "SC_KEYMENU"},
};

static void RunScenarioFn(const char* label, const char* state,
                          std::function<void()> begin, std::function<void()> end,
                          DWORD recover_ms) {
  LOG("\n===== scenario: %s, other side %s =====\n", label, state);
  g_unhang = end;
  for (const Sc& c : kCommands) {
    Pump(300);
    if (begin) { begin(); Sleep(200); }
    g_watch.report.clear();
    ResetEvent(g_watch.done);
    ResetEvent(g_watch.reported);
    SetEvent(g_watch.start);
    ULONGLONG t0 = GetTickCount64();
    DefWindowProcW(g_top, WM_SYSCOMMAND, c.v, 0);
    ULONGLONG dt = GetTickCount64() - t0;
    SetEvent(g_watch.done);
    WaitForSingleObject(g_watch.reported, 180000);
    WINDOWPLACEMENT wp = {sizeof(wp)};
    GetWindowPlacement(g_top, &wp);
    LOG("%-22s took %6llums  (showCmd now %u)\n", c.name, dt, wp.showCmd);
    if (!g_watch.report.empty()) LOG("%s", g_watch.report.c_str());
    if (end) end();
    if (recover_ms) Pump(recover_ms);  // let the other side wake up
  }
  g_unhang = nullptr;
  ShowWindow(g_top, SW_RESTORE);
  Pump(500);
}

static void RunScenario(const char* label, HANDLE hang_event, bool hang) {
  if (!hang) { RunScenarioFn(label, "pumping", nullptr, nullptr, 0); return; }
  RunScenarioFn(label, "NOT pumping (Sleep 10s)", [hang_event] { SetEvent(hang_event); },
                nullptr, 10500);
}

static void ListAttached(HWND top) {
  struct Ctx { HWND top; };
  LOG("  windows attached to top (pid %lu):\n", GetCurrentProcessId());
  EnumChildWindows(top, [](HWND h, LPARAM) -> BOOL {
    wchar_t cls[128] = {}; GetClassNameW(h, cls, 128);
    DWORD pid = 0; DWORD tid = GetWindowThreadProcessId(h, &pid);
    LOG("    child  %p class=%ls pid=%lu tid=%lu visible=%d parent=%p\n", h, cls, pid, tid,
        IsWindowVisible(h), GetAncestor(h, GA_PARENT));
    return TRUE; }, 0);
  EnumWindows([](HWND h, LPARAM top) -> BOOL {
    if (GetWindow(h, GW_OWNER) != (HWND)top) return TRUE;
    wchar_t cls[128] = {}; GetClassNameW(h, cls, 128);
    DWORD pid = 0; DWORD tid = GetWindowThreadProcessId(h, &pid);
    LOG("    owned  %p class=%ls pid=%lu tid=%lu visible=%d\n", h, cls, pid, tid, IsWindowVisible(h));
    return TRUE; }, (LPARAM)top);
}

#ifdef WV2
using NtSuspendFn = LONG(NTAPI*)(HANDLE);
static void SetSuspended(const std::vector<DWORD>& pids, bool suspend) {
  static auto sus = (NtSuspendFn)GetProcAddress(GetModuleHandleW(L"ntdll.dll"), "NtSuspendProcess");
  static auto res = (NtSuspendFn)GetProcAddress(GetModuleHandleW(L"ntdll.dll"), "NtResumeProcess");
  for (DWORD pid : pids) {
    HANDLE h = OpenProcess(PROCESS_SUSPEND_RESUME, FALSE, pid);
    if (!h) { LOG("  OpenProcess %lu failed %lu\n", pid, GetLastError()); continue; }
    (suspend ? sus : res)(h);
    CloseHandle(h);
  }
}

static void RunWebView(bool composition) {
  const char* label = composition ? "WebView2 COMPOSITION controller" : "WebView2 HWND controller";
  ComPtr<ICoreWebView2Environment> env;
  ComPtr<ICoreWebView2Controller> controller;
  ComPtr<ICoreWebView2CompositionController> comp;
  ComPtr<IDCompositionDevice> dcomp;
  ComPtr<IDCompositionTarget> target;
  ComPtr<IDCompositionVisual> visual;
  bool ready = false;
  HRESULT hr = CreateCoreWebView2EnvironmentWithOptions(nullptr, nullptr, nullptr,
    Callback<ICoreWebView2CreateCoreWebView2EnvironmentCompletedHandler>(
      [&](HRESULT r, ICoreWebView2Environment* e) -> HRESULT {
        if (FAILED(r)) { LOG("env failed 0x%08lx\n", r); ready = true; return S_OK; }
        env = e;
        if (composition) {
          ComPtr<ICoreWebView2Environment3> e3; env.As(&e3);
          e3->CreateCoreWebView2CompositionController(g_top,
            Callback<ICoreWebView2CreateCoreWebView2CompositionControllerCompletedHandler>(
              [&](HRESULT r2, ICoreWebView2CompositionController* c) -> HRESULT {
                if (FAILED(r2)) { LOG("comp failed 0x%08lx\n", r2); ready = true; return S_OK; }
                comp = c; comp.As(&controller);
                DCompositionCreateDevice(nullptr, IID_PPV_ARGS(&dcomp));
                dcomp->CreateTargetForHwnd(g_top, TRUE, &target);
                dcomp->CreateVisual(&visual);
                target->SetRoot(visual.Get());
                comp->put_RootVisualTarget(visual.Get());
                dcomp->Commit();
                ready = true; return S_OK; }).Get());
        } else {
          env->CreateCoreWebView2Controller(g_top,
            Callback<ICoreWebView2CreateCoreWebView2ControllerCompletedHandler>(
              [&](HRESULT r2, ICoreWebView2Controller* c) -> HRESULT {
                if (FAILED(r2)) { LOG("ctrl failed 0x%08lx\n", r2); ready = true; return S_OK; }
                controller = c; ready = true; return S_OK; }).Get());
        }
        return S_OK; }).Get());
  if (FAILED(hr)) { LOG("CreateCoreWebView2EnvironmentWithOptions 0x%08lx\n", hr); return; }
  for (int i = 0; i < 600 && !ready; ++i) Pump(100);
  if (!controller) { LOG("%s: no controller\n", label); return; }
  RECT rc; GetClientRect(g_top, &rc);
  controller->put_Bounds(rc);
  controller->put_IsVisible(TRUE);
  ComPtr<ICoreWebView2> wv; controller->get_CoreWebView2(&wv);
  wv->NavigateToString(L"<html><body style='margin:0'><select id=s style='position:absolute;left:40px;top:40px;width:300px;height:40px'><option>a<option>b<option>c</select><div title='tooltip text here' style='position:absolute;left:40px;top:200px;width:300px;height:100px;background:#ccc'>tip</div></body></html>");
  Pump(4000);
  LOG("\n### %s\n", label);
  ListAttached(g_top);
  std::vector<DWORD> all, browser, renderer, gpu;
  ComPtr<ICoreWebView2Environment8> e8;
  if (SUCCEEDED(env.As(&e8))) {
    ComPtr<ICoreWebView2ProcessInfoCollection> infos;
    e8->GetProcessInfos(&infos);
    UINT n = 0; infos->get_Count(&n);
    for (UINT i = 0; i < n; ++i) {
      ComPtr<ICoreWebView2ProcessInfo> pi; infos->GetValueAtIndex(i, &pi);
      INT32 pid = 0; COREWEBVIEW2_PROCESS_KIND kind; pi->get_ProcessId(&pid); pi->get_Kind(&kind);
      LOG("  process %d kind %d\n", pid, (int)kind);
      all.push_back(pid);
      if (kind == COREWEBVIEW2_PROCESS_KIND_BROWSER) browser.push_back(pid);
      if (kind == COREWEBVIEW2_PROCESS_KIND_RENDERER) renderer.push_back(pid);
      if (kind == COREWEBVIEW2_PROCESS_KIND_GPU) gpu.push_back(pid);
    }
  }
  if (composition && getenv("POPUPS")) {
    auto browser_windows = [&](const char* when) {
      LOG("  -- %s: top-level windows of browser pid %lu:\n", when, browser.empty() ? 0 : browser[0]);
      static DWORD bp; bp = browser.empty() ? 0 : browser[0];
      EnumWindows([](HWND h, LPARAM) -> BOOL {
        DWORD pid = 0; GetWindowThreadProcessId(h, &pid);
        if (pid != bp) return TRUE;
        wchar_t cls[128] = {}; GetClassNameW(h, cls, 128);
        LOG("     %p class=%ls visible=%d owner=%p (top=%p)\n", h, cls, IsWindowVisible(h),
            GetWindow(h, GW_OWNER), g_top);
        return TRUE; }, 0);
      ListAttached(g_top);
    };
    auto click = [&](COREWEBVIEW2_MOUSE_EVENT_KIND down, COREWEBVIEW2_MOUSE_EVENT_KIND up,
                     COREWEBVIEW2_MOUSE_EVENT_VIRTUAL_KEYS keys, int x, int y) {
      POINT pt{x, y};
      comp->SendMouseInput(COREWEBVIEW2_MOUSE_EVENT_KIND_MOVE, COREWEBVIEW2_MOUSE_EVENT_VIRTUAL_KEYS_NONE, 0, pt);
      Pump(100);
      comp->SendMouseInput(down, keys, 0, pt);
      Pump(50);
      comp->SendMouseInput(up, COREWEBVIEW2_MOUSE_EVENT_VIRTUAL_KEYS_NONE, 0, pt);
      Pump(1500);
    };
    struct Popup { const char* name; int kind; };
    const Popup popups[] = {{"context menu open", 0}, {"select dropdown open", 1}, {"tooltip shown", 2}};
    for (const Popup& p : popups) {
      ShowWindow(g_top, SW_RESTORE); SetForegroundWindow(g_top); Pump(500);
      controller->MoveFocus(COREWEBVIEW2_MOVE_FOCUS_REASON_PROGRAMMATIC);
      Pump(300);
      if (p.kind == 0) click(COREWEBVIEW2_MOUSE_EVENT_KIND_RIGHT_BUTTON_DOWN, COREWEBVIEW2_MOUSE_EVENT_KIND_RIGHT_BUTTON_UP, COREWEBVIEW2_MOUSE_EVENT_VIRTUAL_KEYS_RIGHT_BUTTON, 500, 400);
      if (p.kind == 1) click(COREWEBVIEW2_MOUSE_EVENT_KIND_LEFT_BUTTON_DOWN, COREWEBVIEW2_MOUSE_EVENT_KIND_LEFT_BUTTON_UP, COREWEBVIEW2_MOUSE_EVENT_VIRTUAL_KEYS_LEFT_BUTTON, 100, 60);
      if (p.kind == 2) {
        for (int i = 0; i < 5; ++i) { comp->SendMouseInput(COREWEBVIEW2_MOUSE_EVENT_KIND_MOVE, COREWEBVIEW2_MOUSE_EVENT_VIRTUAL_KEYS_NONE, 0, POINT{100 + i, 250}); Pump(100); }
        Pump(2500);
      }
      browser_windows(p.name);
      // only SC_MINIMIZE matters here: run it with the browser suspended.
      LOG("  %s + BROWSER suspended:\n", p.name);
      SetSuspended(browser, true);
      g_unhang = [&] { SetSuspended(browser, false); };
      g_watch.report.clear();
      ResetEvent(g_watch.done); ResetEvent(g_watch.reported); SetEvent(g_watch.start);
      ULONGLONG t0 = GetTickCount64();
      DefWindowProcW(g_top, WM_SYSCOMMAND, SC_MINIMIZE, 0);
      ULONGLONG dt = GetTickCount64() - t0;
      SetEvent(g_watch.done);
      WaitForSingleObject(g_watch.reported, 180000);
      SetSuspended(browser, false);
      g_unhang = nullptr;
      LOG("  SC_MINIMIZE took %llums\n%s", dt, g_watch.report.c_str());
      Pump(1500);
    }
    controller->Close();
    Pump(1000);
    return;
  }
  RunScenarioFn(label, "running", nullptr, nullptr, 0);
  RunScenarioFn(label, "BROWSER process suspended",
    [&] { SetSuspended(browser, true); }, [&] { SetSuspended(browser, false); }, 1500);
  RunScenarioFn(label, "GPU process suspended",
    [&] { SetSuspended(gpu, true); }, [&] { SetSuspended(gpu, false); }, 1500);
  RunScenarioFn(label, "RENDERER suspended",
    [&] { SetSuspended(renderer, true); }, [&] { SetSuspended(renderer, false); }, 1500);
  RunScenarioFn(label, "ALL webview processes suspended",
    [&] { SetSuspended(all, true); }, [&] { SetSuspended(all, false); }, 1500);
  wv->ExecuteScript(L"setTimeout(()=>{const t=Date.now();while(Date.now()-t<600000){}},10)", nullptr);
  Pump(1000);
  RunScenarioFn(label, "renderer BUSY (JS loop)", nullptr, nullptr, 0);
  controller->Close();
  Pump(1000);
}
#endif

int wmain(int argc, wchar_t** argv) {
  if (argc >= 4 && wcscmp(argv[1], L"other") == 0) {
    HWND parent = (HWND)(ULONG_PTR)_wcstoui64(argv[2], nullptr, 16);
    return RunOther(parent, wcscmp(argv[3], L"child") == 0, argv[4]);
  }
  SetProcessDPIAware();
#ifdef WV2
  CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);
#endif
  SymSetOptions(SYMOPT_UNDNAME | SYMOPT_DEFERRED_LOADS);
  SymInitialize(GetCurrentProcess(), "srv*C:\\symcache*https://msdl.microsoft.com/download/symbols", TRUE);
  g_ui_tid = GetCurrentThreadId();
  DuplicateHandle(GetCurrentProcess(), GetCurrentThread(), GetCurrentProcess(), &g_ui_thread, 0, FALSE, DUPLICATE_SAME_ACCESS);
  g_watch.start = CreateEventW(nullptr, TRUE, FALSE, nullptr);
  g_watch.done = CreateEventW(nullptr, TRUE, FALSE, nullptr);
  g_watch.reported = CreateEventW(nullptr, TRUE, FALSE, nullptr);
  CreateThread(nullptr, 0, WatcherThread, nullptr, 0, nullptr);

  WNDCLASSW wc = {};
  wc.lpfnWndProc = TopProc;
  wc.hInstance = GetModuleHandleW(nullptr);
  wc.lpszClassName = L"Probe8458Top";
  wc.hbrBackground = (HBRUSH)GetStockObject(WHITE_BRUSH);
  RegisterClassW(&wc);

  const wchar_t* which = argc >= 2 ? argv[1] : L"all";
  struct Kind { const wchar_t* id; const char* label; bool process; bool child; };
  const Kind kinds[] = {
    {L"none", "no other window", false, false},
    {L"pchild", "WS_CHILD from another PROCESS", true, true},
    {L"powned", "owned WS_POPUP from another PROCESS", true, false},
    {L"tchild", "WS_CHILD from another THREAD (same process)", false, true},
    {L"towned", "owned WS_POPUP from another THREAD (same process)", false, false},
#ifdef WV2
    {L"wv2hwnd", "webview hwnd", false, false},
    {L"wv2comp", "webview composition", false, false},
#endif
  };
  for (const Kind& k : kinds) {
    if (wcscmp(which, L"all") != 0 && wcscmp(which, k.id) != 0) continue;
    g_top = CreateWindowExW(0, wc.lpszClassName, L"probe", WS_OVERLAPPEDWINDOW,
                            100, 100, 800, 600, nullptr, nullptr, wc.hInstance, nullptr);
    ShowWindow(g_top, SW_SHOW);
    SetForegroundWindow(g_top);
    Pump(500);
    wchar_t ev_name[64];
    swprintf(ev_name, 64, L"Local\\probe8458_%ls_%lu", k.id, GetCurrentProcessId());
    HANDLE ev = CreateEventW(nullptr, FALSE, FALSE, ev_name);
    PROCESS_INFORMATION pi = {};
    static ThreadArgs args;
#ifdef WV2
    if (wcsncmp(k.id, L"wv2", 3) == 0) {
      RunWebView(wcscmp(k.id, L"wv2comp") == 0);
      DestroyWindow(g_top);
      Pump(1000);
      continue;
    }
#endif
    if (wcscmp(k.id, L"none") != 0) {
      if (k.process) {
        wchar_t exe[MAX_PATH]; GetModuleFileNameW(nullptr, exe, MAX_PATH);
        wchar_t cmd[512];
        swprintf(cmd, 512, L"\"%ls\" other %llx %ls %ls", exe,
                 (unsigned long long)(ULONG_PTR)g_top, k.child ? L"child" : L"owned", ev_name);
        STARTUPINFOW si = {sizeof(si)};
        if (!CreateProcessW(nullptr, cmd, nullptr, nullptr, FALSE, 0, nullptr, nullptr, &si, &pi))
          LOG("CreateProcess failed %lu\n", GetLastError());
      } else {
        args = {g_top, k.child, ev_name};
        CreateThread(nullptr, 0, OtherThread, &args, 0, nullptr);
      }
      Pump(1500);
    }
    if (wcscmp(k.id, L"none") == 0) {
      RunScenario(k.label, ev, false);
    } else {
      RunScenario(k.label, ev, false);
      RunScenario(k.label, ev, true);
    }
    if (pi.hProcess) { TerminateProcess(pi.hProcess, 0); CloseHandle(pi.hProcess); CloseHandle(pi.hThread); }
    DestroyWindow(g_top);
    Pump(1000);
  }
  LOG("\nDONE\n");
  return 0;
}
