# ⚡ Quick Start Guide

## 🚀 Run the Project in 3 Steps

### Step 1: Install Dependencies (First Time Only)

```bash
# Install Python dependencies
pip install -r requirements.txt

# Install Frontend dependencies
cd frontend
npm install
cd ..
```

### Step 2: Start Backend

Open **Terminal 1** and run:

```bash
python web_api.py
```

Wait for: `INFO: Uvicorn running on http://0.0.0.0:8000`

### Step 3: Start Frontend

Open **Terminal 2** and run:

```bash
cd frontend
npm run dev
```

Wait for: `Local: http://localhost:5173/`

---

## 🌐 Access the Application

1. **Open Browser**: http://localhost:5173
2. **Login**:
   - Username: `admin`
   - Password: `admin123`
3. **Start Monitoring**:
   - Go to "System Status" page
   - Click "Monitor" on any interface

---

## 🎯 What You Can Do

### Dashboard
- View real-time security metrics
- Monitor system health
- See recent alerts

### System Status
- **View Interfaces**: See all internet-connected network interfaces
- **Start Monitoring**: Click "Monitor" button (requires admin)
- **Stop Monitoring**: Click "Stop" button
- **Health Check**: View interface health and issues

### Security Alerts
- View detected threats
- Filter and search alerts
- Export to CSV

### Mitigations
- See automated responses
- Review mitigation actions
- Check success rates

### Logs
- View detailed event logs
- Filter by severity
- Search through logs

---

## ⚠️ Important Notes

### Windows Users:
- **Install Npcap**: Required for packet capture
  - Download: https://npcap.com/#download
  - Enable "WinPcap API-compatible Mode"
- **Run as Administrator**: Required for network monitoring
  - Right-click Command Prompt → "Run as administrator"

### Linux/Mac Users:
- **Run with sudo**: Required for packet capture
  ```bash
  sudo python web_api.py
  ```
- **Install libpcap**: May be required
  ```bash
  # Ubuntu/Debian
  sudo apt-get install libpcap-dev
  
  # macOS
  brew install libpcap
  ```

---

## 🛑 Stop the Project

1. **Stop Frontend**: Press `Ctrl+C` in Terminal 2
2. **Stop Backend**: Press `Ctrl+C` in Terminal 1

---

## 🔧 Troubleshooting

### "Port already in use"
```bash
# Kill process on port 8000 (Backend)
# Windows:
netstat -ano | findstr :8000
taskkill /PID <PID> /F

# Linux/Mac:
lsof -ti:8000 | xargs kill -9
```

### "Module not found"
```bash
# Reinstall dependencies
pip install -r requirements.txt
```

### "No interfaces detected"
- Ensure you have an active internet connection
- Check that you're running with administrator/root privileges
- Verify Npcap/libpcap is installed

---

## 📚 Full Documentation

For detailed instructions, see:
- **HOW_TO_RUN.md** - Complete setup and usage guide
- **DEPLOYMENT_GUIDE.md** - Production deployment instructions
- **README.md** - Project overview and features

---

## ✅ Quick Checklist

Before running:
- [ ] Python 3.8+ installed
- [ ] Node.js 16+ installed
- [ ] Npcap installed (Windows) or libpcap (Linux/Mac)
- [ ] Dependencies installed
- [ ] Running with admin/root privileges

---

## 🎉 That's It!

Your LAN Security System should now be running at:
- **Frontend**: http://localhost:5173
- **Backend**: http://localhost:8000
- **API Docs**: http://localhost:8000/docs

**Happy Monitoring!** 🛡️