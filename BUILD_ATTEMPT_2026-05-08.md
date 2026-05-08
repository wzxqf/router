# Build attempt on 2026-05-08

Command run from `/workspace/router`:

```sh
./build-redmi-ax6000-ubootmod-ua3f.sh 2>&1 | tee /workspace/router/build-redmi-ax6000-ubootmod-ua3f.log
```

Result: the build was retried, but the environment still blocked required upstream source downloads with HTTP 403 responses during `make download`, so no final firmware image or manifest was generated.

Confirmed progress before failure:

- ImmortalWrt source repository was already on branch `25.12` and up to date.
- Feeds were updated/installed.
- UA3F was recloned into `package/UA3F`.
- `make defconfig` completed and wrote `.config`.
- `make download` started but failed while fetching required source archives, including:
  - `autoconf-2.72.tar.xz`
  - `gdb-16.3.tar.xz`
  - `binutils-2.44.tar.xz`
  - `linux-6.12.79.tar.xz`

Representative failure from the captured build log:

```text
curl: (22) The requested URL returned error: 403
Download failed.
No more mirrors to try - giving up.
```

Because the build did not pass `make download`, there is currently no generated Redmi AX6000 ubootmod sysupgrade image under `bin/targets/mediatek/filogic`, and the manifest validation step could not run.

The intended ubootmod-only sysupgrade artifact remains:

```text
/workspace/immortalwrt-mt798x-rebase/bin/targets/mediatek/filogic/*xiaomi_redmi-router-ax6000-ubootmod*sysupgrade*.itb
```

Do not use or recommend a stock-profile image or a factory image for this request.
