#!/bin/bash
# Kills any existing server on port 3000, then starts a fresh one
lsof -ti :3000 | xargs kill -9 2>/dev/null
cd "$(dirname "$0")"
echo "Server running at http://localhost:3000"
python3 -m http.server 3000
