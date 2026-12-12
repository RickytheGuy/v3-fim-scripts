#!/bin/bash
# Run one pass of compute.py on one DEM tile: ./compute.sh <pass> <dem.tif>. Run by run_usa.sh or run_world.sh:
# pass 1 on every tile, then pass 2 (see compute.py).
#
# Its settings are in config.sh 
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/config.sh"

module purge
module load miniforge3 http_proxy
conda activate flood

PASS=$1
DEM=$2

python "$(dirname "${BASH_SOURCE[0]}")/compute.py" \
    --pass "$PASS" \
    --dem "$DEM" \
    --dem-dir "$DEM_DIR" \
    --landcover-dir "$LANDCOVER_DIR" \
    --streamlines-dir "$STREAMLINES_DIR" \
    --lakes "$LAKES" \
    --ocean "$OCEAN" \
    --n-file "$N_FILE" \
    ${RETURN_PERIOD_FILE:+--return-period-file "$RETURN_PERIOD_FILE"} \
    ${RETURN_PERIOD_VARIABLE:+--return-period-variable "$RETURN_PERIOD_VARIABLE"} \
    ${FDC_FILE:+--fdc-file "$FDC_FILE"} \
    ${FDC_VARIABLE:+--fdc-variable "$FDC_VARIABLE"} \
    --output-dir "$OUTPUT_DIR" \
    ${COPY_DIR:+--copy-dir "$COPY_DIR"}
