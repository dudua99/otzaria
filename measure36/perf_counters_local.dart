// LOCAL MEASUREMENT ONLY (speed36), never committed.
final Map<String, int> perfCounts = <String, int>{};
void perfCount(String key, [int by = 1]) =>
    perfCounts[key] = (perfCounts[key] ?? 0) + by;
