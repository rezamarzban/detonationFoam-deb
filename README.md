# detonationfoam-deb

GitHub Actions builds two **Ubuntu 20.04 arm64** packages:

- `openfoam8_8-1_arm64.deb`
- `detonationfoam_1.2-1+g<commit>_arm64.deb`

These are not native Termux packages. On Android, use them inside an Ubuntu 20.04 proot or VM.

## Build

Push this folder to a GitHub repository, then run **Actions > build-debs > Run workflow** and download the artifacts.
To publish a release: `git tag v1 && git push origin v1`.

## Install

    apt update
    apt install ./openfoam8_*.deb ./detonationfoam_*.deb
    source /opt/OpenFOAM/OpenFOAM-8/etc/bashrc

## Run

    cp -r /opt/detonationFoam/tutorials/1D_NH3_O2_cracking_0.3_detonation ~/case
    cd ~/case
    detonationFoam_V2.0

The tutorial is a long run; reduce `endTime` in `system/controlDict` for a quick check.
