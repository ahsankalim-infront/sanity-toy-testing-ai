# Kidlo Toys — cPanel Deployment Guide

## Overview

This guide covers deploying the Kidlo Toys application (Next.js frontend + Express API backend) on a **cPanel shared hosting** environment.

**Architecture:**
- **Frontend:** Next.js (static export or Node.js app via Passenger)
- **Backend:** Express.js API on port 4000
- **Database:** MySQL (or JSON file fallback if MySQL is unavailable)
- **Uploads:** Product images and payment proofs stored on the filesystem

---

## Prerequisites

| Requirement | Details |
|-------------|---------|
| **cPanel hosting** | With **Node.js Selector** or **Passenger** support |
| **Node.js** | v18+ (v20 recommended) |
| **MySQL** | 5.7+ or 8.0+ |
| **Apache** | With `mod_proxy` and `mod_proxy_http` enabled |
| **SSH access** | Recommended for easier file transfer |

---

## Step 1: Build the Application

Run the build script on your local machine (or directly on the server if you have SSH):

```bash
# From the project root
bash scripts/build.sh
```

This creates a `dist/` folder containing everything needed for deployment.

**Alternatively, build manually:**

```bash
# 1. Build frontend
cd frontend
npm install
npm run build

# 2. Install backend dependencies
cd ../backend
npm install --production
```

---

## Step 2: Upload Files to cPanel

### Option A: Using cPanel File Manager

1. Zip the `dist/` folder (or the project folder if building manually)
2. Log into **cPanel** → **File Manager**
3. Navigate to `public_html` (or a subdomain folder like `store.mydomain.com`)
4. Upload the zip file and extract it

### Option B: Using FTP/SFTP

```bash
# Using scp (if SSH is enabled)
scp -r dist/* user@yourdomain.com:public_html/

# Using rsync
rsync -avz dist/ user@yourdomain.com:public_html/
```

### Option C: Using Git

```bash
# On the server via SSH
cd ~/public_html
git clone https://github.com/your-repo/kidlo.git .
npm install --prefix frontend
npm run build --prefix frontend
npm install --prefix backend --production
```

---

## Step 3: Set Up MySQL Database

### 3.1 Create the Database

1. Log into **cPanel** → **MySQL Databases**
2. Create a new database (e.g., `kidlo_store`)
3. Create a database user with a strong password
4. Add the user to the database with **ALL PRIVILEGES**

### 3.2 Import the Schema & Seed Data

**Option A: Using phpMyAdmin**

1. Log into **cPanel** → **phpMyAdmin**
2. Select your database from the left sidebar
3. Click **Import** tab
4. Click **Choose File** and select `backend/schema.sql`
5. Click **Go**

**Option B: Using MySQL CLI (SSH)**

```bash
mysql -u your_user -p your_database < backend/schema.sql
```

---

## Step 4: Configure the Backend

### 4.1 Create the `.env` File

Navigate to `backend/` and create a `.env` file (copy from `.env.example`):

```bash
cd backend
cp .env.example .env
```

Edit `.env` with your database credentials:

```env
PORT=4000

# MySQL Database
MYSQL_HOST=localhost
MYSQL_PORT=3306
MYSQL_USER=kidlo_db_user
MYSQL_PASSWORD=your_strong_password
MYSQL_DATABASE=kidlo_store

# Security
JWT_SECRET=generate-a-random-secret-here

# Set to 1 to force JSON store (no MySQL)
MYSQL_DISABLED=0

# Optional: Google Marketing
GA4_MEASUREMENT_ID=
GTM_CONTAINER_ID=
```

> **Important:** Generate a strong `JWT_SECRET` using:
> ```bash
> node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
> ```

### 4.2 Set Up Upload Directories

Ensure the upload directories exist and are writable:

```bash
mkdir -p backend/uploads/products
mkdir -p backend/uploads/payments
chmod 755 backend/uploads/products
chmod 755 backend/uploads/payments
```

---

## Step 5: Start the Backend (Node.js API)

### Option A: Using cPanel Node.js Selector (Recommended)

1. Log into **cPanel** → **Setup Node.js App**
2. Click **Create Application**
3. Fill in the form:

   | Field | Value |
   |-------|-------|
   | **Node.js version** | v20.x.x or v18.x.x |
   | **Application mode** | `Production` |
   | **Application root** | `backend` (or full path like `/home/user/public_html/backend`) |
   | **Application URL** | `yourdomain.com` |
   | **Application startup file** | `src/server.js` |
   | **Passenger log file** | `../logs/node-app.log` |

4. Click **Create**
5. The app will start automatically. Check the status — it should show **"Running"**

### Option B: Using Passenger (Apache Module)

If your cPanel has **Passenger** for Node.js:

1. Ensure `backend/.htaccess` exists with:

   ```apache
   PassengerEnabled On
   PassengerAppRoot /home/user/public_html/backend
   PassengerStartupFile src/server.js
   ```

2. The app starts automatically when Apache receives a request

### Option C: Using PM2 (if SSH is available)

```bash
# Install PM2 globally
npm install -g pm2

# Start the backend
cd ~/public_html/backend
pm2 start src/server.js --name kidlo-api

# Save PM2 process list
pm2 save

# Set PM2 to start on reboot
pm2 startup
```

---

## Step 6: Configure the Frontend

### Option A: Next.js Standalone with Passenger

1. In cPanel **File Manager**, navigate to your document root
2. Create or edit `frontend/.htaccess`:

   ```apache
   PassengerEnabled On
   PassengerAppRoot /home/user/public_html/frontend
   PassengerStartupFile node_modules/next/dist/bin/next
   PassengerStartupArgs start -p 3000
   ```

3. The frontend will run on port 3000

### Option B: Static Export (Simpler)

If your frontend doesn't need SSR (Server-Side Rendering), modify `frontend/next.config.js`:

```js
const nextConfig = {
  output: 'export',  // Add this line
  distDir: process.env.NEXT_DIST_DIR || '.next',
  // ... rest of config
};
```

Then rebuild and serve the `out/` folder as static files.

### Option C: Proxy to Backend

If you're running the frontend as a separate Node.js app, set up Apache to proxy API calls:

Create `frontend/.htaccess`:

```apache
<IfModule mod_proxy.c>
    # Proxy API requests to the backend
    ProxyPass /api/ http://127.0.0.1:4000/api/
    ProxyPassReverse /api/ http://127.0.0.1:4000/api/
</IfModule>
```

---

## Step 7: Set Up the Frontend API URL

The frontend needs to know where the backend API is. This is handled automatically:

- **In development:** Next.js rewrites `/api/*` to `http://127.0.0.1:4000/api/*` (see [`frontend/next.config.js`](frontend/next.config.js:9))
- **In production on cPanel:** You need to set the `API_URL` environment variable or configure the proxy

### For cPanel Node.js Selector:

1. In the **Node.js App** settings for the frontend, add environment variable:
   - **Variable name:** `API_URL`
   - **Value:** `http://127.0.0.1:4000`

### For Passenger:

Add to `frontend/.htaccess`:

```apache
PassengerSetEnv API_URL http://127.0.0.1:4000
```

---

## Step 8: Verify the Deployment

### 8.1 Check the Backend

```bash
curl http://yourdomain.com/api/health
```

Expected response:
```json
{
  "ok": true,
  "mysql": true,
  "source": "mysql",
  "jsonPath": "...",
  "lastError": ""
}
```

If `mysql` is `false`, the API is serving from the JSON file — check your database credentials.

### 8.2 Check the Frontend

Visit `https://yourdomain.com` in a browser. You should see the Kidlo Toys store.

### 8.3 Check the Admin Panel

Visit `https://yourdomain.com/admin/login` and log in with:
- **Email:** `admin@kidlo.pk`
- **Password:** `kidlo123`

---

## Troubleshooting

### Problem: Backend won't start

**Check the Node.js app log** in cPanel → **Setup Node.js App** → click **View Log**

Common issues:
- **Port already in use:** Change `PORT=4000` to another port (e.g., `4001`)
- **MySQL connection refused:** Verify `MYSQL_HOST`, `MYSQL_USER`, `MYSQL_PASSWORD`
- **Missing dependencies:** Run `npm install --prefix backend --production`

### Problem: API returns 404

- Ensure the backend is running: `curl http://127.0.0.1:4000/api/health`
- Check the `.htaccess` proxy configuration
- Verify Apache has `mod_proxy` enabled (ask your hosting provider)

### Problem: Images not loading

- Check that `backend/uploads/products/` and `backend/uploads/payments/` exist
- Ensure the directories are writable by the Node.js process
- Verify the `UPLOAD_DIR` environment variable if you changed it

### Problem: MySQL sync not working

The [`DualStore`](backend/src/store.js:66) automatically syncs JSON data to MySQL on startup. If MySQL is down:
1. The API falls back to serving from `backend/data/store.json`
2. Once MySQL is back, restart the Node.js app to trigger re-sync
3. Or set `MYSQL_DISABLED=1` to force JSON-only mode

---

## File Structure on cPanel

After deployment, your cPanel file structure should look like:

```
public_html/
├── backend/
│   ├── .env                 # Database credentials (created by you)
│   ├── .env.example
│   ├── package.json
│   ├── schema.sql
│   ├── src/
│   │   ├── server.js        # Entry point
│   │   ├── store.js         # DualStore (JSON + MySQL)
│   │   ├── seed.js          # Seed data
│   │   ├── schema.js        # Table definitions
│   │   ├── places.js        # Countries & cities
│   │   ├── demo.js          # Demo order generator
│   │   └── marketing.js     # Marketing scripts
│   ├── data/
│   │   └── store.json       # JSON fallback data
│   ├── uploads/
│   │   ├── products/        # Product images
│   │   └── payments/        # Payment proofs
│   └── node_modules/
├── frontend/
│   ├── .next/               # Next.js build output
│   ├── package.json
│   ├── node_modules/
│   └── .htaccess            # Apache config (if needed)
├── start-backend.sh
├── package.json
└── .htaccess                # Main Apache config
```

---

## Quick Reference: cPanel Node.js Setup

```
1. cPanel → Setup Node.js App
2. Create Application
3. Path: /home/user/public_html/backend
4. Startup: src/server.js
5. Environment variables:
   - PORT=4000
   - MYSQL_HOST=localhost
   - MYSQL_USER=kidlo_db_user
   - MYSQL_PASSWORD=your_password
   - MYSQL_DATABASE=kidlo_store
   - JWT_SECRET=your-secret
6. Start the app
7. Verify: curl http://yourdomain.com:4000/api/health
```

---

## Security Checklist

- [ ] Change the default admin password (`admin@kidlo.pk` / `kidlo123`)
- [ ] Generate a strong `JWT_SECRET`
- [ ] Use a strong MySQL password
- [ ] Enable HTTPS (SSL/TLS) in cPanel
- [ ] Restrict file permissions: `644` for files, `755` for directories
- [ ] Set `MYSQL_DISABLED=0` only when MySQL is properly configured
- [ ] Regularly backup `backend/data/store.json` and the MySQL database