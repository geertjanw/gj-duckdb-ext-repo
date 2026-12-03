# GJ DuckDB Extension Repository

A custom DuckDB extension repository hosted on GitHub Pages. This repository demonstrates how to create and publish signed DuckDB extensions.

## Repository URL

```
https://geertjanw.github.io/gj-duckdb-ext-repo
```

## Supported Extensions

- `waddle` - Template extension for DuckDB v2.0.1

## How to Use

### Register the Repository

```sql
-- DuckDB 2.0.1+
SET allow_extension_repositories = 'allowed';
CREATE EXTENSION REPOSITORY geertjanw.github.io;
```

### Install and Load Extensions

```sql
-- Install
INSTALL waddle FROM geertjanw.github.io;

-- Load
LOAD waddle FROM geertjanw.github.io;

-- Use it
SELECT waddle_function();
```

## Security

Extensions in this repository are cryptographically signed with RSA-2048. The public key is published in `.well-known/duckdb-extension-repo.json`.

**Public Key Fingerprint:**
```
sha256:XXXXXXXXXXXXXXXXXXXXXXXX
```

Verify this fingerprint matches what DuckDB reports when registering the repository.

## Directory Structure

```
.
├── .well-known/
│   └── duckdb-extension-repo.json    # Repository metadata and public key
├── v2.0.0/
│   ├── linux_amd64/
│   │   └── hello.duckdb_extension.gz
│   ├── osx_amd64/
│   │   └── hello.duckdb_extension.gz
│   ├── osx_arm64/
│   │   └── hello.duckdb_extension.gz
│   └── windows_amd64/
│       └── hello.duckdb_extension.gz
├── README.md
└── .gitignore
```

## Building Extensions

Extensions in this repository are built from the [DuckDB extension template](https://github.com/duckdb/extension-template).

## Licensing

This repository and its extensions are provided as examples for the DuckDB community.
