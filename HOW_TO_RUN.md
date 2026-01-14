# 🚀 How to Run the LAN Security System

This guide will help you set up and run the complete LAN Security System with both backend and frontend.

## 📋 Prerequisites

### Required Software:
1. **Python 3.8+** - [Download Python](https://www.python.org/downloads/)
2. **Node.js 16+** - [Download Node.js](https://nodejs.org/)
3. **Npcap** (Windows) - [Download Npcap](https://npcap.com/#download)
   - Required for packet capture on Windows
   - Install with "WinPcap API-compatible Mode" enabled

### System Requirements:
- **OS**: Windows 10/11, Linux, or macOS
- **RAM**: Minimum 4GB
- **Network**: Active internet connection for initial setup
- **Permissions**: Administrator/root access for network monitoring

---

## 🔧 Installation

### Step 1: Clone or Download the Project

```bash
cd C:\Users\santh\projects\securenet
```

### Step 2: Set Up Python Backend

#### 2.1 Create Virtual Environment (Recommended)

```bash
# Create virtual environment
python -m venv venv

# Activate virtual environment
# On Windows:
venv\Scripts\activate

# On Linux/Mac:
source venv/bin/activate
```

#### 2.2 Install Python Dependencies

```bash
pip install -r requirements.txt
```

**Note**: This will install all required packages including:
- FastAPI, Uvicorn (Web API)
- Scapy, psutil (Network monitoring)
- PyJWT, passlib (Authentication)
- And more...

### Step 3: Set Up React Frontend

#### 3.1 Navigate to Frontend Directory

```bash
cd frontend
```

#### 3.2 Install Node Dependencies

```bash
npm install
```

This will install all frontend dependencies including:
- React, React Router
- Vite (Build tool)
- Tailwind CSS (Styling)
- Recharts (Charts)
- And more...

#### 3.3 Configure Environment Variables

The frontend already has a `.env` file configured:

```env
VITE_API_BASE_URL=http://localhost:8000
```

---

## ▶️ Running the Project

### Option 1: Run Both Services Separately (Recommended for Development)

#### Terminal 1 - Start Backend API

```bash
# From project root directory
python web_api.py
```

**Expected Output:**
```
INFO:     Started server process
INFO:     Waiting for application startup.
INFO:     Application startup complete.
INFO:     Uvicorn running on http://0.0.0.0:8000
```

#### Terminal 2 - Start Frontend

```bash
# From project root directory
cd frontend
npm run dev
```

**Expected Output:**
```
VITE v5.x.x  ready in xxx ms

➜  Local:   http://localhost:5173/
➜  Network: use --host to expose
```

### Option 2: Run with Production Scripts

#### Windows:

```bash
# Double-click or run:
start_production.bat
```

#### Linux/Mac:

```bash
chmod +x start_production.sh
./start_production.sh
```

---

## 🌐 Accessing the Application

### Frontend (Web Interface)
- **URL**: http://localhost:5173
- **Login Credentials**:
  - **Admin**: `admin` / `admin123`
  - **Operator**: `operator` / `operator123`

### Backend API
- **URL**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs
- **Health Check**: http://localhost:8000/health

---

## 🎯 Using the System

### 1. Login
1. Open http://localhost:5173 in your browser
2. Enter credentials (admin/admin123)
3. Click "Sign In"

### 2. Dashboard
- View real-time security metrics
- Monitor system status
- See recent security alerts

### 3. System Status Page
- **View Network Interfaces**: See all internet-connected interfaces
- **Start Monitoring**: Click "Monitor" button on any interface (Admin only)
- **Stop Monitoring**: Click "Stop" button to stop monitoring
- **Health Monitoring**: View interface health and issues
- **Traffic Statistics**: See bytes sent/received for each interface

### 4. Security Alerts
- View all detected security threats
- Filter by attack type, status, date
- Export alerts to CSV

### 5. Mitigations
- View all mitigation actions taken
- See success/failure status
- Review actions taken for each threat

### 6. Logs
- View detailed security event logs
- Filter by severity, date, component
- Search through logs

### 7. Settings
- Configure detection thresholds
- Adjust performance parameters
- Modify logging settings

---

## 🛠️ Troubleshooting

### Backend Issues

#### Issue: "ModuleNotFoundError: No module named 'scapy'"
**Solution:**
```bash
pip install -r requirements.txt
```

#### Issue: "Permission denied" when starting monitoring
**Solution:**
- Run the backend with administrator privileges
- On Windows: Right-click Command Prompt → "Run as administrator"
- On Linux/Mac: Use `sudo python web_api.py`

#### Issue: "Npcap not found" (Windows)
**Solution:**
- Install Npcap from https://npcap.com/#download
- Enable "WinPcap API-compatible Mode" during installation
- Restart your computer

#### Issue: Port 8000 already in use
**Solution:**
```bash
# Find and kill the process using port 8000
# Windows:
netstat -ano | findstr :8000
taskkill /PID <PID> /F

# Linux/Mac:
lsof -ti:8000 | xargs kill -9
```

### Frontend Issues

#### Issue: "npm: command not found"
**Solution:**
- Install Node.js from https://nodejs.org/
- Restart your terminal

#### Issue: Port 5173 already in use
**Solution:**
```bash
# The frontend will automatically use the next available port
# Or manually kill the process:
# Windows:
netstat -ano | findstr :5173
taskkill /PID <PID> /F

# Linux/Mac:
lsof -ti:5173 | xargs kill -9
```

#### Issue: "Failed to fetch" errors in browser
**Solution:**
- Ensure backend is running on http://localhost:8000
- Check browser console for CORS errors
- Verify `.env` file has correct API URL

### Network Monitoring Issues

#### Issue: No interfaces detected
**Solution:**
- Ensure you have an active internet connection
- Check that interfaces are up and have valid IP addresses
- Verify Npcap/libpcap is installed correctly

#### Issue: "Failed to start monitoring"
**Solution:**
- Run with administrator/root privileges
- Check that the interface is not already being monitored
- Verify the interface has a valid IP address

---

## 🧪 Testing the System

### Run Backend Tests

```bash
# From project root
python test_complete_system.py
```

### Run Frontend Tests

```bash
# From frontend directory
cd frontend
npm test
```

### Test Specific Features

```bash
# Test interface detection
python test_internet_interfaces.py

# Test monitoring functionality
python test_monitoring_fix.py

# Test offline capability
python test_offline.py
```

---

## 🔒 Security Notes

### For Production Deployment:

1. **Change Default Credentials**
   - Update admin password in `web_api.py`
   - Use strong passwords

2. **Update Secret Key**
   - Change `SECRET_KEY` in `web_api.py`
   - Use a cryptographically secure random string

3. **Enable HTTPS**
   - Use a reverse proxy (nginx, Apache)
   - Configure SSL certificates

4. **Database**
   - Replace fake user database with real database
   - Use PostgreSQL, MySQL, or MongoDB

5. **Environment Variables**
   - Move sensitive data to environment variables
   - Use `.env` files (not committed to git)

---

## 📊 System Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    User Browser                         │
│                 http://localhost:5173                   │
└────────────────────┬────────────────────────────────────┘
                     │
                     │ HTTP/REST API
                     │
┌────────────────────▼────────────────────────────────────┐
│              FastAPI Backend                            │
│            http://localhost:8000                        │
│  ┌──────────────────────────────────────────────────┐  │
│  │  Authentication (JWT)                            │  │
│  │  Network Interface Detection                     │  │
│  │  Security Monitoring                             │  │
│  │  Threat Detection & Mitigation                   │  │
│  └──────────────────────────────────────────────────┘  │
└────────────────────┬────────────────────────────────────┘
                     │
                     │ Scapy/psutil
                     │
┌────────────────────▼────────────────────────────────────┐
│              Network Interfaces                         │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │   Wi-Fi      │  │  Ethernet    │  │   Others     │  │
│  └──────────────┘  └──────────────┘  └──────────────┘  │
└─────────────────────────────────────────────────────────┘
```

---

## 📝 Quick Start Checklist

- [ ] Python 3.8+ installed
- [ ] Node.js 16+ installed
- [ ] Npcap installed (Windows)
- [ ] Dependencies installed (`pip install -r requirements.txt`)
- [ ] Frontend dependencies installed (`npm install`)
- [ ] Backend running (`python web_api.py`)
- [ ] Frontend running (`npm run dev`)
- [ ] Accessed http://localhost:5173
- [ ] Logged in with admin/admin123
- [ ] Started monitoring on an interface

---

## 🆘 Getting Help

If you encounter issues:

1. Check the troubleshooting section above
2. Review backend logs in the terminal
3. Check browser console for frontend errors
4. Verify all dependencies are installed
5. Ensure you have administrator/root privileges

---

## 🎉 Success!

If everything is working, you should see:
- ✅ Backend API running on port 8000
- ✅ Frontend UI running on port 5173
- ✅ Login page accessible
- ✅ Dashboard showing system metrics
- ✅ Network interfaces detected
- ✅ Monitoring can be started/stopped

**Congratulations! Your LAN Security System is now running!** 🛡️