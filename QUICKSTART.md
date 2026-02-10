# Quick Start - 5 Minutes

Get the backend running in 5 quick steps:

## 1️⃣ Open PowerShell

Open PowerShell and navigate to the project:
```bash
cd path\to\project
```

## 2️⃣ Install Backend

```bash
cd backend
npm install
```

*This takes 1-2 minutes*

## 3️⃣ Start Server

```bash
npm start
```

You should see:
```
Gram Panchayat Backend Server Started
Server: http://localhost:3000
```

## 4️⃣ Open Browser

Open `index.html` in your browser

## 5️⃣ Test It

**Admin Login:**
- Username: `admin`
- Password: `admin123`

**Citizen Registration:**
- Create new account with any details
- 10-digit phone number required

✅ **Done!** Your full-stack app is now running.

---

## Common Issues

**"Port already in use?"**
```bash
netstat -ano | findstr :3000
taskkill /PID <PID> /F
npm start
```

**"Module not found?"**
```bash
npm install
```

**"Can't connect to database?"**
- Delete `backend/panchayat.db`
- Restart with `npm start`

---

## Next Steps

- See [SETUP_GUIDE.md](./SETUP_GUIDE.md) for detailed configuration
- Read [backend/README.md](./backend/README.md) for API documentation
- Check [TECHNICAL_DOCS.md](./TECHNICAL_DOCS.md) for system architecture
