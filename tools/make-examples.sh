#!/bin/sh
# Makes the Saturation Equalizer before/after on this page with the
# installed GEGL operation and the gegl command line, at the band values of
# the screenshot on the page.
#   tools/make-examples.sh <folder for downloads>
# Photo, Wikimedia Commons, CC0, Dktue: View in an easterly direction
# towards the Western Alps at the location of Grenoble.jpg
set -e
dl=${1:?folder for downloads}
img=$(CDPATH='' cd -- "$(dirname "$0")/.." && pwd)/img
mkdir -p "$dl" "$img"
f="$dl/alps.jpg"
[ -f "$f" ] || curl -sL -o "$f" \
  "https://commons.wikimedia.org/wiki/Special:FilePath/View_in_an_easterly_direction_towards_the_Western_Alps_at_the_location_of_Grenoble.jpg"
h=$(python3 -I -c "import sys; from PIL import Image; im=Image.open(sys.argv[1]); print(round(im.height*1200/im.width))" "$f")
gegl "$f" -o "$dl/alps-small.png" -- gegl:scale-size x=1200 y="$h" sampler=cubic
gegl "$dl/alps-small.png" -o "$dl/alps-eq.png" -- equalizer:saturation \
  band-1=3.49 band-2=3.29 band-3=2.80 band-4=1.99 band-5=1.39 band-6=1.00
python3 -I -c "
import sys
from PIL import Image
d, i = sys.argv[1], sys.argv[2]
Image.open(d + '/alps-small.png').convert('RGB').save(i + '/saturation-before.jpg', quality=90)
Image.open(d + '/alps-eq.png').convert('RGB').save(i + '/saturation-after.jpg', quality=90)
" "$dl" "$img"
