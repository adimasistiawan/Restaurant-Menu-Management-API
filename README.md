# Restaurant Menu Management API


## 🚀 Tech Stack

* Ruby on Rails
* MySQL
* Kaminari (Pagination)

---

## 🛠️ Setup Instructions

### 1. Clone Repository

```bash
git clone <your-repo-url>
cd <project-folder>
```

---

### 2. Install Dependencies

```bash
bundle install
```

---

### 3. Setup Environment Variables

Create `.env` file:

```env
DB_HOST=127.0.0.1
DB_USERNAME=root
DB_PASSWORD=password
DB_NAME=hungryhub_development
DB_PORT=3306
```

---

### 4. Setup Database

```bash
rails db:create db:migrate db:seed
```

---

### 6. Run Server

```bash
rails s
```

Server will run at:

```
http://localhost:3000
```


---

## Features

### ✅ Pagination

```
GET /restaurants?page=1&per_page=10
```

### ✅ Search Restaurants

```
GET /restaurants?search=warung
```

### ✅ Filter Menu Items by Category

```
GET /restaurants/:id/menu_items?category=main
```

---

## Validation & Error Handling

The API returns structured error messages:

```json
{
  "errors": {
    "name": ["Name is required"],
    "price": ["Price must be greater than or equal to 0"]
  }
}
```

---

## 📕 API Documentation

#### GET /restaurants
List all restaurants (with pagination & search)

Query params:
- page (optional)
- per_page (optional)
- search (optional)

Response:

```
{
  "data": [...],
  "meta": {
    "current_page": 1,
    "total_pages": 2,
    "total_count": 10
  }
}
```
----
#### POST /restaurants

Create a restaurant

Request:

```
{
    "name": "Warung Makan",
    "address": "Jakarta",
    "phone": "08123",
    "opening_hours": "08:00 - 22:00"
}
```
---
#### GET /restaurants/:id
Get restaurant detail (includes menu items)

---
#### PUT /restaurants/:id
Update restaurant

---

#### DELETE /restaurants/:id
Delete restaurant

---

#### GET /restaurants/:id/menu_items
List menu items

Query params:
- page (optional)
- category (optional)
- per_page (optional)
- search (optional)

---

#### POST /restaurants/:id/menu_items

Create menu item

Request:
```
{
    "name": "Nasi Goreng",
    "description": "Nasi goreng spesial",
    "price": 25000,
    "category": "main",
    "is_available": true
}
```

---

#### PUT /menu_items/:id

Update menu item

---

#### DELETE /menu_items/:id

Delete menu item

---

## 🌱 Seed Data

The project includes seed data:

* 2 restaurants
* Each has 5 menu items

Run:

```bash
rails db:seed
```

---

## 🧠 Design Decisions

* Used RESTful conventions for API design
* Structured error responses for better frontend integration
* Pagination implemented using Kaminari
  

## 🌐 Live API

Base URL:
https://restaurant-menu-management-api-production-75ac.up.railway.app/

