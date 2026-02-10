# Gram Panchayat Digital Service Portal
## ग्राम पंचायत डिजिटल सेवा पोर्टल

A comprehensive full-stack web application for managing Gram Panchayat (Village Council) services with dual portals for Citizens and Administrative Officers.

---

## 🎯 Project Overview

This digital service portal modernizes Gram Panchayat operations by providing:
- **Citizen Portal**: Easy access to bills, documents, and payment history
- **Admin Portal**: Complete management system for citizens, documents, and billing
- **QR Code System**: Unique QR codes for quick citizen identification
- **Real-time Updates**: Instant reflection of changes across the system

---

## ✨ Key Features

### Citizen Portal Features
- ✅ **User Registration & Login**: Secure account creation with mobile number and password
- ✅ **Personal Dashboard**: Overview of all bills, documents, and account status
- ✅ **View Bills**: Electricity, water, tax bills with payment status
- ✅ **Download Documents**: Download receipts and certificates
- ✅ **Payment History**: Complete transaction history with export option
- ✅ **Unique QR Code**: Auto-generated QR code for quick access and verification
- ✅ **Request Documents**: Submit document requests directly to admin
- ✅ **Mobile Responsive**: Works seamlessly on all devices

### Admin/Officer Portal Features
- ✅ **Secure Admin Login**: Role-based access control (Admin/Officer)
- ✅ **Citizen Management**:
  - Add new citizens
  - Edit citizen information
  - Delete citizens
  - Search by name, mobile, or house number
  - View and manage QR codes
- ✅ **Document & Bill Management**:
  - Upload bills (electricity, water, tax)
  - Add certificates and documents
  - Update payment status (paid/unpaid/pending)
  - Set due dates and amounts
  - Delete outdated documents
- ✅ **Dashboard Analytics**:
  - Total citizens count
  - Pending bills tracking
  - Total revenue calculation
  - Document statistics
- ✅ **Activity Logs**: Track all administrative actions
- ✅ **Export Reports**: CSV export for citizens, documents, and logs
- ✅ **Real-time Search & Filter**: Quick access to information

---

## 🚀 Live Access

### Functional Entry Points

#### Main Portal
- **URL**: `index.html`
- **Description**: Landing page with portal selection

#### Citizen Portal
- **Registration**: `citizen-register.html`
- **Login**: `citizen-login.html`
- **Dashboard**: `citizen-dashboard.html` (requires login)

#### Admin Portal
- **Login**: `admin-login.html`
- **Dashboard**: `admin-dashboard.html` (requires login)

---

## 🔐 Demo Credentials

### Admin Access
```
Username: admin
Password: admin123
Role: Administrator
```

```
Username: officer
Password: officer123
Role: Officer
```

### Sample Citizen Access
```
Mobile: 9876543210
Password: rajesh123
Name: Rajesh Kumar
```

```
Mobile: 9876543211
Password: sunita123
Name: Sunita Devi
```

---

## 🗄️ Database Schema

### Tables Structure

#### 1. Citizens Table (`citizens`)
| Field | Type | Description |
|-------|------|-------------|
| id | text | Unique citizen identifier |
| name | text | Full name of citizen |
| mobile | text | 10-digit mobile number |
| houseNo | text | House/Building number |
| password | text | Login password |
| qrCode | text | QR code data URL |
| registrationDate | datetime | Account creation date |
| status | text | active/inactive |

#### 2. Documents Table (`documents`)
| Field | Type | Description |
|-------|------|-------------|
| id | text | Unique document ID |
| citizenId | text | Related citizen ID |
| title | text | Document title |
| type | text | electricity/water/tax/certificate/other |
| amount | number | Bill amount in rupees |
| status | text | paid/unpaid/pending |
| uploadDate | datetime | Document upload date |
| dueDate | datetime | Payment due date |
| paidDate | datetime | Payment completion date |
| description | text | Additional details |

#### 3. Admin Users Table (`admin_users`)
| Field | Type | Description |
|-------|------|-------------|
| id | text | Unique admin ID |
| username | text | Login username |
| password | text | Login password |
| fullName | text | Full name |
| role | text | admin/officer |

#### 4. Activity Logs Table (`activity_logs`)
| Field | Type | Description |
|-------|------|-------------|
| id | text | Unique log ID |
| adminId | text | Admin who performed action |
| action | text | Action description |
| targetId | text | Target record ID |
| timestamp | datetime | Action timestamp |
| details | text | Additional information |

---

## 🛠️ Technical Stack

### Frontend
- **HTML5**: Semantic markup structure
- **CSS3**: Custom styles with CSS variables for theming
- **JavaScript (ES6+)**: Modern vanilla JavaScript
- **Font Awesome 6**: Icon library
- **QRCode.js**: QR code generation library

### Backend/Data
- **RESTful Table API**: Built-in data persistence
- **CRUD Operations**: Full Create, Read, Update, Delete support
- **JSON**: Data format for API communication

### Key Libraries (CDN)
```html
<!-- Font Awesome Icons -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.4.0/css/all.min.css">

<!-- QR Code Generator -->
<script src="https://cdn.jsdelivr.net/npm/qrcode@1.5.3/build/qrcode.min.js"></script>
```

---

## 📱 Features in Detail

### Authentication System
- Session-based authentication using `sessionStorage`
- Role-based access control (Citizen/Admin)
- Automatic redirect for unauthorized access
- Secure logout functionality

### QR Code System
- Auto-generated unique QR code for each citizen
- Contains: Name, Mobile, House Number, Citizen ID
- Downloadable as PNG image
- Printable via dedicated QR view window

### Document Management
- Multiple document types support
- Status tracking (Paid/Unpaid/Pending)
- Amount calculation and revenue tracking
- Due date management
- Bulk operations support

### Search & Filter
- Real-time citizen search
- Document type filtering
- Payment status filtering
- Fast performance with client-side filtering

### Export & Reports
- CSV export for citizens list
- Payment history export
- Activity logs export
- Receipt generation and download

---

## 🎨 UI/UX Features

### Design Highlights
- **Government Theme Colors**: Blue and green color scheme
- **Bilingual Labels**: Hindi and English throughout
- **Responsive Design**: Mobile-first approach
- **Card-based Layout**: Modern, clean interface
- **Status Badges**: Visual status indicators
- **Icon Support**: Font Awesome icons for better UX

### Mobile Responsiveness
- Fully responsive on all screen sizes
- Touch-friendly buttons and inputs
- Optimized tables for mobile viewing
- Flexible grid layouts

---

## 📊 Usage Guide

### For Citizens

1. **Registration**
   - Visit `citizen-register.html`
   - Fill in name, mobile (10 digits), house number, password
   - Submit to create account
   - QR code will be auto-generated

2. **Login & Dashboard**
   - Login with mobile number and password
   - View dashboard statistics
   - Check bills and documents
   - Download your QR code
   - Request new documents
   - View payment history

3. **Managing Documents**
   - Filter by type (electricity, water, tax, etc.)
   - View document details
   - Download receipts
   - Track payment status

### For Admins

1. **Login**
   - Use admin credentials
   - Access admin dashboard

2. **Citizen Management**
   - View all registered citizens
   - Search by name/mobile/house number
   - Add new citizens manually
   - Edit citizen information
   - View/print citizen QR codes
   - Deactivate/activate accounts
   - Export citizens to CSV

3. **Document Management**
   - Add bills for any citizen
   - Set amount and due date
   - Update payment status
   - Delete obsolete documents
   - Filter by type and status

4. **Monitoring**
   - View dashboard statistics
   - Check activity logs
   - Export reports
   - Track revenue

---

## 🔄 API Endpoints Used

### Citizens API
```
GET    /tables/citizens              - List all citizens
GET    /tables/citizens/{id}         - Get citizen by ID
POST   /tables/citizens              - Create new citizen
PUT    /tables/citizens/{id}         - Update citizen
DELETE /tables/citizens/{id}         - Delete citizen
```

### Documents API
```
GET    /tables/documents             - List all documents
GET    /tables/documents/{id}        - Get document by ID
POST   /tables/documents             - Create new document
PUT    /tables/documents/{id}        - Update document
PATCH  /tables/documents/{id}        - Partial update
DELETE /tables/documents/{id}        - Delete document
```

### Admin Users API
```
GET    /tables/admin_users           - List admin users
```

### Activity Logs API
```
GET    /tables/activity_logs         - List activity logs
POST   /tables/activity_logs         - Create log entry
```

---

## 🚧 Current Status

### ✅ Completed Features
1. ✅ Dual portal system (Citizen + Admin)
2. ✅ User authentication and authorization
3. ✅ Citizen registration and management
4. ✅ Document and bill management
5. ✅ QR code generation and display
6. ✅ Payment status tracking
7. ✅ Search and filter functionality
8. ✅ CSV export capabilities
9. ✅ Activity logging
10. ✅ Responsive design
11. ✅ Receipt downloads
12. ✅ Dashboard analytics

### 🔜 Future Enhancements (Not Yet Implemented)

1. **Payment Gateway Integration**
   - Online payment processing
   - Payment confirmation emails
   - Transaction receipts

2. **File Upload System**
   - Upload PDF documents
   - Image attachments
   - Cloud storage integration

3. **Notifications**
   - SMS notifications for bills
   - Email alerts
   - Push notifications

4. **Advanced Features**
   - Dark/Light mode toggle
   - Multi-language support
   - Advanced analytics dashboard
   - PDF generation for receipts

5. **Security Enhancements**
   - Password hashing (bcrypt)
   - JWT authentication
   - Two-factor authentication
   - Forgot password functionality

6. **Reporting**
   - Graphical reports
   - Monthly/yearly summaries
   - Tax collection reports
   - Citizen growth charts

---

## 📁 Project Structure

```
gram-panchayat-portal/
├── index.html                  # Main landing page
├── citizen-register.html       # Citizen registration page
├── citizen-login.html          # Citizen login page
├── citizen-dashboard.html      # Citizen dashboard
├── admin-login.html            # Admin login page
├── admin-dashboard.html        # Admin dashboard
├── css/
│   └── style.css              # Main stylesheet
├── js/
│   ├── citizen-register.js    # Registration logic
│   ├── citizen-login.js       # Citizen authentication
│   ├── citizen-dashboard.js   # Citizen dashboard logic
│   ├── admin-login.js         # Admin authentication
│   └── admin-dashboard.js     # Admin dashboard logic
└── README.md                   # This file
```

---

## 🎓 Development Notes

### Code Quality
- Clean, commented code
- Consistent naming conventions
- Modular JavaScript functions
- Reusable CSS variables

### Performance
- Client-side filtering for instant results
- Efficient DOM manipulation
- Minimal API calls
- Optimized asset loading

### Accessibility
- Semantic HTML structure
- ARIA labels where needed
- Keyboard navigation support
- High contrast color scheme

---

## 🤝 Recommended Next Steps

1. **Deploy to Production**
   - Use the Publish tab to deploy
   - Get live URL for MLA presentation

2. **Add Real Data**
   - Import actual citizen data
   - Upload real bill information
   - Configure proper amounts

3. **Customize Branding**
   - Add village name and logo
   - Customize color scheme if needed
   - Add official seals/stamps

4. **Training**
   - Train officers on admin portal
   - Create user guide for citizens
   - Conduct demo sessions

5. **Feedback & Iteration**
   - Collect user feedback
   - Implement suggested improvements
   - Add requested features

---

## 📞 Support Information

### For Technical Issues
- Check browser console for errors
- Ensure JavaScript is enabled
- Clear browser cache if needed
- Try different browser

### Demo Presentation Tips
1. Start from landing page (`index.html`)
2. Show citizen registration flow
3. Demonstrate citizen dashboard features
4. Switch to admin portal
5. Show admin management capabilities
6. Demonstrate real-time updates
7. Export sample reports

---

## 📜 License & Credits

**Project**: Gram Panchayat Digital Service Portal  
**Purpose**: Digital transformation of village governance  
**Year**: 2024  
**Theme**: Government Digital Services  

Built with modern web technologies for efficient village administration.

---

## 🎉 Conclusion

This portal provides a complete digital solution for Gram Panchayat services, enabling:
- **Transparency**: Citizens can track their bills and payments
- **Efficiency**: Admins can manage everything from one place
- **Accessibility**: 24/7 access from any device
- **Accountability**: Complete activity logging

**Perfect for demonstrating to MLA sir and implementing in actual Gram Panchayat offices!**

---

*सबका विकास, सबका साथ* 🇮🇳
