# Technical Documentation
## Gram Panchayat Digital Service Portal

---

## System Architecture

### Overview
This is a full-stack web application built with:
- **Frontend**: HTML5, CSS3, JavaScript (ES6+)
- **Data Layer**: RESTful Table API
- **Authentication**: Session-based using sessionStorage
- **Libraries**: Font Awesome (icons), QRCode.js (QR generation)

---

## File Structure

```
Project Root/
│
├── index.html                    # Landing page with portal selection
├── citizen-register.html         # Citizen registration form
├── citizen-login.html            # Citizen login page
├── citizen-dashboard.html        # Citizen portal dashboard
├── admin-login.html              # Admin/Officer login page
├── admin-dashboard.html          # Admin management dashboard
│
├── css/
│   └── style.css                # Main stylesheet (11.8 KB)
│
├── js/
│   ├── citizen-register.js      # Registration logic (4.6 KB)
│   ├── citizen-login.js         # Citizen authentication (3.6 KB)
│   ├── citizen-dashboard.js     # Citizen dashboard logic (12.5 KB)
│   ├── admin-login.js           # Admin authentication (2.7 KB)
│   └── admin-dashboard.js       # Admin dashboard logic (25.1 KB)
│
├── README.md                     # Comprehensive documentation
├── PRESENTATION_GUIDE.md         # Demo and presentation guide
└── TECHNICAL_DOCS.md            # This file

Total Size: ~95 KB (excluding external libraries)
```

---

## Database Schema Details

### 1. Citizens Table
**Purpose**: Store citizen/user information

**System Fields** (auto-generated):
- `gs_project_id`: Project identifier
- `gs_table_name`: Table name
- `created_at`: Record creation timestamp (ms)
- `updated_at`: Last update timestamp (ms)

**Custom Fields**:
```javascript
{
  id: "unique-uuid",                    // Primary key
  name: "string",                       // Citizen full name
  mobile: "string",                     // 10-digit mobile number
  houseNo: "string",                    // House/property number
  password: "string",                   // Plain text (demo only)
  qrCode: "data:image/png;base64,...", // QR code data URL
  registrationDate: "ISO-8601",         // Registration datetime
  status: "active|inactive"             // Account status
}
```

**Indexes**: Searchable by name, mobile, houseNo

### 2. Documents Table
**Purpose**: Store bills, certificates, and documents

**Custom Fields**:
```javascript
{
  id: "unique-uuid",              // Primary key
  citizenId: "foreign-key",       // Reference to citizens.id
  title: "string",                // Document title
  type: "electricity|water|tax|certificate|other",
  amount: number,                 // Bill amount in rupees
  status: "paid|unpaid|pending",  // Payment status
  uploadDate: "ISO-8601",         // Upload datetime
  dueDate: "ISO-8601",           // Payment due date
  paidDate: "ISO-8601",          // Payment completion date
  description: "string"           // Additional details
}
```

**Relationships**:
- Many-to-One with Citizens (citizenId → citizens.id)

### 3. Admin Users Table
**Purpose**: Store admin/officer accounts

**Custom Fields**:
```javascript
{
  id: "unique-uuid",              // Primary key
  username: "string",             // Login username
  password: "string",             // Plain text (demo only)
  fullName: "string",             // Full name
  role: "admin|officer"           // User role
}
```

**Pre-seeded Data**:
- admin / admin123 (Administrator)
- officer / officer123 (Officer)

### 4. Activity Logs Table
**Purpose**: Track all admin actions for accountability

**Custom Fields**:
```javascript
{
  id: "unique-uuid",              // Primary key
  adminId: "foreign-key",         // Reference to admin_users.id
  action: "string",               // Action description
  targetId: "string",             // Target record ID
  timestamp: "ISO-8601",          // Action datetime
  details: "string"               // Additional information
}
```

---

## API Usage

### RESTful Table API Endpoints

All endpoints use relative URLs (e.g., `tables/citizens`)

#### GET /tables/{table}
**Purpose**: List records with pagination

**Query Parameters**:
- `page`: Page number (default: 1)
- `limit`: Records per page (default: 100)
- `search`: Search term
- `sort`: Sort field

**Response**:
```javascript
{
  data: [...],        // Array of records
  total: number,      // Total records count
  page: number,       // Current page
  limit: number,      // Records per page
  table: string,      // Table name
  schema: object      // Table schema
}
```

#### GET /tables/{table}/{id}
**Purpose**: Get single record

**Response**: Single record object

#### POST /tables/{table}
**Purpose**: Create new record

**Request Body**: JSON object with field values

**Response**: Created record with system fields

#### PUT /tables/{table}/{id}
**Purpose**: Full update (replace all fields)

**Request Body**: Complete JSON object

**Response**: Updated record

#### PATCH /tables/{table}/{id}
**Purpose**: Partial update (update specific fields)

**Request Body**: JSON object with only fields to update

**Response**: Updated record

#### DELETE /tables/{table}/{id}
**Purpose**: Delete record (soft delete)

**Response**: HTTP 204 (No Content)

---

## Authentication Flow

### Citizen Authentication

1. **Registration** (citizen-register.js)
```javascript
// Validate input
// Check if mobile already exists
// Generate QR code
// POST to /tables/citizens
// Redirect to login
```

2. **Login** (citizen-login.js)
```javascript
// Validate input
// GET /tables/citizens?search={mobile}
// Check password match
// Store session data in sessionStorage
// Redirect to dashboard
```

3. **Session Management**
```javascript
// Stored in sessionStorage:
sessionStorage.setItem('citizenId', id);
sessionStorage.setItem('citizenName', name);
sessionStorage.setItem('citizenMobile', mobile);
sessionStorage.setItem('userType', 'citizen');
```

4. **Authorization Check**
```javascript
function checkAuth() {
    const citizenId = sessionStorage.getItem('citizenId');
    const userType = sessionStorage.getItem('userType');
    if (!citizenId || userType !== 'citizen') {
        window.location.href = 'citizen-login.html';
        return false;
    }
    return true;
}
```

### Admin Authentication

Similar flow with different credentials and userType = 'admin'

---

## Key JavaScript Functions

### Citizen Dashboard (citizen-dashboard.js)

**Main Functions**:
```javascript
initDashboard()              // Initialize dashboard on load
loadCitizenData(citizenId)   // Load citizen info and QR code
loadDocuments(citizenId)     // Load citizen's documents
updateStatistics()           // Update stats cards
displayDocuments()           // Render documents table
displayPaymentHistory()      // Render payment history
filterDocuments(type)        // Filter by document type
viewDocument(docId)          // View document details
downloadReceipt(docId)       // Generate and download receipt
downloadQR()                 // Download QR code image
requestDocument()            // Submit document request
downloadPaymentHistory()     // Export payment history CSV
```

### Admin Dashboard (admin-dashboard.js)

**Main Functions**:
```javascript
initDashboard()              // Initialize dashboard
loadCitizens()               // Load all citizens
loadDocuments()              // Load all documents
loadActivityLogs()           // Load activity logs
updateStatistics()           // Update stats cards
displayCitizens()            // Render citizens table
searchCitizens()             // Search/filter citizens
viewCitizenQR(id)            // Show QR code popup
editCitizen(id)              // Edit citizen modal
deleteCitizen(id)            // Delete citizen
displayDocuments()           // Render documents table
filterDocuments()            // Filter documents
editDocument(id)             // Edit document modal
togglePaymentStatus(id)      // Toggle paid/unpaid
deleteDocument(id)           // Delete document
displayLogs()                // Render activity logs
logActivity()                // Create log entry
switchTab(tab)               // Switch between tabs
exportCitizensCSV()          // Export citizens to CSV
exportLogsCSV()              // Export logs to CSV
```

---

## CSS Architecture

### CSS Variables (Custom Properties)
```css
:root {
    --primary-color: #1e3a8a;      /* Government blue */
    --secondary-color: #15803d;     /* Government green */
    --accent-color: #f59e0b;        /* Accent yellow */
    --success-color: #059669;       /* Success green */
    --danger-color: #dc2626;        /* Danger red */
    --warning-color: #f59e0b;       /* Warning yellow */
    /* ... more variables */
}
```

### Component Classes
- `.btn`: Base button styles
- `.btn-primary`, `.btn-secondary`, `.btn-success`, `.btn-danger`: Button variants
- `.form-group`, `.form-control`: Form components
- `.stat-card`: Dashboard statistics cards
- `.status-badge`: Status indicators
- `.modal`: Modal dialogs
- `.section-card`: Content sections
- `.table-container`: Responsive tables

### Responsive Breakpoints
```css
@media (max-width: 768px) {
    /* Mobile styles */
}
```

---

## Security Considerations

### Current Implementation (Demo)
⚠️ **Note**: This is a demonstration system with simplified security

**Current Security Measures**:
- ✅ Session-based authentication (sessionStorage)
- ✅ Role-based access control (citizen/admin)
- ✅ Client-side validation
- ✅ Authorization checks on page load

**Security Limitations**:
- ⚠️ Passwords stored in plain text
- ⚠️ No server-side validation
- ⚠️ No HTTPS enforcement
- ⚠️ Session data in sessionStorage (not secure)
- ⚠️ No CSRF protection
- ⚠️ No rate limiting

### Production Recommendations

**For Production Deployment**:

1. **Password Security**
```javascript
// Use bcrypt for password hashing
const bcrypt = require('bcrypt');
const hashedPassword = await bcrypt.hash(password, 10);
```

2. **JWT Authentication**
```javascript
// Use JWT tokens instead of sessionStorage
const jwt = require('jsonwebtoken');
const token = jwt.sign({ userId, role }, SECRET_KEY, { expiresIn: '24h' });
```

3. **HTTPS**
- Deploy only on HTTPS
- Use secure cookies
- Enable HSTS headers

4. **Input Validation**
- Server-side validation for all inputs
- Sanitize user input
- Use parameterized queries

5. **Additional Security**
- Implement rate limiting
- Add CSRF tokens
- Enable CORS properly
- Add security headers
- Regular security audits

---

## Performance Optimization

### Current Optimizations
- ✅ Client-side filtering (no API calls)
- ✅ Efficient DOM manipulation
- ✅ CDN for external libraries
- ✅ Minimal API calls
- ✅ Data caching in memory

### Further Optimizations
- Implement lazy loading for large tables
- Add pagination for documents
- Compress images and assets
- Use service workers for offline support
- Implement virtual scrolling for large lists

---

## Browser Compatibility

### Supported Browsers
- ✅ Chrome 90+ (Recommended)
- ✅ Firefox 88+
- ✅ Safari 14+
- ✅ Edge 90+

### Required Features
- JavaScript ES6+ support
- sessionStorage API
- Fetch API
- Canvas API (for QR codes)
- CSS Grid and Flexbox

### Mobile Support
- ✅ iOS Safari 14+
- ✅ Chrome Mobile
- ✅ Firefox Mobile
- ✅ Samsung Internet

---

## Error Handling

### Client-Side Error Handling
```javascript
try {
    const response = await fetch(url);
    if (!response.ok) {
        throw new Error('API request failed');
    }
    const data = await response.json();
    // Process data
} catch (error) {
    console.error('Error:', error);
    alert('An error occurred. Please try again.');
}
```

### Common Error Scenarios
1. Network errors
2. Invalid credentials
3. Duplicate mobile numbers
4. Missing required fields
5. Record not found
6. Permission denied

---

## Testing

### Manual Testing Checklist

**Citizen Portal**:
- [ ] Registration with valid data
- [ ] Registration with duplicate mobile
- [ ] Login with correct credentials
- [ ] Login with wrong password
- [ ] View dashboard
- [ ] Filter documents
- [ ] Download receipt
- [ ] Download QR code
- [ ] Request document
- [ ] Export payment history
- [ ] Logout

**Admin Portal**:
- [ ] Login with admin credentials
- [ ] View dashboard statistics
- [ ] Search citizens
- [ ] Add new citizen
- [ ] Edit citizen
- [ ] View citizen QR
- [ ] Delete citizen
- [ ] Add document
- [ ] Edit document
- [ ] Toggle payment status
- [ ] Delete document
- [ ] View activity logs
- [ ] Export CSV reports
- [ ] Logout

### Browser Testing
- [ ] Test in Chrome
- [ ] Test in Firefox
- [ ] Test in Safari
- [ ] Test on mobile devices
- [ ] Test responsiveness

---

## Deployment

### Pre-deployment Checklist
- [ ] Test all features
- [ ] Check browser compatibility
- [ ] Verify mobile responsiveness
- [ ] Update credentials
- [ ] Review security settings
- [ ] Test with real data
- [ ] Backup database schema

### Deployment Steps
1. Use the **Publish** tab in the platform
2. Click "Publish" button
3. Get the live URL
4. Test the live site
5. Share URL with users

### Post-deployment
- Monitor for errors
- Collect user feedback
- Track usage statistics
- Plan updates

---

## Maintenance

### Regular Tasks
- Update admin credentials periodically
- Clean up old activity logs
- Backup data regularly
- Monitor system performance
- Update external libraries

### Database Maintenance
```javascript
// Clear old logs (keep last 1000)
// Implement in admin dashboard if needed
async function cleanupOldLogs() {
    const logs = await fetch('tables/activity_logs?limit=10000');
    const data = await logs.json();
    if (data.data.length > 1000) {
        // Delete oldest logs
    }
}
```

---

## Troubleshooting

### Common Issues

**Issue**: QR Code not displaying
**Solution**: Check QRCode.js library loaded, verify qrCode data in database

**Issue**: Login not working
**Solution**: Check sessionStorage enabled, verify credentials, check browser console

**Issue**: Documents not loading
**Solution**: Check citizenId in documents table, verify API response

**Issue**: CSV export empty
**Solution**: Ensure data exists, check filter settings

**Issue**: Mobile view broken
**Solution**: Check CSS media queries, test viewport meta tag

---

## Future Enhancements

### Phase 2 Features
1. **Payment Gateway**
   - Razorpay/Paytm integration
   - Online bill payment
   - Payment receipts

2. **File Upload**
   - PDF document upload
   - Image attachments
   - Cloud storage (Cloudinary/AWS S3)

3. **Notifications**
   - SMS notifications (Twilio)
   - Email alerts
   - Push notifications

4. **Advanced Reports**
   - Chart.js integration
   - Monthly/yearly reports
   - Revenue analytics
   - Citizen growth charts

5. **Mobile App**
   - React Native app
   - Push notifications
   - Offline support

### Phase 3 Features
1. Multi-village support
2. Role hierarchy (Sarpanch, Secretary, etc.)
3. Complaint management system
4. Meeting scheduler
5. Attendance tracking
6. Scheme management
7. Multi-language support

---

## Support & Contact

### For Technical Support
- Check browser console for errors
- Review this documentation
- Test in different browser
- Clear cache and cookies

### Development Team
- Review code comments
- Check README.md
- Follow coding standards
- Document new features

---

## License

This project is built for Gram Panchayat digital transformation initiative.

**Usage Rights**: Free for all Gram Panchayats  
**Modification**: Allowed with attribution  
**Commercial Use**: Allowed for government purposes

---

**Built with ❤️ for Digital India Initiative**

*Version 1.0 - February 2024*
