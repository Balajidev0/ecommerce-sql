# 🛒 E-commerce Database (MySQL)

This project contains a simple **e-commerce database** built in MySQL.  
It includes tables for **customers, orders, products, and order_items**.  
You can use it for practice, assignments, or as a base for small projects.

---

## 📂 Files
- `ecommerce.sql` → SQL script to create the database, tables, sample data, and queries.
- `README.md` → Documentation for setup and usage.

---

## 🚀 Setup Instructions

1. Clone the repository:
   ```bash
   git clone https://github.com/Balajidev0/ecommerce-sql.git
   cd ecommerce-sql
   ```

2. Import the SQL file into MySQL:
   ```bash
   mysql -u your_username -p < ecommerce.sql
   ```

3. Switch to the database:
   ```sql
   USE ecommerce;
   ```

---

## 🗄️ Database Schema

### Customers
| Column   | Type         | Description                 |
|----------|--------------|-----------------------------|
| id       | INT (PK)     | Unique customer ID          |
| name     | VARCHAR(100) | Customer name               |
| email    | VARCHAR(100) | Customer email (unique)     |
| address  | VARCHAR(255) | Customer address            |

### Orders
| Column       | Type          | Description                           |
|--------------|---------------|---------------------------------------|
| id           | INT (PK)      | Unique order ID                       |
| customer_id  | INT (FK)      | References customers.id               |
| order_date   | DATE          | Date order was placed                 |
| total_amount | DECIMAL(10,2) | Total order value                     |

### Products
| Column     | Type          | Description           |
|------------|---------------|-----------------------|
| id         | INT (PK)      | Unique product ID     |
| name       | VARCHAR(100)  | Product name          |
| price      | DECIMAL(10,2) | Product price         |
| description| TEXT          | Product description   |
| discount   | DECIMAL(5,2)  | Discount percentage   |

### Order Items
| Column    | Type     | Description                         |
|-----------|----------|-------------------------------------|
| id        | INT (PK) | Unique order item ID                |
| order_id  | INT (FK) | References orders.id                |
| product_id| INT (FK) | References products.id              |
| quantity  | INT      | Quantity of product in the order    |

---

## 📊 Sample Queries

- Customers who ordered in the last 30 days
- Total spent per customer
- Update product prices
- Top 3 most expensive products
- Customers who ordered *Product A*
- Join customers and orders
- Orders with amount > 150
- Average order total

See the `ecommerce.sql` file for full query examples.

---

## ✨ Author
- **Your Name**  
- GitHub: [Balaji](https://github.com/Balajidev0)
