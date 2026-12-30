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

#include <random>
#include <map>
#include <set>
#include <functional>
// Random semantics trees and updates. After every commit: every live delegate
// must point at the node that is in the tree, and GetName() must be readable.
int main(int argc, char** argv) {
  unsigned seed0 = argc > 1 ? atoi(argv[1]) : 1;
  int rounds = argc > 2 ? atoi(argv[2]) : 300;
  int stale_total = 0, rejected = 0, commits = 0;
  for (int r = 0; r < rounds; r++) {
    std::mt19937 rng(seed0 * 1000003u + r);
    auto bridge = std::make_shared<TestAccessibilityBridge>();
    std::map<int, std::vector<int32_t>> kids;  // current Flutter tree
    std::map<int, std::string> labels;
    int next_id = 1;
    kids[0] = {};
    labels[0] = "root";
    auto send = [&](const std::set<int>& ids) {
      std::vector<std::vector<int32_t>> keep; keep.reserve(ids.size());
      for (int id : ids) {
        keep.push_back(kids[id]);
        auto n = N(id, labels[id].c_str(), &keep.back());
        bridge->AddFlutterSemanticsNodeUpdate(n);
      }
      bridge->CommitUpdates();
      commits++;
    };
    std::set<int> all{0};
    send(all);
    std::string err_before;
    for (int step = 0; step < 40; step++) {
      std::set<int> dirty;
      std::vector<int> nodes; for (auto& [id, c] : kids) nodes.push_back(id);
      // collect reachable nodes
      std::set<int> reach; std::function<void(int)> walk = [&](int id){ reach.insert(id); for (int c : kids[id]) walk(c); };
      walk(0);
      std::vector<int> live(reach.begin(), reach.end());
      int ops = 1 + rng() % 4;
      for (int o = 0; o < ops; o++) {
        int kind = rng() % 5;
        int p = live[rng() % live.size()];
        if (kind == 0 || kind == 1) {  // add a new subtree of 1-3 nodes
          int a = next_id++; kids[a] = {}; labels[a] = "label of new node " + std::to_string(a);
          kids[p].push_back(a); dirty.insert(p); dirty.insert(a);
          if (rng() % 2) { int b = next_id++; kids[b] = {}; labels[b] = "x" + std::to_string(b); kids[a].push_back(b); dirty.insert(b); }
        } else if (kind == 2) {  // remove a child
          if (!kids[p].empty()) { kids[p].erase(kids[p].begin() + rng() % kids[p].size()); dirty.insert(p); }
        } else if (kind == 3) {  // move a node (not an ancestor of the target) to another parent
          int x = live[rng() % live.size()];
          if (x == 0) continue;
          std::set<int> sub; std::function<void(int)> w2 = [&](int id){ sub.insert(id); for (int c : kids[id]) w2(c); }; w2(x);
          if (sub.count(p)) continue;
          for (auto& [id, c] : kids) { auto it = std::find(c.begin(), c.end(), x); if (it != c.end()) { c.erase(it); dirty.insert(id); } }
          if (rng() % 3 == 0) {  // insert a wrapper: p -> w -> x
            int wnode = next_id++; kids[wnode] = {x}; labels[wnode] = "wrapper"; kids[p].push_back(wnode); dirty.insert(wnode);
          } else kids[p].push_back(x);
          dirty.insert(p); if (rng() % 2) dirty.insert(x);
        } else {  // relabel
          labels[p] = "relabelled " + std::to_string(rng() % 1000); dirty.insert(p);
        }
      }
      // sometimes forget a new node -> AXTree rejects the update
      if (rng() % 10 == 0 && dirty.size() > 1) { auto it = dirty.begin(); std::advance(it, rng() % dirty.size()); if (*it != 0) dirty.erase(it); }
      // keep only nodes still reachable
      reach.clear(); walk(0);
      std::set<int> s2; for (int d : dirty) if (reach.count(d)) s2.insert(d);
      send(s2);
      if (bridge->GetTree()->error() != err_before) { rejected++; err_before = bridge->GetTree()->error(); }
      for (int id = 0; id < next_id; id++) {
        auto d = bridge->GetFlutterPlatformNodeDelegateFromID(id).lock();
        if (!d) continue;
        if (d->GetAXNode() != bridge->GetTree()->GetFromId(id)) {
          stale_total++;
          if (argc > 3) { printf("STALE node %d at round %d step %d, calling GetName\n", id, r, step); fflush(stdout); std::string nm = d->GetName(); printf("read %zu\n", nm.size()); return 2; }
        } else {
          volatile size_t n = d->GetName().size(); (void)n;
        }
      }
    }
  }
  printf("RESULT: commits=%d tree-errors-changed=%d stale delegates=%d\n", commits, rejected, stale_total);
  return stale_total ? 1 : 0;
}
