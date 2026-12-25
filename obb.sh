set -e
S=dec/assets/bin/Data/settings.xml
if [ "$1" = pre ]; then
  cat $S
  sed -i -E 's/(name="useObb">)True/\1False/' $S
  grep -q 'useObb">False' $S
else
  unzip -q -o *.xapk 'Android/obb/*'
  unzip -q -o Android/obb/*/*.obb -d ob
  (cd ob && zip -q -0 -r ../u.apk assets)
fi
