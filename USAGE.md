# Using the GJ Extension Repository

This guide explains how to install and use extensions from this repository.

## Registration

### Method 1: By Prefix (Recommended)

For DuckDB 2.0.1+:

```sql
CREATE EXTENSION REPOSITORY gjrepo WITH PREFIX 'https://geertjanw.github.io/gj-duckdb-ext-repo';
```

### Method 2: By Host (DuckDB 2.0.1+ with valid HTTPS domain only)

If the repository is served from a domain with valid SSL certificate and `.well-known` file:

```sql
CREATE EXTENSION REPOSITORY your-domain.com;
```

## Installation

Once registered, install and load extensions:

```sql
-- Check available extensions
SELECT * FROM duckdb_extensions() WHERE repository = 'gjrepo';

-- Install
INSTALL hello FROM gjrepo;

-- Load
LOAD hello FROM gjrepo;

-- Use
SELECT hello();
```

## List Extensions

```sql
-- Show all registered repositories
SELECT * FROM duckdb_extension_repositories();

-- Show extensions from a specific repository
SELECT * 
FROM duckdb_extensions() 
WHERE repository = 'gjrepo';
```

## Security Verification

When you first create a repository, DuckDB displays the public key fingerprint:

```
Public key fingerprint: sha256:abc123def456...
```

Verify this matches the official fingerprint published by the repository maintainer. For this repository, the fingerprint is published in the README.

## Troubleshooting

### "Repository not found"

Check that:
1. URL is correct: `https://geertjanw.github.io/gj-duckdb-ext-repo`
2. The `.well-known/duckdb-extension-repo.json` file is accessible
3. You're using DuckDB 2.0.1 or later

### "Extension not found"

Ensure:
1. The extension is listed in `duckdb_extensions()`
2. Your DuckDB version matches the extension's platform
3. Extension files are in the correct directory structure

### "Signature verification failed"

This means:
1. The extension was corrupted during download
2. The signing key was changed without updating the metadata
3. The extension was built with a different key than what's in the metadata

Contact the repository maintainer if you see this error.

## Resources

- [DuckDB Extensions Documentation](https://duckdb.org/docs/extensions/overview.html)
- [DuckDB 2.0 Release Notes](https://duckdb.org/2026/11/18/announcing-duckdb-200)
