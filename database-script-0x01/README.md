# Database Schema - StayBackend Clone

## 📁 File: schema.sql

This file contains the complete SQL schema for the StayBackend (Airbnb Clone) database.

### What's Inside:
- **5 Core Tables**: users, properties, bookings, reviews, payments
- **Foreign Key Relationships**: Links between tables (e.g., bookings → users, bookings → properties)
- **Constraints**: Data validation rules (e.g., ratings must be 1-5)
- **Indexes**: Performance optimizations for common queries
- **Comments**: Documentation explaining each table's purpose

### How to Use:

1. **Connect to PostgreSQL**:
   ```bash
   psql -U postgres
   ```

2. **Create the Database**:
   ```sql
   CREATE DATABASE staybackend_db;
   \c staybackend_db;
   ```

3. **Run the Schema**:
   ```bash
   psql -U postgres -d staybackend_db -f schema.sql
   ```
   Or in psql:
   ```sql
   \i schema.sql
   ```

4. **Verify Tables**:
   ```sql
   \dt  -- List all tables
   ```

### Table Relationships:
```
users (1) ───<─── properties (N)     [One user has many properties]
users (1) ───<─── bookings (N)       [One user makes many bookings]
properties (1) ───<─── bookings (N)  [One property has many bookings]
properties (1) ───<─── reviews (N)    [One property has many reviews]
bookings (1) ───<─── payments (1)    [One booking has one payment]
```

### Important Constraints:
- Email addresses must be unique
- Ratings must be between 1-5
- End date must be after start date for bookings
- Price values must be positive (> 0)
- A user can only review a property once (unique constraint)

