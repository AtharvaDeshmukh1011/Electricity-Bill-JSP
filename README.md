# Electricity Bill Calculator (JSP + MySQL)

A responsive JSP web app that calculates electricity bills using slab-wise
rates, stores every calculated bill in MySQL, and lists all saved
month-by-month bills with their amounts.

## Slab rates

| Units            | Rate (Rs./unit) |
|-------------------|------------------|
| First 50          | 3.50             |
| Next 100 (51–150) | 4.00             |
| Next 100 (151–250)| 5.20             |
| Above 250         | 6.50             |

## Project layout

```
ElectricityBillApp/          <- source of the app (edit this)
  index.jsp                  <- input form (consumer, month, year, units)
  calculateBill.jsp          <- calculates the bill, saves it, shows breakdown
  billHistory.jsp            <- lists every saved bill (month + amount) with totals
  css/style.css               <- responsive styling
  WEB-INF/web.xml
  WEB-INF/jspf/dbconn.jspf   <- single place holding the DB URL/user/password
  WEB-INF/lib/mysql-connector-j-9.1.0.jar
  db/schema.sql               <- creates the database, table, and app DB user
```

## Database

One table, `electricity_bills`, holds every bill ever calculated (one row per
calculation), with a `bill_month` / `month_number` / `bill_year` column so the
history page can list and sum bills per month. Schema: `ElectricityBillApp/db/schema.sql`.

- Database: `electricity_billing`
- App DB user: `billapp` / `billapp123` (created by schema.sql)

## Current local setup (already running)

Since this machine had no Tomcat installed, a standalone MySQL 8.4 instance
and Apache Tomcat 10.1.57 were set up specifically for this project (not
Windows services, so they won't auto-start after a reboot):

- MySQL: data dir `C:\mysql-data`, port **3307**, `root` has no password
- Tomcat: `C:\mysql-data\apache-tomcat-10.1.57`, port **8080**
- App deployed as ROOT, i.e. **http://localhost:8080/**

### Before your demo (or after a reboot)

Just double-click **`start-all.bat`** in this folder. It starts MySQL, starts
Tomcat, and opens http://localhost:8080/ in your browser automatically —
two console windows will pop up (MySQL, Tomcat); leave them open during the
demo, close them when you're done.

(`start-mysql.bat` / `start-tomcat.bat` / `stop-tomcat.bat` are the same
steps split out individually, if you ever need to restart just one piece.)

### Demo script

1. History page already has 6 sample bills for "Rahul Sharma" (Mar–Jul 2026)
   and one for "Priya Iyer" preloaded, with running totals at the bottom —
   opens straight into a populated table so it doesn't look empty.
2. Go to **Calculate Bill**, enter a new consumer/month/units, submit — show
   the slab-by-slab breakdown and the "Bill saved to database" confirmation.
3. Click **Bill History** again — the new row is there and the totals updated.
4. Optional extra proof it's really MySQL and not just the webpage: open a
   terminal and run
   ```
   "C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe" -h 127.0.0.1 -P 3307 -u root electricity_billing -e "SELECT * FROM electricity_bills;"
   ```
   to show the raw table.

### After editing a .jsp/.css file

The live app runs from a **copy** under Tomcat's `webapps\ROOT`. After
editing files in `ElectricityBillApp\`, run `redeploy.bat` to sync your
changes, then just refresh the browser (JSPs recompile automatically).

## How it works

1. `index.jsp` — form for consumer name, billing month, year, and units consumed.
2. `calculateBill.jsp` — validates input, applies the slab formula, `INSERT`s
   the bill into `electricity_bills` via a `PreparedStatement`, and shows a
   slab-by-slab breakdown of the bill.
3. `billHistory.jsp` — runs a `SELECT ... ORDER BY bill_year, month_number`
   and renders every saved bill (consumer, month, year, units, amount) in a
   table, plus totals (bill count, total units, total amount billed).

## Verified

The app was deployed and smoke-tested end-to-end on this machine:
- 180 units → Rs. 731.00 (spans slabs 1–3) ✓
- 30 units → Rs. 105.00 (slab 1 only) ✓
- 300 units → Rs. 1420.00 (all 4 slabs) ✓
- History page correctly lists and sums all saved bills.

The original test rows were cleared and replaced with 6 realistic sample
bills (see Demo script above) so the history page looks populated for your
demo out of the box.
