// Standalone check for Otzaria #8463: a delegate of a node that a rejected
// AXTree update destroyed, then the get_accName path (delegate GetName).
#include "flutter/shell/platform/common/accessibility_bridge.h"
#include "flutter/shell/platform/common/test_accessibility_bridge.h"
#include <cstdio>
#include "flutter/third_party/accessibility/ax/platform/ax_platform_node.h"
namespace ui { AXPlatformNode* AXPlatformNode::FromNativeViewAccessible(gfx::NativeViewAccessible){ return nullptr; } }
using namespace flutter;
static FlutterSemanticsFlags kEmptyFlags = FlutterSemanticsFlags{};
static FlutterSemanticsNode2 N(int32_t id, const char* label, const std::vector<int32_t>* children = nullptr) {
  FlutterSemanticsNode2 n{};
  n.struct_size = sizeof(n); n.id = id;
  n.text_selection_base = -1; n.text_selection_extent = -1;
  n.label = label; n.hint = ""; n.value = ""; n.increased_value = ""; n.decreased_value = ""; n.tooltip = "";
  n.child_count = children ? children->size() : 0;
  n.children_in_traversal_order = children ? children->data() : nullptr;
  n.flags2 = &kEmptyFlags;
  return n;
}
int main() {
  auto bridge = std::make_shared<TestAccessibilityBridge>();
  std::vector<int32_t> c{1, 2};
  auto root = N(0, "root", &c); auto a = N(1, "child 1"); auto b = N(2, "a name of 21 bytes...");
  bridge->AddFlutterSemanticsNodeUpdate(root);
  bridge->AddFlutterSemanticsNodeUpdate(a);
  bridge->AddFlutterSemanticsNodeUpdate(b);
  bridge->CommitUpdates();
  // What a COM client holds: the platform node delegate of node 2 (AXPlatformNodeWin::delegate_).
  std::shared_ptr<FlutterPlatformNodeDelegate> held = bridge->GetFlutterPlatformNodeDelegateFromID(2).lock();
  std::weak_ptr<FlutterPlatformNodeDelegate> weak = held;
  printf("before: name of node 2 = '%s'\n", held->GetName().c_str());
  held.reset();  // only the bridge owns it now, as on Windows
  std::vector<int32_t> c2{1, 3};  // node 3 is never sent -> AXTree rejects after destroying node 2
  root = N(0, "root", &c2);
  bridge->AddFlutterSemanticsNodeUpdate(root);
  bridge->CommitUpdates();
  printf("tree error: '%s'; node 2 in tree: %p\n", bridge->GetTree()->error().c_str(), (void*)bridge->GetTree()->GetFromId(2));
  auto d = weak.lock();
  if (!d) { printf("RESULT: delegate of node 2 was dropped -> AXPlatformNodeWin::Destroy -> get_accName returns E_FAIL (no crash)\n"); return 0; }
  printf("RESULT: delegate of node 2 is still alive, ax_node_=%p (freed). Calling GetName() = get_accName path...\n", (void*)d->GetAXNode());
  fflush(stdout);
  std::string name = d->GetName();
  printf("read: %zu bytes\n", name.size());
  return 1;
}
