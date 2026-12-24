while pgrep -f "pix/run.sh branch" >/dev/null; do sleep 5; done
cd /tmp/w/pw && git checkout upstream/dev -- lib/text_book/view/combined_view/combined_book_screen.dart && mv lib/widgets/misc/pixel_snapped_scroll_offset.dart /tmp/w/pix/psso.dart.bak
/tmp/w/pix/run.sh dev
cd /tmp/w/pw && git checkout HEAD -- lib/text_book/view/combined_view/combined_book_screen.dart && mv /tmp/w/pix/psso.dart.bak lib/widgets/misc/pixel_snapped_scroll_offset.dart
touch /tmp/w/q/devdone
