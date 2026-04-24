# 🛒 E-commerce Order & Delivery Performance Analysis (MySQL)

## 📌 Project Overview

This project analyzes a real-world e-commerce dataset to evaluate **order trends, delivery performance, and operational efficiency** using SQL.

The goal is to transform raw transactional data into **actionable business insights** that can support decision-making in logistics, operations, and customer experience.

---

## 🎯 Objectives

* Analyze overall **order volume and growth trends**
* Evaluate **delivery performance (on-time vs late)**
* Measure **operational efficiency (approval & shipping time)**
* Identify **data limitations and business gaps**
* Provide **data-driven recommendations**

---

## 🛠 Tools & Technologies

* **Database:** MySQL
* **Language:** SQL
* **Functions Used:**

  * Aggregation (`COUNT`, `AVG`)
  * Date functions (`DATEDIFF`, `TIMESTAMPDIFF`, `DATE_FORMAT`)
  * Conditional logic (`CASE WHEN`)

---

## 🗂 Dataset

* Source: Brazilian Olist E-commerce Dataset
* Records: **99,441 orders**
* Key Fields:

  * Order timestamps (purchase, approval, delivery)
  * Order status
  * Estimated vs actual delivery dates

---

## 🔍 Key Analysis Performed

### 📊 Order Trends

* Total order volume
* Monthly order distribution
* Growth pattern analysis

### 🚚 Delivery Performance

* Average delivery time
* On-time vs late deliveries
* Late delivery percentage

### ⚙️ Process Efficiency

* Order approval time
* Shipping time to carrier

### 👤 Customer Behavior

* Repeat customer analysis
* Data limitation identification

---

## 📌 Key Insights

### 📦 Order Overview

* Total orders: **99,441**
* **97% of orders successfully delivered**
* Very low cancellation rate (~0.6%)

👉 Indicates a **highly reliable order fulfillment system**

---

### 📈 Order Trends

* Strong upward growth from **2017 to early 2018**
* Peak activity in **November 2017 (~7,544 orders)** and early 2018
* Sudden drop in late 2018 suggests:

  * Incomplete data OR
  * Dataset collection ending

---

### 🚚 Delivery Performance

* Average delivery time: **~12.5 days**
* On-time deliveries: **88,649**
* Late deliveries: **7,827**
* Late delivery rate: **~8.11%**

👉 Logistics performance is strong but has **optimization opportunities**

---

### ⚙️ Operational Efficiency

* Average approval time: **~10 hours**
* Shipping time to carrier: **~2.3 days**

👉 Indicates **efficient internal processing system**

---

### 👤 Customer Behavior (Critical Insight)

* Repeat customers: **0**

⚠ This is a **data limitation**, not a real-world behavior

**Reason:**

* Dataset uses **unique customer_id per order**
* Cannot track customer retention

👉 Important example of **data interpretation beyond raw numbers**

---

## 💡 Business Recommendations

* 🚚 Improve logistics processes to reduce **8% late deliveries**
* 📦 Maintain strong delivery success rate (already high)
* 📊 Investigate data inconsistency in late 2018
* 👤 Implement proper customer tracking for retention analysis

---

## ⚠️ Limitations

* Customer retention analysis is not possible due to dataset structure
* Late 2018 data appears incomplete
* Single-table analysis (no joins with customers/products)

---

## 📁 Project Structure

```
SQL-Ecommerce-Analysis/
│
├── dataset/
│   └── olist_orders_dataset.csv
│
├── sql/
│   └── order_management.sql
│
├── outputs/
│   └── screenshots/
│
└── README.md
```

---

## 🚀 Future Improvements

* Add **JOIN operations** with:

  * Customers dataset
  * Order items dataset
* Build **Power BI / Excel dashboard**
* Perform **customer segmentation analysis**
* Implement **advanced SQL (window functions, ranking)**

---

## 💼 Skills Demonstrated

* SQL for data analysis
* Data cleaning & validation
* KPI calculation
* Business insight generation
* Analytical thinking

---

## 📢 Author

**Mohammad Saiful Alam**
📊 Data Analytics Enthusiast | SQL | Data Science

---
