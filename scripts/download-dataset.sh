#!/usr/bin/env bash
set -euo pipefail

# ──────────────────────────────────────────────────────
# OpenRCA Dataset Download Script
# Repo: openrca-bank-dates-early
# System: Bank | Slice: dates-early
# Dates: 2021_03_04, 2021_03_06, 2021_03_07, 2021_03_09, 2021_03_10
# Raw: ~12 GB | Compressed: ~6 GB
# ──────────────────────────────────────────────────────

GOOGLE_DRIVE_FOLDER="1wGiEnu4OkWrjPxfx5ZTROnU37-5UDoPM"
DATASET_ROOT="dataset"

echo "📥 Downloading OpenRCA dataset from Google Drive..."
echo "   Folder ID: ${GOOGLE_DRIVE_FOLDER}"
echo "   Target: Bank — dates-early (2021_03_04, 2021_03_06, 2021_03_07, 2021_03_09, 2021_03_10)"

# Install gdown if missing
pip install -q gdown

# Download entire OpenRCA dataset (68 GB total, filtered after)
gdown --folder "https://drive.google.com/drive/folders/${GOOGLE_DRIVE_FOLDER}" \
      -O "${DATASET_ROOT}/" \
      --remaining-ok

echo ""
echo "📂 Filtering to keep only target dates..."
python3 scripts/filter-dates.py

# Report size
echo ""
echo "📊 Dataset size after filtering:"
du -sh "${DATASET_ROOT}/" 2>/dev/null || true

echo ""
echo "✅ Download + filter complete for bank-early"
