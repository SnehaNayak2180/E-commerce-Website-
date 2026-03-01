# E-Commerce Shopping Cart - Spring Boot Application

## ✅ Application Status: RUNNING

### 🚀 Quick Start

**To run the application:**
```bash
# Simply double-click or run:
run.bat
```

### 🌐 Access URLs

- **Homepage**: http://localhost:8080/
- **Login**: http://localhost:8080/signin
- **Register**: http://localhost:8080/register
- **Admin Dashboard**: http://localhost:8080/admin/
- **H2 Database Console**: http://localhost:8080/h2-console

### 🔐 H2 Database Console Access
- **JDBC URL**: `jdbc:h2:mem:ecommerce_db`
- **Username**: `sa`
- **Password**: (leave blank)

### 📋 Features

#### User Features:
- ✅ User Registration & Login
- ✅ Browse Products by Category
- ✅ View Product Details
- ✅ Add to Cart
- ✅ Manage Cart (Quantity +/-)
- ✅ Place Orders
- ✅ View Order History
- ✅ User Profile Management
- ✅ Password Reset via Email

#### Admin Features:
- ✅ Admin Dashboard
- ✅ Add/Edit/Delete Products
- ✅ Category Management
- ✅ View All Orders
- ✅ Update Order Status
- ✅ User Management
- ✅ Add New Admins

### 🛠️ Technology Stack

**Backend:**
- Spring Boot 3.2.3
- Spring Security
- Spring Data JPA
- Hibernate
- H2 Database (In-Memory)
- Spring Mail
- Lombok

**Frontend:**
- Thymeleaf
- Bootstrap 5.3.3
- Font Awesome 6.5.1
- jQuery 3.7.1
- Custom CSS

### 📁 Project Structure

```
src/main/
├── java/com/ecom/
│   ├── config/          # Security & Authentication
│   ├── controller/      # MVC Controllers
│   ├── model/          # JPA Entities
│   ├── repository/     # Data Access Layer
│   ├── service/        # Business Logic
│   └── util/           # Utility Classes
└── resources/
    ├── static/         # CSS, JS, Images
    ├── templates/      # Thymeleaf HTML Templates
    │   ├── admin/      # Admin Pages
    │   └── user/       # User Pages
    └── application.properties
```

### 🔧 Configuration

**Database:** Currently using H2 in-memory database for quick testing.

**To switch to MySQL:**
1. Start MySQL service
2. Create database: `ecommerce_db`
3. Uncomment MySQL configuration in `application.properties`
4. Comment out H2 configuration

### 📝 Default Credentials

**Note:** You need to register users first. The application starts with an empty database.

**To create an admin:**
1. Register a normal user
2. Manually update the database to set role as 'ROLE_ADMIN'
3. Or use the "Add Admin" feature from admin panel

### 🎨 UI Pages

**Public Pages:**
- Home (with carousel & categories)
- Product Listing
- Product Details
- Login
- Register
- Forgot Password

**User Dashboard:**
- Shopping Cart
- Checkout
- My Orders
- Profile

**Admin Dashboard:**
- Dashboard Overview
- Product Management
- Category Management
- Order Management
- User Management

### 📧 Email Configuration

Email functionality is configured in `application.properties`. Update with your SMTP credentials for password reset features.

### 🐛 Troubleshooting

**If application doesn't start:**
1. Ensure Java 17+ is installed
2. Check if port 8080 is available
3. Run `run.bat` from command prompt to see errors

**If Lombok errors occur:**
- The project is now configured to handle Lombok properly
- If issues persist, enable annotation processing in your IDE

### 📦 Build Commands

```bash
# Clean and build
mvnw.cmd clean package

# Run tests
mvnw.cmd test

# Run application
mvnw.cmd spring-boot:run
```

### 🎯 Next Steps

1. Register a new user account
2. Browse products and categories
3. Add products to cart
4. Place test orders
5. Access admin panel (after creating admin user)

---

**Developed with Spring Boot & Thymeleaf**
