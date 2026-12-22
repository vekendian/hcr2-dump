# Vekendian's HCR2 Dumped Libraries

A collection of `libcocos2dcpp.so` memory dumps from Hill Climb Racing 2 (com.fingersoft.hcr2), captured at runtime for reverse engineering and modding research.

## 📦 Dumps

| Version | Architecture | Address Range | Size (compressed) | SHA256 |
|---------|--------------|---------------|-------------------|--------|
| 1.77.2 | arm64 | `0x78c5006000`–`0x78c7613000` | ~38 MB → ~8 MB | `com.fingersoft.hcr2_1.77.2-arm64_0x78c5006000-0x78c7613000.bin.xz` |
| 1.77.2 | x86_64 | full library | ~39 MB → ~8 MB | `dumped_lib_1.77.2_x86_64.bin.xz` |
| 1.77.0 | arm64 | `0x71782d6000`–`0x717a8e3000` | ~38 MB (uncompressed) | `com.fingersoft.hcr2_1.77.0-arm64_0x71782d6000-0x717a8e3000.bin` |

All dumps are captured via GameGuardian's `gg.dumpMemory()` on a live process, preserving runtime relocations and JIT regions.

## 🏷️ Badges

![GitHub repo size](https://img.shields.io/github/repo-size/vekendian/hcr2-dump)
![GitHub last commit](https://img.shields.io/github/last-commit/vekendian/hcr2-dump)
![GitHub license](https://img.shields.io/github/license/vekendian/hcr2-dump)
![Game](https://img.shields.io/badge/Game-Hill%20Climb%20Racing%202-orange)
![Package](https://img.shields.io/badge/Package-com.fingersoft.hcr2-blue)
![Architecture](https://img.shields.io/badge/Arch-arm64%20%7C%20x86__64-green)
![Dumped with](https://img.shields.io/badge/Dumped%20with-GameGuardian%20101.4-red)

## 🔧 Usage

```bash
# Decompress
xz -d com.fingersoft.hcr2_1.77.2-arm64_0x78c5006000-0x78c7613000.bin.xz

# Load into IDA/Ghidra at the base address shown in the filename
# arm64: base = 0x78c5006000
# x86_64: base = 0x0 (full library dump, relocate as needed)
```

## 📁 Structure

```
.
├── com.fingersoft.hcr2_1.77.0-arm64_0x71782d6000-0x717a8e3000.bin
├── com.fingersoft.hcr2_1.77.2-arm64_0x78c5006000-0x78c7613000.bin.xz
├── dumped_lib_1.77.2_x86_64.bin.xz
└── tools/
    └── dump_lib.lua        # GameGuardian script used for dumping
```

## ⚠️ Disclaimer

These dumps are for educational and research purposes only. Hill Climb Racing 2 is copyright Fingersoft. Do not use for cheating in online play or violating the game's ToS.

## 📄 License

No license — all rights reserved by respective owners. This repository exists solely for archival and research access.