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

static int run(bool inner_first, bool call) {
  auto bridge = std::make_shared<TestAccessibilityBridge>();
  std::vector<int32_t> c0{1}, c1{2}, c2{3}, c3{4};
  auto n0 = N(0, "node 0", &c0); auto n1 = N(1, "node 1", &c1); auto n2 = N(2, "node 2", &c2);
  auto n3 = N(3, "node 3", &c3); auto n4 = N(4, "node 4 has a long name");
  for (auto* n : {&n0, &n1, &n2, &n3, &n4}) bridge->AddFlutterSemanticsNodeUpdate(*n);
  bridge->CommitUpdates();
  // 0 -> 1 -> 11 -> 2 -> 3 ; 11 -> 12 -> 4   (a wrapper inserted, a child moved)
  std::vector<int32_t> nc1{11}, c11{2, 12}, c12{4};
  n1.child_count = 1; n1.children_in_traversal_order = nc1.data();
  n3.child_count = 0; n3.children_in_traversal_order = nullptr;
  auto n11 = N(11, "node 11", &c11); auto n12 = N(12, "node 12", &c12);
  std::vector<FlutterSemanticsNode2*> outer{&n1, &n11, &n2}, inner{&n3, &n12, &n4};
  if (inner_first) std::swap(outer, inner);
  for (auto* n : outer) bridge->AddFlutterSemanticsNodeUpdate(*n);
  for (auto* n : inner) bridge->AddFlutterSemanticsNodeUpdate(*n);
  bridge->CommitUpdates();
  printf("  order inner_first=%d: tree error='%s'\n", inner_first, bridge->GetTree()->error().c_str());
  n4.label = "node 4 updated";  // the next frame: one label changes
  bridge->AddFlutterSemanticsNodeUpdate(n4);
  bridge->CommitUpdates();
  printf("  after next frame: tree error='%s'\n", bridge->GetTree()->error().c_str());
  int stale = 0;
  for (int id : {0, 1, 2, 3, 4, 11, 12}) {
    auto d = bridge->GetFlutterPlatformNodeDelegateFromID(id).lock();
    if (d && d->GetAXNode() != bridge->GetTree()->GetFromId(id)) {
      printf("  STALE delegate for node %d (ax_node_ freed)\n", id); stale++;
      if (call) { fflush(stdout); std::string nm = d->GetName(); printf("  read %zu bytes\n", nm.size()); }
    }
  }
  printf("  stale delegates: %d\n", stale);
  return stale;
}
int main(int argc, char**) {
  int total = 0;
  total += run(false, argc > 1);
  total += run(true, argc > 1);
  printf("RESULT: %d stale delegates in total\n", total);
  return total ? 1 : 0;
}
