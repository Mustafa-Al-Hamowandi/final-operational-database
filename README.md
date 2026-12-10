# Order Management Database (Oracle SQL)

A relational database for a small product-ordering business, written in Oracle SQL. It tracks vendors, products, customers, staff, and orders, and includes stored procedures and views that answer common business questions.

Originally completed as an undergraduate database class project in spring 2023, then cleaned up and re-tested for this repository.

## What's in this project

- **6 tables** with primary and foreign key constraints
- **Sample data** (10 rows per table)
- **7 stored procedures** covering joins, `UNION`, subqueries, aggregation, `CASE`, and a transaction
- **2 views** for reporting

## Entity-relationship diagram
<img width="685" height="942" alt="Letter of Engagement ERD 2-1" src="https://github.com/user-attachments/assets/2d05fa9f-f954-49df-a163-80294a2becce" />


`OrderDetail` is an associative table linking orders to products. The orders table is named `Order1` because `ORDER` is a reserved word in SQL.

Tested on [Oracle FreeSQL](https://freesql.com), a free browser-based Oracle environment.

## How to run it

The whole project is a single script, `order_management_oracle.sql`. Run it from top to bottom.

### Option 1: Oracle FreeSQL (no installation)

1. Go to [freesql.com](https://freesql.com) and sign in with a free Oracle account. You must be signed in to create tables and procedures.
2. Paste the contents of the script and click **Run Script**.

### Option 2: Any Oracle database

Open the script in SQL Developer, SQLcl, SQL*Plus, or the SQL Developer extension for VS Code, connect to your schema, and run it as a script (not statement by statement).

### Re-running the script

The `DROP TABLE` statements at the top are commented out so the first run does not show errors. To reset the database and run again, uncomment them first.

## Tables

| Table | Description |
| `Vendor` | Vendors who supply products, with contact information |
| `Product` | Products, each linked to one vendor |
| `Customer` | Customers who place orders |
| `Staff` | Staff members assigned to orders |
| `Order1` | Orders, with shipping method, status, price, and quantity |
| `OrderDetail` | Links each order to the products on it |

## Stored procedures

| Procedure | SQL concept | What it does |
| `GetVendorbyProduct_sp` | `UNION` | Combines products from Texas vendors and California vendors, with each vendor's phone number |
| `GetStaffbyOrder_sp` | Subquery | Lists unprocessed orders and the staff assigned to them |
| `GetCustomerIDbyOrderID_sp` | Parameters, join | Returns the orders placed by a customer, given first and last name |
| `AddVendor_sp` | Transaction (`INSERT` + `COMMIT`) | Adds a new vendor to the database |
| `ProcessCustomerOrder_sp` | `GROUP BY` / `HAVING` | Counts orders per state and shows states with more than one |
| `MeetSalesGoal_sp` | `CASE` | Labels each order as `GOAL MET` or `Not Met` against a price target of 30 |
| `CustomerOrderState_sp` | `WHERE`, join | Lists customers who placed orders and live in Nebraska |


## Views

| View | What it shows |
| `OrderStatusReport_vw` | Orders with the status `Ready for Pickup` and the staff assigned to them |
| `ShippingMethod_vw` | Orders with the `Pickup` shipping method and the staff assigned to them |



## Sample output

Results from running each procedure and view against the sample data.

### GetVendorbyProduct_sp (UNION)

```sql
EXEC GetVendorbyProduct_sp;
```

```
PRODUCTID  VENDORID  PRODUCTNAME              PHONE
---------  --------  -----------------------  ------------
74         27        Pepper - Black, Crushed  713-358-0690
44         100       Jicama                   865-953-4457
75         5         Gatorade - Orange        916-944-2604
41         84        Butter - Salted          559-148-3723
```

### GetStaffbyOrder_sp (subquery)

```sql
EXEC GetStaffbyOrder_sp;
```

```
ORDERID  STAFFID  ORDERSTATUS
-------  -------  -------------
68       57       Not Processed
15       59       Not Processed
```

### GetCustomerIDbyOrderID_sp (parameters)

```sql
EXEC GetCustomerIDbyOrderID_sp('Sonnie', 'Ziehms');
```

```
CUSTOMERID  FIRSTNAME  LASTNAME  ORDERID
----------  ---------  --------  -------
12          Sonnie     Ziehms    68
```

### AddVendor_sp (transaction)

```sql
EXEC AddVendor_sp(91, '407-583-8006', '9 Sugar Parkway', 'Orlando', 'Florida', '32885');
```

```
PL/SQL procedure successfully completed.
```

### ProcessCustomerOrder_sp (GROUP BY / HAVING)

```sql
EXEC ProcessCustomerOrder_sp;
```

```
STATE         ORDERCOUNT
------------  ----------
California    2
Pennsylvania  2
Texas         2
```

### MeetSalesGoal_sp (CASE)

```sql
EXEC MeetSalesGoal_sp;
```

```
PRICE  IS_A_GOAL
-----  ---------
39.99  GOAL MET
39.99  GOAL MET
39.99  GOAL MET
59.99  GOAL MET
39.99  GOAL MET
39.99  GOAL MET
59.99  GOAL MET
59.99  GOAL MET
49.99  GOAL MET
29.99  Not Met
```

### CustomerOrderState_sp (WHERE)

```sql
EXEC CustomerOrderState_sp;
```

```
CUSTOMERID  ORDERID  STATE
----------  -------  --------
12          68       Nebraska
```

### OrderStatusReport_vw

```sql
SELECT OrderID, StaffID, OrderStatus FROM OrderStatusReport_vw;
```

```
ORDERID  STAFFID  ORDERSTATUS
-------  -------  ----------------
41       27       Ready for Pickup
2        7        Ready for Pickup
76       31       Ready for Pickup
```

### ShippingMethod_vw

```sql
SELECT OrderID, StaffID, ShippingMethod FROM ShippingMethod_vw;
```

```
ORDERID  STAFFID  SHIPPINGMETHOD
-------  -------  --------------
41       27       Pickup
2        7        Pickup
76       31       Pickup
```



## Notes

- All sample data is fictional.
- Author: Mustafa Al Hamowandi
