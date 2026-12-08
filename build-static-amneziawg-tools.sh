
#! /bin/bash

set -e

WORKSPACE=/tmp/workspace
mkdir -p $WORKSPACE
mkdir -p /work/artifact

# amneziawg-tools
cd $WORKSPACE
git clone https://github.com/amnezia-vpn/amneziawg-tools
cd amneziawg-tools/src
LDFLAGS="-static --static -no-pie -s" make WITH_WGQUICK=yes
make install

# wireguard-tools
cd $WORKSPACE
git clone https://git.zx2c4.com/wireguard-tools
cd wireguard-tools/src
LDFLAGS="-static --static -no-pie -s" make
make install

cd /usr/bin
tar vcJf ./awg.tar.xz awg awg-quick
tar vcJf ./wg.tar.xz wg wg-quick
mv ./wg.tar.xz ./awg.tar.xz /work/artifact/
