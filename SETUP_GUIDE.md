# Complete Setup Guide - Gram Panchayat Backend

This guide will help you set up and run the complete Gram Panchayat Digital Service Portal with the backend server.

## Project Structure

```
.
├── backend/
│   ├── server.js           # Main Express server
│   ├── package.json        # Dependencies
│   ├── panchayat.db       # SQLite database (auto-created)
│   └── README.md          # Backend API documentation
├── js/
│   ├── config.js          # API configuration (NEW)
│   ├── citizen-login.js
│   ├── citizen-register.js
│   ├── citizen-dashboard.js
│   ├── admin-login.js
│   └── admin-dashboard.js
├── css/
│   └── style.css
├── *.html                 # All HTML pages
└── README.md
```

## Prerequisites

- **Node.js** (v14 or higher) - https://nodejs.org/
- **npm** (comes with Node.js)
- A modern web browser

## Installation Steps

### 1. Install Node.js

Download and install Node.js from https://nodejs.org/

To verify installation:
```bash
node --version
npm --version
```

### 2. Install Backend Dependencies

Open PowerShell in the project directory:

```bash
cd backend
npm install
```

This will install:
- Express.js (web framework)
- SQLite3 (database)
- CORS (cross-origin support)
- Body-parser (JSON parsing)
- UUID (unique ID generation)

### 3. Start the Backend Server

```bash
npm start
```

You should see:
```
╔════════════════════════════════════════════════════════╗
║  Gram Panchayat Backend Server Started                 ║
║  Server: http://localhost:3000                         ║
║  Database: {path}/panchayat.db                         ║
╚════════════════════════════════════════════════════════╝
```

✅ **The backend is now running on http://localhost:3000**

### 4. Open the Frontend

Open your browser and navigate to:
```
file:///{path}/index.html
```

Or use the VS Code live server extension for better experience.

## Testing the Application

### Admin Login
1. Go to Admin Login page
2. Username: **admin**
3. Password: **admin123**

### Citizen Registration
1. Click "Register" on the landing page
2. Fill in details:
   - Name: Any name
   - Mobile: 10-digit number
   - House Number: Any value
   - Password: Minimum 6 characters
   - QR code is auto-generated

### Demo Data

The database comes with:
- 1 default admin user (admin/admin123)
- Empty citizens and documents tables
- You can add test data through the admin dashboard

## Configuration

### Change Backend Port

Edit `backend/server.js`:
```javascript
const PORT = 3000;  // Change this to any available port
```

### Change Default Admin Password

Edit `backend/server.js`:
```javascript
db.run(`
  INSERT INTO admin_users (id, username, password, role, name, status)
  VALUES (?, ?, ?, ?, ?, ?)
`, [adminId, 'admin', 'CHANGE_ME', 'admin', 'System Admin', 'active']);
```

## Development Mode

For automatic server restart on file changes:

```bash
cd backend
npm run dev
```

This uses Node's `--watch` flag for convenient development.

## Database

### Location
- **File**: `backend/panchayat.db`
- **Type**: SQLite3
- **Auto-created**: Yes, on first run

### Tables
1. **citizens** - Citizen user accounts with QR codes
2. **admin_users** - Admin/officer accounts
3. **documents** - Bills, certificates, documents
4. **activity_logs** - Admin action tracking

### Reset Database

To start fresh, delete:
```bash
rm backend/panchayat.db
```

Then restart the server - it will recreate the database with default admin.

## API Endpoints Reference

### Citizens
```
GET    /tables/citizens                 # List all citizens
POST   /tables/citizens                 # Create citizen
GET    /tables/citizens/:id             # Get specific citizen
PUT    /tables/citizens/:id             # Update citizen
DELETE /tables/citizens/:id             # Delete citizen
```

### Admin Users
```
GET    /tables/admin_users              # List admins
GET    /tables/admin_users/:id          # Get specific admin
```

### Documents/Bills
```
GET    /tables/documents                # List documents
POST   /tables/documents                # Create document
GET    /tables/documents/:id            # Get specific document
PUT    /tables/documents/:id            # Update document
DELETE /tables/documents/:id            # Delete document
```

### Activity Logs
```
GET    /tables/activity_logs            # List activity logs
POST   /tables/activity_logs            # Create log entry
```

## Troubleshooting

### Port Already in Use

```bash
# Find process using port 3000
netstat -ano | findstr :3000

# Kill the process
taskkill /PID <PID> /F
```

### Module Not Found

```bash
# Reinstall dependencies
cd backend
rm -r node_modules package-lock.json
npm install
```

### Database Locked Error

- Close all connections to the database
- Delete `backend/panchayat.db`
- Restart the server

### CORS Errors

- Ensure backend is running on http://localhost:3000
- Check that frontend fetch URLs point to correct origin
- CORS is enabled in server.js

### Frontend not connecting to backend

1. Verify backend is running (`npm start`)
2. Check that you have `/api/config.js` included in HTML
3. Verify API_CONFIG.BASE_URL is set correctly
4. Open browser dev console (F12) to see network requests

## Production Deployment

### Security Checklist

⚠️ **Before deploying to production:**

- [ ] Change default admin password
- [ ] Hash passwords using bcrypt
- [ ] Add input validation/sanitization
- [ ] Use environment variables for secrets
- [ ] Enable HTTPS
- [ ] Add rate limiting
- [ ] Add authentication middleware
- [ ] Add database backups
- [ ] Use production database (MySQL/PostgreSQL)

### Environment Variables

Create `.env` file in backend directory:
```
PORT=3000
DB_PATH=/path/to/db
ADMIN_USERNAME=admin
ADMIN_PASSWORD=your_secure_password
```

Update `server.js` to use dotenv:
```bash
npm install dotenv
```

## Monit­oring & Logs

Backend logs are printed to console. For production, implement:
- File logging
- Error tracking (Sentry, LogRocket)
- Performance monitoring
- Database backups

## API Example Usage

### Create a Citizen
```javascript
fetch('http://localhost:3000/tables/citizens', {
  method: 'POST',
  headers: {'Content-Type': 'application/json'},
  body: JSON.stringify({
    name: 'John Doe',
    mobile: '9876543210',
    email: 'john@example.com',
    houseNumber: '42A',
    address: 'Main Street',
    password: 'password123'
  })
})
```

### Get Citizens with Search
```javascript
const response = await fetch(
  'http://localhost:3000/tables/citizens?search=John&limit=10'
);
const data = await response.json();
console.log(data.data); // Array of citizens
```

## Support

For issues or questions:
1. Check the browser console (F12)
2. Check server console output
3. Review [API Documentation](./backend/README.md)
4. Check database schema in server.js

## License

This project is provided as-is for educational purposes.
