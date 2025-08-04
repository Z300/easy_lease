CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  role_id NOT NULL, -- admin, manager, tenant
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    description VARCHAR(255),
    dt_insert TIMESTAMP,
    dt_delete TIMESTAMP
);

CREATE TABLE role_functions (
    role_id NUMBER NOT NULL,
    module_id NUMBER NOT NULL,
    function_id NUMBER NOT NULL
);

CREATE TABLE modules (
    id SERIAL PRIMARY KEY,
    key VARCHAR(255),
    description VARCHAR(255)
);

CREATE TABLE functions (
    id SERIAL PRIMARY KEY,
    key VARCHAR(255),
    description VARCHAR(255)
);