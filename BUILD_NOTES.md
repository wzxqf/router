# Redmi AX6000 ubootmod ImmortalWrt build notes

Target build only: Xiaomi Redmi Router AX6000 `ubootmod` / OpenWrt U-Boot layout / 110M layout. Do not use the stock profile for this request, and do not recommend a `factory` image for flashing.

The intended final flashing artifact is the generated `sysupgrade` image under:

```text
/workspace/immortalwrt-mt798x-rebase/bin/targets/mediatek/filogic/*xiaomi_redmi-router-ax6000-ubootmod*sysupgrade*.itb
```

The Google Drive reference firmware could not be downloaded in this non-interactive environment because `gdown` reported that it could not retrieve a public file link. Therefore the local configuration mirrors the requested device/profile/packages and adds UA3F, but the Drive image contents could not be parsed here.

The current environment also blocked required upstream source downloads through its proxy with HTTP 403 responses (for example kernel.org/OpenWrt source mirrors and GNU mirrors). Because `make download` cannot fetch required tarballs, a complete firmware image and manifest were not produced in this run.
