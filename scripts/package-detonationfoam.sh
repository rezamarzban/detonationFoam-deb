#!/bin/bash
# install openfoam8_*.deb, build detonationFoam and pack it as detonationfoam_*.deb
source /work/scripts/common.sh
set -e
install_tools
apt-get install -y "$OUT"/openfoam8_*.deb

REF=${DETONATIONFOAM_REF:-detonationFoam_V1.2_OF8}
git clone --depth 1 --branch "$REF" https://github.com/JieSun-pku/detonationFoam.git /opt/detonationFoam
SHA=$(git -C /opt/detonationFoam rev-parse HEAD)
rm -rf /opt/detonationFoam/.git
bash /work/scripts/build-detonationfoam.sh

set +e; source $FOAM/etc/bashrc; set -e
P=/tmp/pkg
DEST=$P$FOAM/platforms/$WM_OPTIONS
mkdir -p $DEST/bin $DEST/lib $P/opt/detonationFoam
# install next to the OpenFOAM binaries, so every user finds them (not only root)
cp -a "$FOAM_USER_APPBIN"/. $DEST/bin/
cp -a "$FOAM_USER_LIBBIN"/. $DEST/lib/
strip --strip-unneeded $DEST/bin/* $DEST/lib/*.so
cp -a /opt/detonationFoam/tutorials $P/opt/detonationFoam/
echo "$REF $SHA" > $P/opt/detonationFoam/commit.txt

make_deb $P detonationfoam "1.2-1+g${SHA:0:7}" "openfoam8 (= 8-1)" "detonationFoam solver for OpenFOAM 8"
