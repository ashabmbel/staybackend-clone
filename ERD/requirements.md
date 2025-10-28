# Entity Relationship Diagram (ERD) Requirements

## 📊 StayBackend Database Design

### Entities and Attributes

#### 1. Users
- **user_id** (UUID, Primary Key, Indexed)
- **first_name** (VARCHAR(100), NOT NULL)
- **last_name** (VARCHAR(100), NOT NULL)
- **email** (VARCHAR(255), UNIQUE, NOT NULL, Indexed)
- **password_hash** (VARCHAR(255), NOT NULL)
- **phone_number** (VARCHAR(20), NULL)
- **role** (ENUM: 'guest', 'host', 'admin', NOT NULL)
- **created_at** (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)

#### 2. Properties
- **property_id** (UUID, Primary Key, Indexed)
- **host_id** (Foreign Key → Users.user_id, NOT NULL, Indexed)
- **name** (VARCHAR(255), NOT NULL)
- **description** (TEXT, NOT NULL)
- **location** (VARCHAR(255), NOT NULL)
- **price_per_night** (DECIMAL(10,2), NOT NULL)
- **max_guests** (INTEGER, NOT NULL)
- **amenities** (JSON or TEXT)
- **created_at** (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)
- **updated_at** (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)

#### 3. Bookings
- **booking_id** (UUID, Primary Key, Indexed)
- **property_id** (Foreign Key → Properties.property_id, NOT NULL, Indexed)
- **user_id** (Foreign Key → Users.user_id, NOT NULL)
- **start_date** (DATE, NOT NULL)
- **end_date** (DATE, NOT NULL)
- **total_price** (DECIMAL(10,2), NOT NULL)
- **status** (ENUM: 'pending', 'confirmed', 'canceled', NOT NULL)
- **created_at** (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)

#### 4. Reviews
- **review_id** (UUID, Primary Key, Indexed)
- **property_id** (Foreign Key → Properties.property_id, NOT NULL)
- **user_id** (Foreign Key → Users.user_id, NOT NULL)
- **rating** (INTEGER, CHECK: 1-5, NOT NULL)
- **comment** (TEXT, NOT NULL)
- **created_at** (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)

#### 5. Payments
- **payment_id** (UUID, Primary Key, Indexed)
- **booking_id** (Foreign Key → Bookings.booking_id, NOT NULL)
- **amount** (DECIMAL(10,2), NOT NULL)
- **payment_method** (ENUM: 'credit_card', 'paypal', 'stripe', NOT NULL)
- **payment_date** (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)
- **status** (ENUM: 'pending', 'completed', 'failed', NOT NULL)

### Relationships

1. **User → Properties**: One-to-Many (A user can have many properties)
2. **User → Bookings**: One-to-Many (A user can have many bookings)
3. **User → Reviews**: One-to-Many (A user can write many reviews)
4. **Property → Bookings**: One-to-Many (A property can have many bookings)
5. **Property → Reviews**: One-to-Many (A property can have many reviews)
6. **Booking → Payment**: One-to-One (A booking has one payment)

### Cardinality

- **Users**: One user can be linked to multiple properties (if host)
- **Users**: One user can make multiple bookings
- **Properties**: One property can receive multiple bookings (at different times)
- **Bookings**: Each booking belongs to one user and one property
- **Reviews**: Each property can have multiple reviews from different users

