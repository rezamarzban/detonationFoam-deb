#!/bin/bash
# build OpenFOAM-8 and pack it as openfoam8_*.deb
source /work/scripts/common.sh
set -e
install_tools
git clone --depth 1 --branch version-8 https://github.com/OpenFOAM/OpenFOAM-8.git $FOAM
bash /work/scripts/build-openfoam.sh "${JOBS:-4}" "${OPENFOAM_APPS:-minimal}"

set +e; source $FOAM/etc/bashrc; set -e
P=/tmp/pkg
mkdir -p $P$FOAM/platforms/$WM_OPTIONS
cp -a $FOAM/{etc,bin,wmake,src} $P$FOAM/
cp -a $FOAM/platforms/$WM_OPTIONS/{bin,lib} $P$FOAM/platforms/$WM_OPTIONS/
find $P$FOAM/src -type d -path '*/Make/linux*' -prune -exec rm -rf {} +
find $P$FOAM/platforms -type f -exec strip --strip-unneeded {} + 2>/dev/null || true

make_deb $P openfoam8 8-1 \
    "openmpi-bin, libopenmpi-dev, libreadline8, zlib1g, libgmp10, libmpfr6, libstdc++6, libgomp1, sed" \
    "OpenFOAM 8 (Foundation) for arm64"
