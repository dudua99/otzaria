| run kind | n | reveal ms | tz sync ms | acronyms sync ms | aramaic sync ms | laaz sync ms | fonts sync ms (max cb) | fonts wall ms | acr wall ms | heap after GC MB | RSS MB |
|---|---|---|---|---|---|---|---|---|---|---|---|
| normal-acr,ara | 5 | 2215 | 4.6 | - | - | 1.0 | 0.1 (0.1) | 270 | - | 119.7 | 880 |
| normal-fonts | 5 | 2088 | 5.4 | 0.9 | 0.7 | 0.8 | - (-) | - | 826 | 133.1 | 914 |
| normal-none | 5 | 2052 | 6.1 | 0.7 | 0.8 | 1.0 | 0.2 (0.1) | 222 | 766 | 135.3 | 892 |
| weak-none | 5 | 3610 | 9.4 | 4.2 | 0.5 | 1.1 | 3.2 (2.9) | 830 | 4528 | 132.9 | 846 |

raw per run (heap MB):
normal-acr,ara [123.9, 119.7, 118.9, 118.9, 120.2]
normal-fonts [133.1, 133.1, 132.6, 134.5, 132.8]
normal-none [133.4, 135.3, 139.1, 132.9, 136.6]
weak-none [132.9, 132.9, 132.9, 132.8, 132.9]

class diff none - normal-acr,ara (MB, |diff| > 0.3):
  _TwoByteString: +10.3
  _ImmutableList: +2.0
  _List: +1.5
  _Uint32List: +0.7
  AramaicDictionaryEntry: +0.3
  _Record: +0.3

class diff none - normal-fonts (MB, |diff| > 0.3):
  _TwoByteString: +1.5
