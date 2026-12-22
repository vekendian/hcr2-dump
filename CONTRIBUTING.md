# Contributing

## Adding New Dumps

1. **Capture the dump** using `tools/dump_lib.lua` in GameGuardian (or via Nexus Link).

2. **Compress the dump** with xz at maximum compression:
   ```bash
   xz -9 com.fingersoft.hcr2_<version>-<arch>.bin
   ```

3. **Place the compressed file** in the `dumps/` directory:
   ```
   dumps/com.fingersoft.hcr2_<version>-<arch>.bin.xz
   ```

4. **Update README.md** with the new entry in the Dumps table.

5. **Commit and push**:
   ```bash
   git add dumps/com.fingersoft.hcr2_<version>-<arch>.bin.xz README.md
   git commit -m "Add <version> <arch> dump"
   git push origin main
   ```

## Requirements

- **Must be compressed** with `xz -9` (maximum compression).
- **Filename format**: `com.fingersoft.hcr2_<version>-<arch>.bin.xz`
  - Version: e.g., `1.77.2`
  - Architecture: `arm64` or `x86_64`
- **Base address**: All dumps are captured with base address 0x0 (no addresses in filename).
- **Only libcocos2dcpp.so** dumps are accepted.

## Dump Script

Use `tools/dump_lib.lua` which automatically:
- Finds all mappings of `libcocos2dcpp.so`
- Dumps the contiguous span via `gg.dumpMemory()`
- Outputs `<package>_<version>-<arch>.bin`
- Run from a file (not inline) so `gg.getFile()` resolves the output directory.