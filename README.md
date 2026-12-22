# HCR2 Dumps

A collection of libcocos2dcpp.so memory dumps from Hill Climb Racing 2 (com.fingersoft.hcr2), captured at runtime for reverse engineering and modding research.

## Dumps

| Version | Architecture | File |
|---------|--------------|------|
| 1.77.2 | arm64 | dumps/com.fingersoft.hcr2_1.77.2-arm64.bin.xz |
| 1.77.2 | x86_64 | dumps/com.fingersoft.hcr2_1.77.2-x86_64.bin.xz |
| 1.77.0 | arm64 | dumps/com.fingersoft.hcr2_1.77.0-arm64.bin.xz |

All dumps captured via GameGuardian's gg.dumpMemory() on a live process. Base address is 0x0 for all files.

## Usage

```bash
# Decompress
xz -d dumps/com.fingersoft.hcr2_1.77.2-arm64.bin.xz

# Load into IDA/Ghidra at base address 0x0
```

## License

No license -- all rights reserved by respective owners. This repository exists solely for archival and research access.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for instructions on adding new dumps.