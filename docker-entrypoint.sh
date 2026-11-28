#!/bin/sh
set -e

echo "🚀 Starting BillKu API..."

echo "📦 Syncing database schema to PostgreSQL..."
./node_modules/.bin/prisma db push --skip-generate

# Seed currencies
echo "🌱 Seeding initial data..."
node prisma/seed-currencies.js

# Start the application
echo "✅ Starting application..."
exec node dist/src/main.js
