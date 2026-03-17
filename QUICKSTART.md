# Quick Start Guide

## Installation

### 1. Database Setup
```bash
# Import the SQL file
mysql -u root -p < school.sql

# Or use phpMyAdmin to import school.sql
```

### 2. Access the Application
```
http://localhost/Jimena_Emil_Exer2/
```

### 3. Login with Default Credentials
```
Username: admin
Password: 123456
```

## File Access Paths

- **Login Page**: `http://localhost/Jimena_Emil_Exer2/public/login.php`
- **Dashboard**: `http://localhost/Jimena_Emil_Exer2/public/home.php`
- **Subjects**: `http://localhost/Jimena_Emil_Exer2/public/subject_list.php`
- **Programs**: `http://localhost/Jimena_Emil_Exer2/public/program_list.php`
- **Users**: `http://localhost/Jimena_Emil_Exer2/public/users_list.php` (Admin only)

## User Roles

### Admin (admin / 123456)
- ✓ View/Manage Subjects
- ✓ View/Manage Programs
- ✓ View/Manage Users
- ✓ Change Password

### Staff (staff1 / 123456)
- ✓ View/Manage Subjects
- ✓ View/Manage Programs
- ✗ Manage Users
- ✓ Change Password

### Teacher (teacher1 / 123456)
- ✓ View Subjects
- ✓ View Programs
- ✗ Manage Data
- ✓ Change Password

### Student (student1 / 123456)
- ✓ View Subjects
- ✓ View Programs
- ✗ Manage Data
- ✓ Change Password

## OOP Architecture Overview

### Core Classes (app/Core/)
- **Database** - Singleton database connection
- **Auth** - Authentication and authorization
- **SessionManager** - Session management

### Models (app/Models/)
- **User** - User database operations
- **Subject** - Subject database operations
- **Program** - Program database operations

### Helpers (app/Helpers/)
- **Validator** - Input validation
- **Redirect** - HTTP redirects

## Code Example: Using the Auth Class

```php
require_once __DIR__ . '/bootstrap.php';

use App\Core\Auth;

// Check if user is logged in
if (Auth::isLoggedIn()) {
    $user = Auth::getCurrentUser();
    echo "Welcome " . $user['username'];
    
    // Check user role
    if (Auth::isAdmin()) {
        // Show admin features
    }
}
```

## Code Example: Using Models

```php
require_once __DIR__ . '/bootstrap.php';

use App\Core\Database;
use App\Models\Subject;

$conn = Database::getInstance();
$subjectModel = new Subject($conn);

// Get all subjects
$subjects = $subjectModel->getAll();

// Create new subject
$subjectModel->create('CS101', 'Computer Science 101', 4);

// Update subject
$subjectModel->update(1, 'CS101', 'Intro to CS', 3);

// Delete subject
$subjectModel->delete(1);
```

## Folder Structure Quick Reference

```
/public          ← User-facing pages
/app/Core        ← Core services (Database, Auth, etc.)
/app/Models      ← Data models (CRUD operations)
/app/Helpers     ← Utility classes
/config          ← Configuration files
```

## Common Tasks

### Create a New User
1. Login as Admin
2. Click "Users" from home page
3. Click "Add New User"
4. Fill in username, account type, password
5. Click "Add User"

### Create a New Subject
1. Login (any role)
2. Click "Subjects" from home page
3. Click "Add New Subject"
4. Fill in code, title, units
5. Click "Add Subject"

### Change Password
1. Click "Password" from home page
2. Enter current password
3. Enter new password twice
4. Click "Change Password"

## Troubleshooting

### Login fails
- Check username and password (admin / 123456 for default)
- Clear browser cookies
- Ensure database is set up correctly

### Can't access user management
- Only admin users can manage users
- Log in with admin account (admin / 123456)

### Database connection error
- Check config/config.php for database credentials
- Ensure MySQL is running
- Verify database "school" exists

## Features

✓ User Authentication
✓ Role-Based Access Control
✓ Subject Management
✓ Program Management
✓ User Management
✓ Password Change
✓ Search Functionality
✓ Input Validation
✓ Secure Password Hashing
✓ OOP Architecture
✓ PSR-1/PSR-4 Compliance

## Namespace & Class Reference

| Class | Namespace | File |
|-------|-----------|------|
| Database | App\Core | app/Core/Database.php |
| Auth | App\Core | app/Core/Auth.php |
| SessionManager | App\Core | app/Core/SessionManager.php |
| User | App\Models | app/Models/User.php |
| Subject | App\Models | app/Models/Subject.php |
| Program | App\Models | app/Models/Program.php |
| Validator | App\Helpers | app/Helpers/Validator.php |
| Redirect | App\Helpers | app/Helpers/Redirect.php |

---

For detailed documentation, see README.md
