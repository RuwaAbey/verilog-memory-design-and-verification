#!/bin/bash

set -e

# Configure Vivado environment
source "${VIVADO_SETTINGS:-/tools/Xilinx/Vivado/2024.2/settings64.sh}"

# Navigate to the project directory
cd "$(dirname "$0")"

# Execute Makefile
make "$@"
