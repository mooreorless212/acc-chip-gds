#!/bin/bash
# Usage: make_release.sh <final stripped+prechecked GDS> <run tag r17|r17t>
# Copies the GDS here, gzips it, writes CHECKSUMS.txt (of the UNCOMPRESSED GDS), verifies the gz round-trip.
set -euo pipefail
SRC=$1; TAG=$2; D=$(cd "$(dirname "$0")" && pwd)
cp "$SRC" "$D/chip_top.gds"
cd "$D"; rm -f chip_top.gds.gz; gzip -9 -k chip_top.gds
MD5=$(md5sum chip_top.gds | cut -d' ' -f1); SHA1=$(sha1sum chip_top.gds | cut -d' ' -f1); SHA256=$(sha256sum chip_top.gds | cut -d' ' -f1)
RT=$(gunzip -c chip_top.gds.gz | sha256sum | cut -d' ' -f1)
[ "$RT" = "$SHA256" ] || { echo "gz round-trip MISMATCH"; exit 1; }
cat > CHECKSUMS.txt <<EOT
# Run $TAG. Checksums of the UNCOMPRESSED chip_top.gds (enter these in the wafer.space form)
MD5     $MD5
SHA1    $SHA1
SHA256  $SHA256
# chip_top.gds.gz decompresses to the file above (verified: gunzip -c chip_top.gds.gz | sha256sum)
# Size: $(stat -c %s chip_top.gds) bytes uncompressed, $(stat -c %s chip_top.gds.gz) bytes gz
EOT
sed -i "s/^- Run: .*/- Run: $TAG/" README.md
cat CHECKSUMS.txt
