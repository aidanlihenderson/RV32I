#!/bin/bash

# Use the Homebrew-managed Verilator installation.
unset VERILATOR_ROOT

# Prioritize Homebrew executables.
export PATH="/opt/homebrew/bin:$PATH"

# Workaround for macOS C++ standard library header discovery.
export CPLUS_INCLUDE_PATH="$(xcrun --show-sdk-path)/usr/include/c++/v1${CPLUS_INCLUDE_PATH:+:$CPLUS_INCLUDE_PATH}"
