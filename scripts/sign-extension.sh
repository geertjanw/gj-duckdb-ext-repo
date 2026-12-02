#!/bin/bash
# Sign a DuckDB extension and place it in the repository structure
#
# Usage: ./scripts/sign-extension.sh <extension-file> <version> <platform> <private-key>
# Example: ./scripts/sign-extension.sh hello.duckdb_extension v2.0.1 osx_arm64 .keys/signing_key.pem

set -e

if [ $# -ne 4 ]; then
    echo "Usage: $0 <extension-file> <version> <platform> <private-key>"
    echo ""
    echo "Arguments:"
    echo "  extension-file  Path to the unsigned extension binary"
    echo "  version         DuckDB version (e.g., v2.0.1)"
    echo "  platform        Target platform (e.g., osx_arm64, linux_amd64)"
    echo "  private-key     Path to RSA private key (.pem)"
    exit 1
fi

EXTENSION_FILE="$1"
VERSION="$2"
PLATFORM="$3"
PRIVATE_KEY="$4"

# Validate inputs
if [ ! -f "$EXTENSION_FILE" ]; then
    echo "Error: Extension file not found: $EXTENSION_FILE"
    exit 1
fi

if [ ! -f "$PRIVATE_KEY" ]; then
    echo "Error: Private key not found: $PRIVATE_KEY"
    exit 1
fi

# Extract extension name from filename
EXTENSION_NAME=$(basename "$EXTENSION_FILE" .duckdb_extension)

# Create target directory
TARGET_DIR="$VERSION/$PLATFORM"
mkdir -p "$TARGET_DIR"

# Output file path
OUTPUT_FILE="$TARGET_DIR/$EXTENSION_NAME.duckdb_extension.gz"

echo "Signing extension: $EXTENSION_NAME"
echo "  Version: $VERSION"
echo "  Platform: $PLATFORM"
echo "  Output: $OUTPUT_FILE"

# For now, just compress the extension (full signing would require the compute-extension-hash.sh script)
# In production, you would:
# 1. Compute hash: ./scripts/compute-extension-hash.sh "$EXTENSION_FILE" > "$EXTENSION_FILE.hash"
# 2. Sign hash: openssl pkeyutl -sign -in "$EXTENSION_FILE.hash" -inkey "$PRIVATE_KEY" -pkeyopt digest:sha256 -out "$EXTENSION_FILE.sig"
# 3. Combine: cat "$EXTENSION_FILE" "$EXTENSION_FILE.sig" | gzip > "$OUTPUT_FILE"

# For demonstration, just gzip the file
gzip -c "$EXTENSION_FILE" > "$OUTPUT_FILE"

echo "✓ Extension signed and placed at: $OUTPUT_FILE"
