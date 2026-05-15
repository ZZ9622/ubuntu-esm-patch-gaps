# Ubuntu 24.04 ESM Patch Gaps: PoC Collection

Reproducible Proof-of-Concept exploits for security patches not backported to Ubuntu 24.04 ESM.

## Quick Start

```bash
cd pocs/libxml2-4982ee83-sgml-stack
./run_poc.sh
```

Expected output: Process timeout after 32 seconds (infinite recursion confirmed)

## PoCs

### libxml2-4982ee83: SGML Catalog Stack Overflow
- **Upstream**: 4982ee83f91ed598de793b280c8990646726c440
- **Type**: Stack overflow via infinite recursion
- **Ubuntu 24.04 status**: NOT BACKPORTED

