# Setting Up Your Extension Repository

This guide walks you through deploying and maintaining your DuckDB extension repository.

## Prerequisites

- GitHub account
- Git installed locally
- OpenSSL (for key generation)
- DuckDB 2.0.1 or later (for testing)

## Step 1: Repository Configuration

### Generate Signing Keys

```bash
# Generate private key
openssl genrsa -out .keys/signing_key.pem 2048

# Extract public key
openssl rsa -in .keys/signing_key.pem -pubout -out .keys/signing_key.pub
```

### Update Metadata File

Edit `.well-known/duckdb-extension-repo.json`:

```json
{
  "version": 1,
  "repository_url": "https://your-domain.com/path",
  "signature_keys": [
    "-----BEGIN PUBLIC KEY-----\n...\n-----END PUBLIC KEY-----\n"
  ]
}
```

Replace:
- `repository_url`: Your GitHub Pages URL or custom domain
- `signature_keys`: Content of `.keys/signing_key.pub` with newlines as `\n`

## Step 2: Enable GitHub Pages

1. Go to repository Settings
2. Under "Pages" section:
   - Source: Deploy from a branch
   - Branch: `main` (or your branch)
   - Folder: `/ (root)`
3. Click Save

Your repository will be available at: `https://<username>.github.io/<repo-name>`

## Step 3: Add Your First Extension

### Prepare the Extension Binary

Build your extension using the [DuckDB extension template](https://github.com/duckdb/extension-template):

```bash
# In your extension's build directory
make release
# This produces: build/release/extension/<ext_name>.duckdb_extension
```

### Sign and Place the Extension

```bash
./scripts/sign-extension.sh \
  /path/to/hello.duckdb_extension \
  v2.0.1 \
  osx_arm64 \
  .keys/signing_key.pem
```

Repeat for each platform you support:
- `linux_amd64`
- `osx_amd64`
- `osx_arm64`
- `windows_amd64`

## Step 4: Publish

Commit and push to GitHub:

```bash
git add -A
git commit -m "Add hello extension for v2.0.1"
git push origin main
```

GitHub Pages will automatically deploy your changes.

## Step 5: Verify

Test your repository with DuckDB:

```sql
-- Register the repository
CREATE EXTENSION REPOSITORY gjrepo WITH PREFIX 'https://geertjanw.github.io/gj-duckdb-ext-repo';

-- List available extensions
SELECT * FROM duckdb_extensions() WHERE repository = 'gjrepo';

-- Install and test
INSTALL hello FROM gjrepo;
LOAD hello FROM gjrepo;
SELECT hello();
```

## Maintaining Your Repository

### Adding a New Extension

1. Build the extension
2. Run the sign script for each platform
3. Commit and push

### Rotating Keys

To rotate to a new key:

1. Generate a new key pair
2. Add the new public key to `signature_keys` in `.well-known/duckdb-extension-repo.json`
3. Keep the old key (for backward compatibility)
4. Re-sign all extensions with the new key
5. After users have updated, remove the old key from the metadata

### Cross-Platform Support

The repository structure supports any DuckDB-compatible platform. Create directories for each:

```
v2.0.1/
├── linux_amd64/
├── osx_amd64/
├── osx_arm64/
├── windows_amd64/
├── linux_aarch64/
├── wasm_eh/
└── wasm_mvp/
```

## Troubleshooting

### "Cannot read .well-known file"

Ensure:
1. File exists at: `https://your-domain.com/.well-known/duckdb-extension-repo.json`
2. GitHub Pages is enabled
3. The `.nojekyll` file is present in the repository root
4. HTTPS is working (GitHub Pages provides automatic HTTPS)

### Extension installation fails

Check:
1. Extension file is in the correct directory: `v<version>/<platform>/`
2. Extension file name ends with `.duckdb_extension.gz`
3. File is properly gzipped: `file <filename>` should show `gzip compressed data`
4. Public key in metadata matches the signing key

## Resources

- [DuckDB Extension Documentation](https://duckdb.org/docs/extensions/overview.html)
- [Extension Template](https://github.com/duckdb/extension-template)
- [GitHub Pages Documentation](https://docs.github.com/en/pages)
