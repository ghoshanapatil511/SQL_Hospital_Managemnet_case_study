<div align="center">

# 🏥 Hospital Appointments & Billing System

### Hospital Management · SQL Case Study 1

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white) ![Database](https://img.shields.io/badge/Database-hospital__appt__db-success?style=for-the-badge) ![Questions](https://img.shields.io/badge/Questions-10-orange?style=for-the-badge) ![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)

<br>

[![DDL](https://img.shields.io/badge/DDL-View-1f6feb?style=for-the-badge)](CS1_DDL.sql) [![DML](https://img.shields.io/badge/DML-View-2da44e?style=for-the-badge)](CS1_DML.sql) [![Queries](https://img.shields.io/badge/Queries-View-fb8500?style=for-the-badge)](CS1_Queries.sql)

[![Documentation](https://img.shields.io/badge/Documentation-Read-8250df?style=for-the-badge)](documentation.md) [![Screenshots](https://img.shields.io/badge/Screenshots-See-e5534b?style=for-the-badge)](screenshots)

</div>

---

## 🧾 Project Overview

This project is a **SQL case study on Hospital Management**. It designs a relational database for a multi-specialty hospital to manage departments, doctors, patients, appointments and billing. The project includes table creation (DDL), sample data (DML), 10 practical SQL queries with solutions, output screenshots and complete documentation.

| | |
|:--|:--|
| 🏥 **Domain** | Hospital Management |
| 📌 **Case Study** | 1 - Appointments & Billing |
| 🗄️ **Tables** | 5 |
| ❓ **SQL Questions** | 10 |

---

## 🛠️ Tools & Technologies

| Tool | Usage |
|:--|:--|
| **MySQL 8.0** | Relational database management system |
| **MySQL Workbench** | Writing and running SQL queries |
| **SQL** | DDL, DML and query writing |
| **Git & GitHub** | Version control and project submission |
| **Markdown** | Documentation and README |

---

## 📖 Introduction

Hospital Management is the domain in which a hospital runs its daily work: registering patients, managing doctors and departments, booking appointments and generating bills. A database stores all this data in an organized way, avoids duplicate records and helps the management prepare reports quickly.

---

## 🎯 Case Study Description & Business Requirements

- ✅ Store hospital **departments, doctors and patients**.
- ✅ Record **appointments** with a status: Scheduled, Completed or Cancelled.
- ✅ Generate **one bill for every completed appointment** with payment status and mode.
- ✅ Prepare reports on **doctor workload, revenue, pending payments and repeat patients**.

---

## 🗂️ Database Schema

| 📋 Table | 🔑 Primary Key | 🔗 Foreign Key | 📝 Description |
|:--|:--|:--|:--|
| `departments` | dept_id | - | Hospital departments |
| `doctors` | doctor_id | dept_id → departments | Doctor details and salary |
| `patients` | patient_id | - | Patient details |
| `appointments` | appt_id | patient_id → patients, doctor_id → doctors | Bookings and status |
| `bills` | bill_id | appt_id → appointments | Billing and payment |

### 🔗 Relationships

- One department has **many** doctors (1 : N).
- One doctor can have **many** appointments (1 : N).
- One patient can have **many** appointments (1 : N).
- One completed appointment has **one** bill (1 : 1).

### 📊 Sample Data

| Table | Records |
|:--|:--:|
| departments | 4 |
| doctors | 6 |
| patients | 10 |
| appointments | 15 |
| bills | 10 |

---

## 📈 Business Insights

Insights drawn from the sample data of this database:

- 💰 **Revenue:** Paid bills bring in **₹9,350**, while **₹5,300** is still pending (about **36%** of the total billed amount of ₹14,650).
- ⏳ **Pending payments:** 3 bills are pending, so the hospital should follow up on them.
- 👨‍⚕️ **Doctor workload:** 4 doctors (Cardiology, Orthopedics, Pediatrics and General Medicine) handled **2 completed appointments each**, which shows a balanced workload.
- 🔁 **Repeat patients:** **6 out of 10** patients booked more than one appointment, showing good patient return rate.
- ❌ **Cancellations:** 2 of 15 appointments (**about 13%**) were cancelled.
- 👤 **Inactive patient:** 1 registered patient has never booked an appointment.
- 💳 **Payment modes:** UPI is the most used mode (3 bills), followed by Card and Cash (2 each).

> These figures come from the sample data and may change if you edit the records.

---

## 📁 Repository Files

| 📄 File | 🎯 Purpose |
|:--|:--|
| [`CS1_DDL.sql`](CS1_DDL.sql) | **Data Definition Language**: CREATE, ALTER, DROP |
| [`CS1_DML.sql`](CS1_DML.sql) | **Data Manipulation Language**: INSERT, UPDATE, DELETE |
| [`CS1_Queries.sql`](CS1_Queries.sql) | **10 SQL practical questions** with solutions |
| [`documentation.md`](documentation.md) | Complete documentation of this case study |
| [`screenshots/`](screenshots) | Output screenshots of all queries |

---

## 🗃️ Project Structure

```
Hospital-Appointments-Billing-SQL/
│
├── README.md              → Project overview (this file)
├── CS1_DDL.sql            → CREATE, ALTER, DROP commands
├── CS1_DML.sql            → INSERT, UPDATE, DELETE commands
├── CS1_Queries.sql        → 10 SQL practical questions
├── documentation.md       → Complete documentation
│
└── screenshots/           → Query output screenshots
    ├── q1.png
    ├── q2.png
    └── ... q10.png
```

---

## ❓ 10 SQL Practical Questions

| # | Question |
|:--:|:--|
| **Q1** | Display all patients who live in Pimpri. |
| **Q2** | Show every doctor along with the name of his/her department. |
| **Q3** | Count the number of appointments for each status. |
| **Q4** | List doctors with the number of COMPLETED appointments (highest first). |
| **Q5** | Calculate the total revenue (consultation + medicine) from PAID bills. |
| **Q6** | Find patients who have never booked an appointment. |
| **Q7** | Find the highest-paid doctor in each department. |
| **Q8** | Show patients having PENDING bills along with the amount due. |
| **Q9** | List all upcoming SCHEDULED appointments with patient and doctor names. |
| **Q10** | Find patients who have visited (booked) more than one appointment. |

---

## 🧠 SQL Concepts Covered

`CREATE` · `ALTER` · `DROP` · `INSERT` · `UPDATE` · `DELETE` · `WHERE` · `JOIN` · `LEFT JOIN` · `GROUP BY` · `HAVING` · `ORDER BY` · `COUNT` · `SUM` · `MAX` · Subqueries · `PRIMARY KEY` · `FOREIGN KEY` · `CHECK` · `UNIQUE` · `ENUM`

---

## ▶️ How to Run

1. 🖥️ Open **MySQL Workbench** and connect to your local instance.
2. 🏗️ Run **`CS1_DDL.sql`** to create the database and tables.
3. 📥 Run **`CS1_DML.sql`** to insert the sample records.
4. 🔍 Run **`CS1_Queries.sql`** and execute each query one by one (`Ctrl + Enter`).

> ⚠️ Always run the files in this order: **DDL → DML → Queries**.

---

## 🏁 Conclusion

This case study covered database creation with constraints, data insertion, and ten queries using joins, grouping and subqueries. The database helps the hospital track appointments, doctor workload, revenue and pending payments easily.

---

## 👩‍💻 Author

| | |
|:--|:--|
| **Name** | Ghoshana Nitin Patil |
| **Roll No** | <roll no> |
| **Class** | <class / division> |
| **GitHub** | [ghoshanapatil511](https://github.com/ghoshanapatil511) |
| **Submission Date** | 15 December 2026 |

---

<div align="center">

⭐ **Thank you for visiting this repository!** ⭐

Made with ❤️ by **Ghoshana Nitin Patil**

</div>
