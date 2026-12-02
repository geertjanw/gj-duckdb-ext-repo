# Contributing to the Extension Repository

This repository is a demonstration of how to publish DuckDB extensions. If you have suggestions or improvements, please open an issue or pull request.

## Contributing Extensions

To contribute a new extension to this repository:

1. **Build the extension** using the [DuckDB extension template](https://github.com/duckdb/extension-template)
2. **Sign the extension** using the signing script
3. **Create a pull request** with the signed extension files

## Building Extensions

Extensions must be built for multiple platforms. Follow the [extension template](https://github.com/duckdb/extension-template) for build instructions.

Supported platforms:
- Linux x86_64 (`linux_amd64`)
- macOS Intel (`osx_amd64`)
- macOS Apple Silicon (`osx_arm64`)
- Windows x86_64 (`windows_amd64`)
- Linux ARM (`linux_aarch64`)
- WebAssembly with exception handling (`wasm_eh`)
- WebAssembly MVP (`wasm_mvp`)

## Signing Extensions

All extensions must be signed with the repository's private key (security: this is kept private and not shared in the repository).

```bash
./scripts/sign-extension.sh \
  build/release/extension/my_extension.duckdb_extension \
  v2.0.1 \
  osx_arm64 \
  .keys/signing_key.pem
```

## Pull Request Process

1. Build your extension for all target platforms
2. Sign each platform variant
3. Place signed files in `v<version>/<platform>/` directories
4. Update `README.md` if adding a new extension
5. Submit a pull request

## Code of Conduct

Please be respectful and constructive in all interactions.

## Questions?

Refer to:
- [DuckDB Documentation](https://duckdb.org/docs/)
- [Extension Template](https://github.com/duckdb/extension-template)
- [Extension Repository Template](https://github.com/duckdb/extension-repository-template)
