#!/usr/bin/env bash
set -euo pipefail

echo "🔧 postCreateCommand started..."

# backend deps
cd api || exit 1
dotnet restore ./TimeCapsule/TimeCapsule.csproj

# frontend deps
cd ../web || exit 1
pnpm install --no-frozen-lockfile

echo "✅ postCreateCommand done"
