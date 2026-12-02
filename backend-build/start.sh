#!/bin/bash
# Kidlo API — Start script for cPanel / shared hosting
# Usage: bash start.sh
PORT=${PORT:-4000}
cd "$(dirname "$0")"
node src/server.js
