<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Electricity Bill Calculator</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<header>
    <h1>&#9889; Electricity Bill Calculator</h1>
    <p>Slab-based billing &mdash; calculate, store and review monthly electricity bills</p>
</header>

<nav>
    <a href="index.jsp" class="active">Calculate Bill</a>
    <a href="billHistory.jsp">Bill History</a>
</nav>

<div class="container">

    <div class="card">
        <h2>Enter Consumption Details</h2>
        <form action="calculateBill.jsp" method="post">
            <div class="form-grid">
                <div class="form-group full">
                    <label for="consumerName">Consumer Name</label>
                    <input type="text" id="consumerName" name="consumerName" placeholder="e.g. Rahul Sharma" required maxlength="100">
                </div>

                <div class="form-group">
                    <label for="billMonth">Billing Month</label>
                    <select id="billMonth" name="billMonth" required>
                        <option value="" disabled selected>Select month</option>
                        <option value="1">January</option>
                        <option value="2">February</option>
                        <option value="3">March</option>
                        <option value="4">April</option>
                        <option value="5">May</option>
                        <option value="6">June</option>
                        <option value="7">July</option>
                        <option value="8">August</option>
                        <option value="9">September</option>
                        <option value="10">October</option>
                        <option value="11">November</option>
                        <option value="12">December</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="billYear">Billing Year</label>
                    <input type="number" id="billYear" name="billYear" min="2000" max="2100" value="2026" required>
                </div>

                <div class="form-group full">
                    <label for="units">Units Consumed (kWh)</label>
                    <input type="number" id="units" name="units" min="0" step="1" placeholder="e.g. 180" required>
                </div>

                <div class="actions">
                    <button type="submit" class="btn">Calculate &amp; Save Bill</button>
                    <a href="billHistory.jsp" class="btn btn-secondary">View Bill History</a>
                </div>
            </div>
        </form>
    </div>

    <div class="card">
        <h2>Slab Rates</h2>
        <div class="table-wrap">
            <table class="slab-table">
                <thead>
                    <tr><th>Slab</th><th>Rate (Rs./unit)</th></tr>
                </thead>
                <tbody>
                    <tr><td>First 50 units</td><td>3.50</td></tr>
                    <tr><td>Next 100 units (51&ndash;150)</td><td>4.00</td></tr>
                    <tr><td>Next 100 units (151&ndash;250)</td><td>5.20</td></tr>
                    <tr><td>Above 250 units</td><td>6.50</td></tr>
                </tbody>
            </table>
        </div>
    </div>

</div>

<footer>Web Technology Assignment &mdash; JSP + MySQL Electricity Billing System</footer>

</body>
</html>
