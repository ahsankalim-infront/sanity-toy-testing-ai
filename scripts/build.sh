#!/bin/bash
# ============================================================
# Kidlo Toys — Production Build Script
# Builds the Next.js frontend and prepares the backend for
# deployment on cPanel / shared hosting.
# ============================================================
set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BUILD_DIR="$ROOT_DIR/dist"
FRONTEND_BUILD="$ROOT_DIR/frontend/.next"
BACKEND_SRC="$ROOT_DIR/backend"

echo "=== Kidlo Production Build ==="
echo "Root: $ROOT_DIR"
echo "Output: $BUILD_DIR"
echo ""

# 1. Clean previous build
rm -rf "$BUILD_DIR"

# 2. Install frontend dependencies
echo ">>> Installing frontend dependencies..."
cd "$ROOT_DIR/frontend"
npm install --production

# 3. Build Next.js frontend
echo ">>> Building Next.js frontend..."
npm run build

# 4. Install backend dependencies
echo ">>> Installing backend dependencies..."
cd "$BACKEND_SRC"
npm install --production

# 5. Assemble deployment package
echo ">>> Assembling deployment package..."
mkdir -p "$BUILD_DIR"
mkdir -p "$BUILD_DIR/backend"
mkdir -p "$BUILD_DIR/backend/data"
mkdir -p "$BUILD_DIR/backend/uploads/products"
mkdir -p "$BUILD_DIR/backend/uploads/payments"

# Copy backend
cp -r "$BACKEND_SRC/src" "$BUILD_DIR/backend/src"
cp -r "$BACKEND_SRC/node_modules" "$BUILD_DIR/backend/node_modules"
cp "$BACKEND_SRC/package.json" "$BUILD_DIR/backend/package.json"
cp "$BACKEND_SRC/schema.sql" "$BUILD_DIR/backend/schema.sql"
cp "$BACKEND_SRC/.env.example" "$BUILD_DIR/backend/.env.example"

# Copy frontend standalone output
cp -r "$FRONTEND_BUILD" "$BUILD_DIR/frontend"
cp "$ROOT_DIR/frontend/package.json" "$BUILD_DIR/frontend/package.json"
cp -r "$ROOT_DIR/frontend/node_modules" "$BUILD_DIR/frontend/node_modules"

# Copy root-level files
cp "$ROOT_DIR/package.json" "$BUILD_DIR/package.json"
cp "$ROOT_DIR/vercel.json" "$BUILD_DIR/vercel.json"

# Create startup script for cPanel
cat > "$BUILD_DIR/start-backend.sh" << 'SCRIPT'
#!/bin/bash
# Start the Kidlo API backend
# Usage: bash start-backend.sh
PORT=${PORT:-4000}
cd "$(dirname "$0")/backend"
node src/server.js
SCRIPT
chmod +x "$BUILD_DIR/start-backend.sh"

# Create .htaccess for cPanel API proxy
cat > "$BUILD_DIR/backend/.htaccess" << 'HTACCESS'
# Proxy API requests to the Node.js backend running on port 4000
# Requires mod_proxy and mod_proxy_http enabled in Apache
<IfModule mod_proxy.c>
    ProxyPass /api/ http://127.0.0.1:4000/api/
    ProxyPassReverse /api/ http://127.0.0.1:4000/api/
</IfModule>
HTACCESS

echo ""
echo "=== Build Complete ==="
echo "Deployment package: $BUILD_DIR"
echo ""
echo "Package size:"
du -sh "$BUILD_DIR"
echo ""
echo "Next steps:"
echo "  1. Upload the contents of dist/ to your cPanel hosting"
echo "  2. Import backend/schema.sql into your MySQL database"
echo "  3. Configure backend/.env with your database credentials"
echo "  4. Start the backend: bash start-backend.sh (via Node.js app in cPanel)"
echo "  5. Point your domain to the frontend .next/standalone or use Passenger"