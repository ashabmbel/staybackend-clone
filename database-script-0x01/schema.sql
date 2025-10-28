-- StayBackend Clone - Database Schema
-- PostgreSQL Database Schema for Airbnb Clone Project
-- Created: Week 2 Learning Module
-- Purpose: Define all tables, relationships, and constraints

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ============================================
-- TABLE: users
-- Purpose: Store user account information
-- ============================================
CREATE TABLE users (
    user_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    role VARCHAR(20) NOT NULL CHECK (role IN ('guest', 'host', 'admin')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index for faster email lookups (login)
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);

-- ============================================
-- TABLE: properties
-- Purpose: Store property listings
-- ============================================
CREATE TABLE properties (
    property_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    host_id UUID NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR(255) NOT NULL,
    price_per_night DECIMAL(10, 2) NOT NULL CHECK (price_per_night > 0),
    max_guests INTEGER NOT NULL CHECK (max_guests > 0),
    amenities TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Key: A property must belong to a host (user)
    CONSTRAINT fk_property_host 
        FOREIGN KEY(host_id) REFERENCES users(user_id)
        ON DELETE CASCADE  -- If user is deleted, delete their properties
);

-- Index for faster property searches
CREATE INDEX idx_properties_location ON properties(location);
CREATE INDEX idx_properties_host ON properties(host_id);
CREATE INDEX idx_properties_price ON properties(price_per_night);

-- ============================================
-- TABLE: bookings
-- Purpose: Store booking/reservation information
-- ============================================
CREATE TABLE bookings (
    booking_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    property_id UUID NOT NULL,
    user_id UUID NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL CHECK (total_price > 0),
    status VARCHAR(20) NOT NULL DEFAULT 'pending' 
        CHECK (status IN ('pending', 'confirmed', 'canceled')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Keys
    CONSTRAINT fk_booking_property 
        FOREIGN KEY(property_id) REFERENCES properties(property_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_booking_user 
        FOREIGN KEY(user_id) REFERENCES users(user_id)
        ON DELETE CASCADE,
    
    -- Business Logic: End date must be after start date
    CONSTRAINT check_dates CHECK (end_date > start_date)
);

-- Indexes for faster booking queries
CREATE INDEX idx_bookings_property ON bookings(property_id);
CREATE INDEX idx_bookings_user ON bookings(user_id);
CREATE INDEX idx_bookings_dates ON bookings(start_date, end_date);
CREATE INDEX idx_bookings_status ON bookings(status);

-- ============================================
-- TABLE: payments
-- Purpose: Store payment transaction information
-- ============================================
CREATE TABLE payments (
    payment_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    booking_id UUID NOT NULL UNIQUE,
    amount DECIMAL(10, 2) NOT NULL CHECK (amount > 0),
    payment_method VARCHAR(50) NOT NULL 
        CHECK (payment_method IN ('credit_card', 'paypal', 'stripe')),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending', 'completed', 'failed')),
    
    -- Foreign Key: Each payment is linked to one booking
    CONSTRAINT fk_payment_booking 
        FOREIGN KEY(booking_id) REFERENCES bookings(booking_id)
        ON DELETE CASCADE
);

-- Index for faster payment lookups
CREATE INDEX idx_payments_booking ON payments(booking_id);
CREATE INDEX idx_payments_status ON payments(status);

-- ============================================
-- TABLE: reviews
-- Purpose: Store user reviews of properties
-- ============================================
CREATE TABLE reviews (
    review_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    property_id UUID NOT NULL,
    user_id UUID NOT NULL,
    rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
    comment TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Keys
    CONSTRAINT fk_review_property 
        FOREIGN KEY(property_id) REFERENCES properties(property_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_review_user 
        FOREIGN KEY(user_id) REFERENCES users(user_id)
        ON DELETE CASCADE,
    
    -- Business Logic: A user can only review a property once
    CONSTRAINT unique_user_property_review UNIQUE(user_id, property_id)
);

-- Indexes for faster review queries
CREATE INDEX idx_reviews_property ON reviews(property_id);
CREATE INDEX idx_reviews_user ON reviews(user_id);
CREATE INDEX idx_reviews_rating ON reviews(rating);

-- ============================================
-- COMMENTS FOR DOCUMENTATION
-- ============================================
COMMENT ON TABLE users IS 'Stores all user accounts including guests, hosts, and admins';
COMMENT ON TABLE properties IS 'Stores property listings created by hosts';
COMMENT ON TABLE bookings IS 'Stores reservation/booking information';
COMMENT ON TABLE payments IS 'Stores payment transaction records for bookings';
COMMENT ON TABLE reviews IS 'Stores user reviews and ratings for properties';

