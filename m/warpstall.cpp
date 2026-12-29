// Measurement for Otzaria #8462: where does the WebView capture FrameArrived
// handler (and its CopyResource) run, and does a held D3D lock stall the UI
// thread? mode 0 = Direct3D11CaptureFramePool::Create (fork 4b3ed7333, the
// reporter's build), mode 1 = CreateFreeThreaded (fork b57058908 / dev pin).
#include <windows.h>
#include <d3d11_4.h>
#include <dxgi.h>
#include <DispatcherQueue.h>
#include <windows.graphics.directx.direct3d11.interop.h>
#include <winrt/Windows.Foundation.h>
#include <winrt/Windows.System.h>
#include <winrt/Windows.UI.h>
#include <winrt/Windows.UI.Composition.h>
#include <winrt/Windows.Graphics.Capture.h>
#include <winrt/Windows.Graphics.DirectX.h>
#include <winrt/Windows.Graphics.DirectX.Direct3D11.h>
#include <atomic>
#include <chrono>
#include <cstdio>
#include <thread>

using namespace winrt;
using namespace winrt::Windows::UI::Composition;
using namespace winrt::Windows::Graphics::Capture;
using namespace winrt::Windows::Graphics::DirectX;
using namespace std::chrono;

struct __declspec(uuid("A9B3D012-3DF2-4EE3-B8D1-8695F457D3C1")) IDxgiAccess : ::IUnknown {
  virtual HRESULT __stdcall GetInterface(GUID const& id, void** object) = 0;
};

static void Pump() {
  MSG m;
  while (PeekMessageW(&m, nullptr, 0, 0, PM_REMOVE)) { TranslateMessage(&m); DispatchMessageW(&m); }
}

static int Run(int mode, int holdMs, bool protect, int variant) {
  com_ptr<ID3D11Device> device;
  com_ptr<ID3D11DeviceContext> ctx;
  check_hresult(D3D11CreateDevice(nullptr, D3D_DRIVER_TYPE_WARP, nullptr, D3D11_CREATE_DEVICE_BGRA_SUPPORT,
                                  nullptr, 0, D3D11_SDK_VERSION, device.put(), nullptr, ctx.put()));
  auto mt = ctx.as<ID3D11Multithread>();
  mt->SetMultithreadProtected(protect ? TRUE : FALSE);
  com_ptr<::IInspectable> insp;
  check_hresult(CreateDirect3D11DeviceFromDXGIDevice(device.as<IDXGIDevice>().get(), insp.put()));
  auto d3d = insp.as<winrt::Windows::Graphics::DirectX::Direct3D11::IDirect3DDevice>();

  Compositor compositor;
  auto visual = compositor.CreateSpriteVisual();
  auto brush = compositor.CreateColorBrush(winrt::Windows::UI::Color{255, 255, 255, 255});
  visual.Size({1280, 720});
  visual.Brush(brush);
  auto item = GraphicsCaptureItem::CreateFromVisual(visual);
  auto pool = mode == 1
      ? Direct3D11CaptureFramePool::CreateFreeThreaded(d3d, DirectXPixelFormat::B8G8R8A8UIntNormalized, 2, item.Size())
      : Direct3D11CaptureFramePool::Create(d3d, DirectXPixelFormat::B8G8R8A8UIntNormalized, 2, item.Size());
  const DWORD ui = GetCurrentThreadId();
  std::atomic<int> frames{0}, onUi{0};
  std::atomic<long long> maxHandlerMs{0};
  com_ptr<ID3D11Texture2D> staging;
  std::atomic<HANDLE> shared{nullptr};
  pool.FrameArrived([&](Direct3D11CaptureFramePool const& sender, auto const&) {
    auto frame = sender.TryGetNextFrame();
    if (!frame) return;
    const auto t0 = steady_clock::now();
    com_ptr<ID3D11Texture2D> tex;
    check_hresult(frame.Surface().as<IDxgiAccess>()->GetInterface(__uuidof(ID3D11Texture2D), tex.put_void()));
    if (!staging) {
      D3D11_TEXTURE2D_DESC d{};
      tex->GetDesc(&d);
      d.BindFlags = 0; d.MiscFlags = 0; d.Usage = D3D11_USAGE_DEFAULT; d.CPUAccessFlags = 0;
      if (variant == 1) d.MiscFlags = D3D11_RESOURCE_MISC_SHARED;
      check_hresult(device->CreateTexture2D(&d, nullptr, staging.put()));
      if (variant == 1) {
        HANDLE h = nullptr;
        check_hresult(staging.as<IDXGIResource>()->GetSharedHandle(&h));
        shared = h;
      }
    }
    if (variant == 0) mt->Enter();  // waits while another thread holds the device lock
    ctx->CopyResource(staging.get(), tex.get());  // as the plugin's handler does
    ctx->Flush();
    if (variant == 0) mt->Leave();
    const long long ms = duration_cast<milliseconds>(steady_clock::now() - t0).count();
    long long prev = maxHandlerMs.load();
    while (ms > prev && !maxHandlerMs.compare_exchange_weak(prev, ms)) {}
    if (GetCurrentThreadId() == ui) ++onUi;
    ++frames;
  });
  auto session = pool.CreateCaptureSession(item);
  session.StartCapture();
  auto until = steady_clock::now() + 8s;
  while (frames == 0 && steady_clock::now() < until) { Pump(); Sleep(5); }
  if (frames == 0) { printf("mode=%d NO_FRAMES\n", mode); return 2; }

  std::atomic<bool> held{false};
  std::atomic<bool> stop{false};
  std::atomic<int> rasterOps{0};
  std::thread holder;
  if (variant == 0) {
    holder = std::thread([&] {
      mt->Enter();  // another thread keeps the device lock, like the raster thread in the report
      held = true;
      std::this_thread::sleep_for(milliseconds(holdMs));
      mt->Leave();
    });
    while (!held) std::this_thread::yield();
  } else {
    holder = std::thread([&] {
      // "raster" thread: a second WARP device (ANGLE's) opens the shared texture, samples it, releases it.
      com_ptr<ID3D11Device> d2; com_ptr<ID3D11DeviceContext> c2;
      check_hresult(D3D11CreateDevice(nullptr, D3D_DRIVER_TYPE_WARP, nullptr, D3D11_CREATE_DEVICE_BGRA_SUPPORT,
                                      nullptr, 0, D3D11_SDK_VERSION, d2.put(), nullptr, c2.put()));
      com_ptr<ID3D11Texture2D> local;
      while (!stop) {
        com_ptr<ID3D11Texture2D> opened;
        if (SUCCEEDED(d2->OpenSharedResource(shared.load(), __uuidof(ID3D11Texture2D), opened.put_void()))) {
          if (!local) { D3D11_TEXTURE2D_DESC d{}; opened->GetDesc(&d); d.MiscFlags = 0; check_hresult(d2->CreateTexture2D(&d, nullptr, local.put())); }
          c2->CopyResource(local.get(), opened.get());
          c2->Flush();
          ++rasterOps;
        }
      }
    });
  }
  long long maxGap = 0;
  auto last = steady_clock::now();
  const auto end = last + milliseconds(holdMs + 1500);
  int i = 0;
  while (steady_clock::now() < end) {
    brush.Color(winrt::Windows::UI::Color{255, (uint8_t)(i * 37), (uint8_t)(i * 11), 0});
    ++i;
    Pump();
    Sleep(10);
    const auto now = steady_clock::now();
    maxGap = (std::max)(maxGap, (long long)duration_cast<milliseconds>(now - last).count());
    last = now;
  }
  stop = true;
  holder.join();
  session.Close();
  pool.Close();
  printf("RESULT variant=%s raster_ops=%d mode=%s protect=%d hold_ms=%d frames=%d frames_on_ui_thread=%d max_handler_ms=%lld max_ui_loop_gap_ms=%lld\n",
         variant == 0 ? "A-held-lock" : "B-shared-handle-stress", rasterOps.load(), mode == 1 ? "CreateFreeThreaded(dev)" : "Create(0.9.98.3)", protect ? 1 : 0, holdMs, frames.load(), onUi.load(),
         maxHandlerMs.load(), maxGap);
  return 0;
}

int main() {
  init_apartment(apartment_type::single_threaded);
  printf("capture supported=%d\n", GraphicsCaptureSession::IsSupported() ? 1 : 0);
  DispatcherQueueOptions o{sizeof(o), DQTYPE_THREAD_CURRENT, DQTAT_COM_STA};
  winrt::Windows::System::DispatcherQueueController controller{nullptr};
  check_hresult(CreateDispatcherQueueController(o, reinterpret_cast<ABI::Windows::System::IDispatcherQueueController**>(put_abi(controller))));
  int rc = 0;
  for (int variant = 0; variant < 2; ++variant)
    for (int rep = 0; rep < 3; ++rep)
      for (int mode = 0; mode < 2; ++mode) rc |= Run(mode, variant == 0 ? 1500 : 4000, true, variant);
  return rc;
}
