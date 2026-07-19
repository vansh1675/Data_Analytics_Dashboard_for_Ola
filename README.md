# Ola Ride Analytics Dashboard 🚗📊

An interactive **Power BI dashboard** analyzing ride booking data for Ola, built to uncover trends in bookings, revenue, cancellations, and customer/driver ratings. Backend data preparation and analysis was done using **SQL** in MySQL Workbench.

---

## 📌 Project Overview

This project analyzes ride-hailing data to help stakeholders understand:
- Overall booking volume and success/failure rates
- Revenue trends across vehicle types and payment methods
- Root causes of ride cancellations (customer-side vs. driver-side)
- Customer and driver rating patterns

The goal is to simulate a real-world business intelligence use case — turning raw operational data into an actionable, decision-ready dashboard.

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| **MySQL Workbench** | Data cleaning, querying, and exploratory analysis |
| **Power BI Desktop** | Data modeling, DAX measures, and dashboard visualization |
| **DAX** | Custom measures (e.g., Cancellation Rate, Total Bookings) |

---

## 🗂️ Repository Structure

```
ola-ride-analytics-dashboard/
│
├── README.md
├── OlaDashboard.pbix          # Power BI dashboard file
├── sql/
│   └── queries.sql            # SQL queries used for analysis
├── screenshots/
│   ├── overall.png
│   ├── vehicle_type.png
│   ├── revenue.png
│   ├── cancellations.png
│   └── ratings.png
```

---

## 📊 Dashboard Pages

### 1. Overall
High-level summary of total bookings, revenue, and key KPIs at a glance.
<img width="1913" height="966" alt="image" src="https://github.com/user-attachments/assets/15985cca-3c0d-42c1-a672-e339233c04ba" />


### 2. Vehicle Type
Breakdown of bookings and revenue by vehicle category (e.g., Mini, Prime, Auto, Bike).
<img width="1907" height="971" alt="image" src="https://github.com/user-attachments/assets/08e349b3-9f79-482c-8e1a-21ef3c127a09" />


### 3. Revenue
Revenue trends over time, segmented by vehicle type and payment method.
<img width="1912" height="968" alt="image" src="https://github.com/user-attachments/assets/fa4adf11-0f14-4ddd-a710-f09363726c2d" />

### 4. Cancellations
![Cancellations Page](screenshots/cancellations.png)

- **Total Bookings:** 103.02K
- **Succeeded Bookings:** 63.97K
- **Canceled Bookings:** 28.93K
- **Cancellation Rate:** 28.08%

**Top cancellation reasons (by customer):**
- Driver is not moving towards pickup location
- Driver asked to cancel
- Change of plans
- AC not working
- Wrong address

**Top cancellation reasons (by driver):**
- Personal & car-related issues
- Customer-related issues
- Customer was coughing/sick
- More than permitted people in the ride
<img width="1917" height="973" alt="image" src="https://github.com/user-attachments/assets/6abc9fc4-2fb1-4a76-86e6-4432a1ee5796" />

### 5. Ratings
Customer and driver rating distribution to assess service quality trends.
<img width="1917" height="977" alt="image" src="https://github.com/user-attachments/assets/efdb3184-7dd4-44d9-aacd-9e45533497d0" />

---

## 🔍 Key Insights

- Nearly **1 in 3 bookings (28%)** end in cancellation, signaling a major area for operational improvement.
- **Driver-not-moving-towards-pickup** is the leading customer-reported cancellation reason, pointing to potential dispatch/routing inefficiencies.
- Vehicle type and payment method significantly influence revenue distribution.

---

## 🚀 How to Use

1. Clone or download this repository
2. Open `OlaDashboard.pbix` in [Power BI Desktop](https://powerbi.microsoft.com/desktop/)
3. Review `sql/queries.sql` to see the underlying data preparation logic

---

## 📬 Contact

Feel free to reach out if you have questions or feedback about this project.
