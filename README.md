# Vekendian's HCR2 Dumped Libraries

A collection of libcocos2dcpp.so memory dumps from Hill Climb Racing 2 (com.fingersoft.hcr2), captured at runtime for reverse engineering and modding research.

## Dumps

| Version | Architecture | File |
|---------|--------------|------|
| 1.77.2 | arm64 | com.fingersoft.hcr2_1.77.2-arm64.bin.xz |
| 1.77.2 | x86_64 | com.fingersoft.hcr2_1.77.2-x86_64.bin.xz |
| 1.77.0 | arm64 | com.fingersoft.hcr2_1.77.0-arm64.bin.xz |

All dumps captured via GameGuardian's gg.dumpMemory() on a live process. Base address is 0x0 for all files.

## Usage

```bash
# Decompress
xz -d com.fingersoft.hcr2_1.77.2-arm64.bin.xz

# Load into IDA/Ghidra at base address 0x0
```

## Disclaimer

These dumps are for educational and research purposes only. Hill Climb Racing 2 is copyright Fingersoft. Do not use for cheating in online play or violating the game's ToS.

## License

No license -- all rights reserved by respective owners. This repository exists solely for archival and research access.