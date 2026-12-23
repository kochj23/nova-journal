#!/bin/bash
# Image Optimization Pipeline — runs before Hugo build
# Converts any remaining PNGs to WebP, generates 600px thumbnails,
# and ensures all images are optimized.
#
# Usage: ./scripts/optimize_images_pipeline.sh
# Called by: GitHub Actions deploy workflow (pre-build step)

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IMAGES_DIR="${REPO_ROOT}/static/images"

if ! command -v cwebp &>/dev/null; then
    echo "Installing webp tools..."
    if command -v apt-get &>/dev/null; then
        sudo apt-get install -y webp
    elif command -v brew &>/dev/null; then
        brew install webp
    else
        echo "ERROR: Cannot install cwebp. Please install manually."
        exit 1
    fi
fi

echo "=== Image Optimization Pipeline ==="

# Step 1: Convert any remaining PNGs to WebP
PNG_COUNT=0
while IFS= read -r -d '' png_file; do
    webp_file="${png_file%.png}.webp"
    if [[ ! -f "$webp_file" ]]; then
        cwebp -q 82 -resize 1200 0 "$png_file" -o "$webp_file" -quiet 2>/dev/null && rm "$png_file"
        PNG_COUNT=$((PNG_COUNT + 1))
    fi
done < <(find "$IMAGES_DIR" -name "*.png" -type f -print0 2>/dev/null)
echo "Converted ${PNG_COUNT} new PNGs to WebP"

# Step 1b: Fix any .png references in content frontmatter to .webp
CONTENT_DIR="${REPO_ROOT}/content"
FIX_COUNT=0
while IFS= read -r -d '' md_file; do
    if grep -q '\.png"' "$md_file"; then
        sed -i 's|\.png"|\.webp"|g' "$md_file"
        FIX_COUNT=$((FIX_COUNT + 1))
    fi
done < <(find "$CONTENT_DIR" -name "*.md" -type f -print0 2>/dev/null)
if [[ $FIX_COUNT -gt 0 ]]; then
    echo "Fixed ${FIX_COUNT} markdown files with .png → .webp refs"
fi

# Step 2: Generate thumbnails (600px) for all WebP images
# Thumbnails are not committed, so a fresh checkout has none and every deploy used to rebuild all of
# them (7,246 images, 4m40s of an 8-minute deploy, 2026-12-23). With THUMB_CACHE set, each thumbnail is
# kept under the SHA-1 of its source image: an unchanged image is a file copy, a new or replaced image
# is generated once. Without THUMB_CACHE the behaviour is the old one.
THUMB_COUNT=0
REUSED=0
SHA=$(command -v sha1sum || command -v shasum)
if [[ -n "${THUMB_CACHE:-}" ]]; then
    mkdir -p "$THUMB_CACHE"
    touch "$THUMB_CACHE/.run-start"
fi
while read -r hash webp_file; do
    webp_file="${webp_file#\*}"                      # sha1sum marks binary mode with a leading *
    dir=$(dirname "$webp_file")
    base=$(basename "$webp_file" .webp)
    thumb_file="${dir}/${base}-thumb.webp"
    cached="${THUMB_CACHE:+$THUMB_CACHE/$hash.webp}"

    if [[ -n "$cached" && -s "$cached" ]]; then
        cp "$cached" "$thumb_file"
        touch "$cached"                              # mark as still in use, see the prune below
        REUSED=$((REUSED + 1))
        continue
    fi

    # ponytail: one bad image must not fail the whole deploy (a 0-byte cover broke it 2026-10-18)
    [[ -s "$webp_file" ]] || { echo "WARN: skipping empty image ${webp_file#$REPO_ROOT/}"; continue; }

    # Generate 600px wide thumbnail
    cwebp -q 75 -resize 600 0 "$webp_file" -o "$thumb_file" -quiet 2>/dev/null \
        || { echo "WARN: thumbnail failed for ${webp_file#$REPO_ROOT/}"; continue; }
    [[ -n "$cached" ]] && cp "$thumb_file" "$cached"
    THUMB_COUNT=$((THUMB_COUNT + 1))
done < <(find "$IMAGES_DIR" -name "*.webp" ! -name "*-thumb.webp" -type f -print0 2>/dev/null | xargs -0 -r "$SHA")
echo "Generated ${THUMB_COUNT} thumbnails, reused ${REUSED} from cache"
if [[ -n "${THUMB_CACHE:-}" ]]; then
    # Drop thumbnails whose source image no longer exists, so the cache does not grow forever.
    find "$THUMB_CACHE" -name "*.webp" ! -newer "$THUMB_CACHE/.run-start" -delete
    rm -f "$THUMB_CACHE/.run-start"
fi
[[ -n "${GITHUB_OUTPUT:-}" ]] && echo "new_thumbs=${THUMB_COUNT}" >> "$GITHUB_OUTPUT"

# Step 3: Report final size
TOTAL_SIZE=$(du -sh "$IMAGES_DIR" 2>/dev/null | awk '{print $1}')
echo "Total images directory: ${TOTAL_SIZE}"
echo "=== Pipeline Complete ==="
