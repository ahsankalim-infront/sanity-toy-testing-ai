/**
 * Kidlo Backend Build Script
 *
 * Creates a deploy-ready backend-build/ folder with:
 *   - All source files (src/)
 *   - Production dependencies (node_modules/)
 *   - Schema file (schema.sql)
 *   - Environment template (.env.example)
 *   - Upload directories (uploads/products/, uploads/payments/)
 *   - Data directory (data/)
 *   - Startup script (start.sh)
 *
 * Usage: npm run build  (from backend/)
 *        node scripts/build-backend.js
 */

const fs = require("fs");
const path = require("path");

const ROOT = path.join(__dirname, "..");
const BUILD = path.join(ROOT, "..", "backend-build");

const COPY_DIRS = ["src"];
const COPY_FILES = ["package.json", "schema.sql", ".env.example"];
const MKDIR_DIRS = ["uploads/products", "uploads/payments", "data"];

// Clean previous build
if (fs.existsSync(BUILD)) {
  fs.rmSync(BUILD, { recursive: true, force: true });
  console.log(`Cleaned previous build: ${BUILD}`);
}

// Create directory structure
for (const dir of MKDIR_DIRS) {
  fs.mkdirSync(path.join(BUILD, dir), { recursive: true });
}
console.log("Created directory structure");

// Copy source directories
for (const dir of COPY_DIRS) {
  const src = path.join(ROOT, dir);
  const dest = path.join(BUILD, dir);
  fs.cpSync(src, dest, { recursive: true, filter: (src) => !src.includes("node_modules") });
  console.log(`Copied ${dir}/`);
}

// Copy individual files
for (const file of COPY_FILES) {
  const src = path.join(ROOT, file);
  const dest = path.join(BUILD, file);
  if (fs.existsSync(src)) {
    fs.copyFileSync(src, dest);
    console.log(`Copied ${file}`);
  }
}

// Copy production node_modules
const nodeSrc = path.join(ROOT, "node_modules");
const nodeDest = path.join(BUILD, "node_modules");
if (fs.existsSync(nodeSrc)) {
  fs.cpSync(nodeSrc, nodeDest, { recursive: true });
  console.log("Copied node_modules/");
} else {
  console.warn("WARNING: node_modules not found. Run 'npm install --production' first.");
}

// Create startup script
const startScript = `#!/bin/bash
# Kidlo API — Start script for cPanel / shared hosting
# Usage: bash start.sh
PORT=\${PORT:-4000}
cd "$(dirname "$0")"
node src/server.js
`;

fs.writeFileSync(path.join(BUILD, "start.sh"), startScript, "utf8");
fs.chmodSync(path.join(BUILD, "start.sh"), "755");
console.log("Created start.sh");

// Create .gitkeep files in upload dirs
for (const dir of MKDIR_DIRS) {
  const gitkeep = path.join(BUILD, dir, ".gitkeep");
  if (!fs.existsSync(gitkeep)) {
    fs.writeFileSync(gitkeep, "", "utf8");
  }
}

// Summary
console.log("\n=== Backend Build Complete ===");
console.log(`Output: ${BUILD}`);
console.log(`Size:   ${getSize(BUILD)}`);

function getSize(dir) {
  let total = 0;
  try {
    const walk = (d) => {
      for (const entry of fs.readdirSync(d, { withFileTypes: true })) {
        const p = path.join(d, entry.name);
        if (entry.isDirectory()) walk(p);
        else total += fs.statSync(p).size;
      }
    };
    walk(dir);
  } catch { /* ignore */ }
  return formatBytes(total);
}

function formatBytes(bytes) {
  if (bytes < 1024) return `${bytes} B`;
  if (bytes < 1024 * 1024) return `${(bytes / 1024).toFixed(1)} KB`;
  return `${(bytes / (1024 * 1024)).toFixed(1)} MB`;
}