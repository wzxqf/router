#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="${SRC_DIR:-/workspace/immortalwrt-mt798x-rebase}"
REPO_URL="https://github.com/chasey-dev/immortalwrt-mt798x-rebase.git"
BRANCH="25.12"
UA3F_URL="https://github.com/SunBK201/UA3F.git"

if [[ ! -d "$SRC_DIR/.git" ]]; then
  git clone --depth 1 -b "$BRANCH" "$REPO_URL" "$SRC_DIR"
else
  git -C "$SRC_DIR" fetch origin "$BRANCH"
  git -C "$SRC_DIR" checkout "$BRANCH"
  git -C "$SRC_DIR" pull --ff-only
fi

cd "$SRC_DIR"
./scripts/feeds update -a
./scripts/feeds install -a

rm -rf package/UA3F
git clone --depth 1 "$UA3F_URL" package/UA3F
cp -a package/UA3F/openwrt/. package/UA3F/
python3 - <<'PY'
from pathlib import Path
p = Path('package/UA3F/Makefile')
s = p.read_text()
s = s.replace('$(CP) ../src/* $(PKG_BUILD_DIR)', '$(CP) ./src/* $(PKG_BUILD_DIR)')
p.write_text(s)
PY

mkdir -p files/etc/uci-defaults
cat > files/etc/uci-defaults/99-default-lan-ip <<'LANEOF'
#!/bin/sh
uci -q batch <<'UCIEOF'
set network.lan.ipaddr='192.168.5.1'
commit network
UCIEOF
exit 0
LANEOF
chmod +x files/etc/uci-defaults/99-default-lan-ip

cp /workspace/router/redmi-ax6000-ubootmod-ua3f.diffconfig .config
make defconfig
make download -j"$(nproc)" V=s
make -j"$(nproc)" V=s

MANIFEST="$(find bin/targets/mediatek/filogic -maxdepth 1 -name '*xiaomi_redmi-router-ax6000-ubootmod*.manifest' | head -n 1)"
test -n "$MANIFEST"
for pkg in ua3f iptables-mod-nfqueue kmod-nfnetlink-queue kmod-ipt-nfqueue; do
  grep -Eq "^${pkg} -" "$MANIFEST"
done
find "$PWD/bin/targets/mediatek/filogic" -maxdepth 1 -type f -name '*xiaomi_redmi-router-ax6000-ubootmod*sysupgrade*.itb' -print
