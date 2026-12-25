# shared by the two package scripts; they run as root in an ubuntu:20.04 arm64 container
export DEBIAN_FRONTEND=noninteractive USER=root FOAM_INST_DIR=/opt/OpenFOAM
OUT=/work/out
FOAM=/opt/OpenFOAM/OpenFOAM-8
mkdir -p "$OUT"
trap 'cp /opt/*.log "$OUT"/ 2>/dev/null' EXIT

install_tools() {
    apt-get update
    apt-get install -y --no-install-recommends build-essential cmake flex libfl-dev bison git ca-certificates \
        zlib1g-dev libreadline-dev libncurses-dev libgmp-dev libmpfr-dev libopenmpi-dev openmpi-bin binutils
}

make_deb() {   # root package version depends description
    mkdir -p "$1/DEBIAN"
    cat > "$1/DEBIAN/control" <<CTL
Package: $2
Version: $3
Architecture: arm64
Maintainer: ${MAINTAINER:-unknown <noreply@example.com>}
Installed-Size: $(du -sk "$1" | cut -f1)
Depends: $4
Section: science
Priority: optional
Description: $5
CTL
    dpkg-deb --root-owner-group -Zxz --build "$1" "$OUT/${2}_${3}_arm64.deb"
}
