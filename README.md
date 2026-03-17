# School Encoding Module - OOP Refactor

A refactored PHP web application for school management following Object-Oriented Programming (OOP) principles and PSR-1/PSR-4 standards.

## Project Overview

This application provides a complete school management system with the following features:
- User authentication and session management
- Role-based access control (Admin, Staff, Teacher, Student)
- Subject management (CRUD operations)
- Program management (CRUD operations)
- User account management
- Password change functionality

## Folder Structure

```
Jimena_Emil_Exer2/
├── app/                          # Application core
│   ├── Core/                      # Core classes
│   │   ├── Database.php           # Database connection (Singleton)
│   │   ├── Auth.php               # Authentication & Authorization
│   │   └── SessionManager.php     # Session management
│   ├── Models/                    # Data models
│   │   ├── User.php               # User model
│   │   ├── Subject.php            # Subject model
│   │   └── Program.php            # Program model
│   └── Helpers/                   # Helper utilities
│       ├── Validator.php          # Input validation
│       └── Redirect.php           # HTTP redirects
├── public/                        # Public facing pages
│   ├── login.php                  # Login page
│   ├── home.php                   # Dashboard
│   ├── subject_list.php           # List subjects
│   ├── subject_new.php            # Create subject
│   ├── subject_edit.php           # Edit subject
│   ├── subject_delete.php         # Delete subject
│   ├── program_list.php           # List programs
│   ├── program_new.php            # Create program
│   ├── program_edit.php           # Edit program
│   ├── program_delete.php         # Delete program
│   ├── users_list.php             # List users (admin only)
│   ├── users_new.php              # Create user (admin only)
│   ├── users_edit.php             # Edit user (admin only)
│   ├── users_delete.php           # Delete user (admin only)
│   └── change_password.php        # Change password
├── config/                        # Configuration files
│   └── config.php                 # Database & app constants
├── autoload.php                   # PSR-4 autoloader
├── bootstrap.php                  # Application bootstrap
├── index.php                      # Entry point
├── logout.php                     # Logout handler
└── school.sql                     # Database schema & sample data
```

## Class Structure & Responsibilities

### Core Classes

#### `App\Core\Database`
- **Responsibility**: Database connection management
- **Pattern**: Singleton
- **Methods**:
  - `getInstance()` - Get/create database connection
  - `closeConnection()` - Close database connection

#### `App\Core\SessionManager`
- **Responsibility**: Session management
- **Methods**:
  - `start()` - Start session
  - `set($key, $value)` - Set session value
  - `get($key, $default)` - Get session value
  - `has($key)` - Check if key exists
  - `remove($key)` - Remove session value
  - `destroy()` - Destroy session
  - `all()` - Get all session data
  - `clear()` - Clear all session data

#### `App\Core\Auth`
- **Responsibility**: Authentication & authorization
- **Methods**:
  - `login($username, $password)` - Authenticate user
  - `logout()` - Log out user
  - `isLoggedIn()` - Check if user is logged in
  - `getCurrentUser()` - Get current user data
  - `isAdmin()` - Check if user is admin
  - `isStaff()` - Check if user is staff
  - `isTeacher()` - Check if user is teacher
  - `isStudent()` - Check if user is student
  - `isAdminOrStaff()` - Check if user is admin or staff
  - `verifyPassword()` - Verify password hash
  - `hashPassword()` - Hash password

### Model Classes

#### `App\Models\User`
- **Responsibility**: User data operations
- **Methods**:
  - `getAll()` - Get all users
  - `getById($userId)` - Get user by ID
  - `getByUsername($username)` - Get user by username
  - `usernameExists($username, $excludeId)` - Check if username exists
  - `create($username, $password, $accountType, $createdBy)` - Create user
  - `update($userId, $username, $accountType, $updatedBy)` - Update user
  - `updatePassword($userId, $newPassword)` - Update password
  - `delete($userId)` - Delete user

#### `App\Models\Subject`
- **Responsibility**: Subject data operations
- **Methods**:
  - `getAll()` - Get all subjects
  - `getById($subjectId)` - Get subject by ID
  - `codeExists($code, $excludeId)` - Check if code exists
  - `titleExists($title, $excludeId)` - Check if title exists
  - `create($code, $title, $unit)` - Create subject
  - `update($subjectId, $code, $title, $unit)` - Update subject
  - `delete($subjectId)` - Delete subject

#### `App\Models\Program`
- **Responsibility**: Program data operations
- **Methods**:
  - `getAll()` - Get all programs
  - `getById($programId)` - Get program by ID
  - `codeExists($code, $excludeId)` - Check if code exists
  - `titleExists($title, $excludeId)` - Check if title exists
  - `create($code, $title, $years)` - Create program
  - `update($programId, $code, $title, $years)` - Update program
  - `delete($programId)` - Delete program

### Helper Classes

#### `App\Helpers\Validator`
- **Responsibility**: Input validation
- **Methods**:
  - `required($value)` - Check if required
  - `email($email)` - Validate email
  - `minLength($value, $minLength)` - Check minimum length
  - `maxLength($value, $maxLength)` - Check maximum length
  - `lengthBetween($value, $min, $max)` - Check length range
  - `numeric($value)` - Check if numeric
  - `positiveInteger($value)` - Check if positive integer
  - `match($value1, $value2)` - Compare values
  - `sanitize($input)` - Sanitize input

#### `App\Helpers\Redirect`
- **Responsibility**: HTTP redirects
- **Methods**:
  - `to($location, $statusCode)` - Redirect to location
  - `home($path)` - Redirect to home
  - `login()` - Redirect to login
  - `permanently($location)` - Permanent redirect (301)
  - `back($fallback)` - Redirect back

## Default Credentials

### Admin Account
- **Username**: admin
- **Password**: 123456
- **Account Type**: admin

### Sample Users
- **staff1** / 123456 (Staff)
- **teacher1** / 123456 (Teacher)
- **student1** / 123456 (Student)

## Installation & Setup

### Prerequisites
- PHP 7.4+
- MySQL 5.7+
- Apache/Nginx web server
- XAMPP or similar

### Installation Steps

1. **Download and Extract**
   ```bash
   # Extract the ZIP file to your web root
   # e.g., C:\xampp\htdocs\
   ```

2. **Create Database**
   ```bash
   # Import the SQL file in MySQL
   # File: school.sql
   
   # Using MySQL CLI:
   mysql -u root -p < school.sql
   
   # Or use phpMyAdmin to import school.sql
   ```

3. **Update Database Configuration** (if needed)
   - Edit: `config/config.php`
   - Update database credentials if different from:
     - Host: localhost
     - Username: root
     - Password: (empty)
     - Database: school

4. **Access the Application**
   ```
   http://localhost/Jimena_Emil_Exer2/
   ```

## Namespaces & PSR-4 Compliance

All classes follow PSR-4 naming conventions:

| Class | Namespace | File Path |
|-------|-----------|-----------|
| Database | App\Core | app/Core/Database.php |
| Auth | App\Core | app/Core/Auth.php |
| SessionManager | App\Core | app/Core/SessionManager.php |
| User | App\Models | app/Models/User.php |
| Subject | App\Models | app/Models/Subject.php |
| Program | App\Models | app/Models/Program.php |
| Validator | App\Helpers | app/Helpers/Validator.php |
| Redirect | App\Helpers | app/Helpers/Redirect.php |

## Usage Examples

### User Authentication
```php
use App\Core\Database;
use App\Core\Auth;
use App\Models\User;

// Get database connection
$conn = Database::getInstance();

// Create user model and auth
$userModel = new User($conn);
$auth = new Auth($userModel);

// Login user
if ($auth->login('admin', '123456')) {
    // User logged in successfully
}

// Check if logged in
if (Auth::isLoggedIn()) {
    // User is logged in
}

// Get current user
$user = Auth::getCurrentUser();

// Check user role
if (Auth::isAdmin()) {
    // User is admin
}
```

### Working with Subjects
```php
use App\Core\Database;
use App\Models\Subject;

$conn = Database::getInstance();
$subjectModel = new Subject($conn);

// Get all subjects
$subjects = $subjectModel->getAll();

// Get subject by ID
$subject = $subjectModel->getById(1);

// Create subject
$subjectModel->create('MATH101', 'Mathematics', 3);

// Update subject
$subjectModel->update(1, 'MATH101', 'Advanced Math', 4);

// Delete subject
$subjectModel->delete(1);

// Check if code exists
if ($subjectModel->codeExists('MATH101')) {
    // Code already exists
}
```

### Input Validation
```php
use App\Helpers\Validator;

// Validate required field
if (!Validator::required($_POST['username'])) {
    $errors[] = "Username is required";
}

// Validate email
if (!Validator::email($email)) {
    $errors[] = "Invalid email";
}

// Validate password length
if (!Validator::minLength($password, 6)) {
    $errors[] = "Password must be at least 6 characters";
}

// Sanitize input
$username = Validator::sanitize($_POST['username']);
```

## Access Control

### Role-Based Access

| Feature | Admin | Staff | Teacher | Student |
|---------|-------|-------|---------|---------|
| View Subjects | ✓ | ✓ | ✓ | ✓ |
| Manage Subjects | ✓ | ✓ | ✗ | ✗ |
| View Programs | ✓ | ✓ | ✓ | ✓ |
| Manage Programs | ✓ | ✓ | ✗ | ✗ |
| Manage Users | ✓ | ✗ | ✗ | ✗ |
| Change Password | ✓ | ✓ | ✓ | ✓ |

## Key Features

1. **OOP Architecture**: Complete refactor from procedural to OOP style
2. **PSR-1 Compliance**: Proper class and method naming
3. **PSR-4 Compliance**: Automatic class loading with namespaces
4. **Single Responsibility**: Each class has one clear purpose
5. **DRY Principle**: No code duplication
6. **Security**: Password hashing, prepared statements, session validation
7. **Error Handling**: Try-catch blocks and validation
8. **Responsive Design**: Mobile-friendly UI
9. **Role-Based Access**: Different permissions for different users
10. **Scalability**: Easy to add new features and modules

## Database Schema

### Users Table
```sql
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    account_type ENUM('admin', 'staff', 'teacher', 'student'),
    created_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    updated_on DATETIME,
    updated_by INT
);
```

### Subject Table
```sql
CREATE TABLE subject (
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(100) NOT NULL,
    unit INT NOT NULL
);
```

### Program Table
```sql
CREATE TABLE program (
    program_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(100) NOT NULL,
    years INT NOT NULL
);
```

## Security Features

- **Password Hashing**: Uses PHP's `password_hash()` with BCRYPT
- **Prepared Statements**: All database queries use prepared statements to prevent SQL injection
- **Session Management**: Sessions are properly managed and validated
- **Input Sanitization**: All user inputs are validated and sanitized
- **XSS Protection**: Output is properly escaped with `htmlspecialchars()`
- **CSRF Protection**: Session-based authentication

## Troubleshooting

### Database Connection Error
- Check database credentials in `config/config.php`
- Ensure MySQL server is running
- Verify database `school` exists

### Login Issues
- Clear browser cookies and try again
- Check username and password (default: admin / 123456)
- Ensure session is enabled in PHP

### Permission Denied
- Different user roles have different permissions
- Admin can manage users, subjects, and programs
- Staff can manage subjects and programs
- Teachers and students can only view

## Future Enhancements

- Email notifications
- Audit logging
- Advanced reporting
- Grade management
- Attendance tracking
- Grade calculation
- API endpoints
- Front-end framework integration (Vue.js, React)

## Author

Jimena Emil

## License

This project is for educational purposes.
