#!/bin/bash

YEAR=$1

# -----------------------------
# Basic safety checks
# -----------------------------
if [[ -z "$YEAR" ]]; then
  echo "ERROR: No year provided."
  echo "Usage: ./set_forcing.sh <YEAR>"
  exit 1
fi

if ! [[ "$YEAR" =~ ^[0-9]{4}$ ]]; then
  echo "ERROR: YEAR must be a 4-digit number."
  echo "Got: $YEAR"
  exit 1
fi

BASE=/work/gg0304/g260239/datasets/ACE2
FORCING=${BASE}/FORCING
ARCHIVE=${BASE}/COMPLETEFORCING_LANINA

FILE1=${ARCHIVE}/forcing_${YEAR}.nc
FILE2=${ARCHIVE}/forcing_$((YEAR+1)).nc

# -----------------------------
# Check files exist
# -----------------------------
if [[ ! -f "$FILE1" ]]; then
  echo "ERROR: $FILE1 not found"
  exit 1
fi

if [[ ! -f "$FILE2" ]]; then
  echo "ERROR: $FILE2 not found"
  exit 1
fi

# -----------------------------
# Clean FORCING directory
# -----------------------------
echo "Cleaning FORCING directory..."
rm -f ${FORCING}/*.nc

# -----------------------------
# Copy forcing files
# -----------------------------
echo "Copying forcing files for ${YEAR} and $((YEAR+1))..."
cp ${FILE1} ${FORCING}/
cp ${FILE2} ${FORCING}/

echo "FORCING directory now contains:"
ls ${FORCING}

echo "Done."