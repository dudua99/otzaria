
  // offB (#443/#444/#421): plugin updated every week; each build keeps the same
  // Otzaria range, so every newer build covers the older one. Does the drive keep
  // one file per plugin, or the whole history?
  test('offB: weekly updates of one plugin do not pile up on the drive',
      () async {
    List<Map<String, dynamic>> weekly(int n) => [
          {
            'id': 'a',
            'name': 'אלף',
            'version': '1.$n.0',
            'compatibleWith': '0.9.97',
            'downloadUrl': '/api/plugins/a/download',
            'versions': [
              for (var i = n; i >= 0; i--)
                {
                  'version': '1.$i.0',
                  'compatibleWith': '0.9.97',
                  'downloadUrl': i == n
                      ? '/api/plugins/a/download'
                      : '/api/plugins/a@1.$i.0/download',
                  if (i == n) 'isLatest': true,
                },
            ],
          },
        ];
    for (var week = 0; week <= 5; week++) {
      if (week > 0) await _ageTargets(temp.path, const Duration(days: 8));
      await sync(_Site(plugins: weekly(week)), appVersions: ['0.9.98']);
    }
    final files = Directory(PluginMirrorStore(temp.path).pluginDir('a'))
        .listSync()
        .map((e) => p.basename(e.path))
        .where((n) => n.endsWith('.otzplugin'))
        .toList()
      ..sort();
    // ignore: avoid_print
    print('offB files on drive after 6 weekly updates: $files');
    expect(files, ['plugin-1.5.0.otzplugin']);
  });
}
