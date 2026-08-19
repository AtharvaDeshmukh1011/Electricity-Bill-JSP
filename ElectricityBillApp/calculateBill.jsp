<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.Connection" %>
<%@ include file="/WEB-INF/jspf/dbconn.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bill Result - Electricity Bill Calculator</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<header>
    <h1>&#9889; Electricity Bill Calculator</h1>
    <p>Slab-based billing &mdash; calculate, store and review monthly electricity bills</p>
</header>

<nav>
    <a href="index.jsp">Calculate Bill</a>
    <a href="billHistory.jsp">Bill History</a>
</nav>

<div class="container">
<%
    String consumerName = request.getParameter("consumerName");
    String monthParam    = request.getParameter("billMonth");
    String yearParam     = request.getParameter("billYear");
    String unitsParam    = request.getParameter("units");

    String[] monthNames = {
        "", "January", "February", "March", "April", "May", "June",
        "July", "August", "September", "October", "November", "December"
    };

    String errorMessage = null;
    int monthNumber = 0, year = 0, units = 0;

    if (consumerName == null || consumerName.trim().isEmpty()
            || monthParam == null || monthParam.trim().isEmpty()
            || yearParam == null || yearParam.trim().isEmpty()
            || unitsParam == null || unitsParam.trim().isEmpty()) {
        errorMessage = "Please fill in all fields.";
    } else {
        try {
            monthNumber = Integer.parseInt(monthParam);
            year = Integer.parseInt(yearParam);
            units = Integer.parseInt(unitsParam);
            if (monthNumber < 1 || monthNumber > 12) {
                errorMessage = "Invalid month selected.";
            } else if (units < 0) {
                errorMessage = "Units consumed cannot be negative.";
            }
        } catch (NumberFormatException e) {
            errorMessage = "Year and units must be valid numbers.";
        }
    }

    if (errorMessage != null) {
%>
        <div class="card">
            <div class="error"><%= errorMessage %></div>
            <a href="index.jsp" class="btn">Back to Form</a>
        </div>
<%
    } else {
        // ---- Slab-wise calculation ----
        double slab1Units = 0, slab2Units = 0, slab3Units = 0, slab4Units = 0;
        double slab1Amt = 0, slab2Amt = 0, slab3Amt = 0, slab4Amt = 0;
        int remaining = units;

        slab1Units = Math.min(remaining, 50);
        slab1Amt = slab1Units * 3.50;
        remaining -= slab1Units;

        if (remaining > 0) {
            slab2Units = Math.min(remaining, 100);
            slab2Amt = slab2Units * 4.00;
            remaining -= slab2Units;
        }

        if (remaining > 0) {
            slab3Units = Math.min(remaining, 100);
            slab3Amt = slab3Units * 5.20;
            remaining -= slab3Units;
        }

        if (remaining > 0) {
            slab4Units = remaining;
            slab4Amt = slab4Units * 6.50;
        }

        double totalAmount = slab1Amt + slab2Amt + slab3Amt + slab4Amt;
        String monthName = monthNames[monthNumber];

        boolean saved = false;
        try (Connection con = getConnection()) {
            String sql = "INSERT INTO electricity_bills "
                    + "(consumer_name, bill_month, month_number, bill_year, units_consumed, bill_amount) "
                    + "VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, consumerName.trim());
            ps.setString(2, monthName);
            ps.setInt(3, monthNumber);
            ps.setInt(4, year);
            ps.setInt(5, units);
            ps.setDouble(6, totalAmount);
            ps.executeUpdate();
            ps.close();
            saved = true;
        } catch (Exception e) {
%>
        <div class="error">Could not save bill to database: <%= e.getMessage() %></div>
<%
        }
%>

    <div class="card">
        <h2>Bill Summary</h2>
        <p><strong>Consumer:</strong> <%= consumerName %> &nbsp;|&nbsp;
           <strong>Month:</strong> <%= monthName %> <%= year %> &nbsp;|&nbsp;
           <strong>Units Consumed:</strong> <%= units %> kWh</p>

        <div class="table-wrap">
            <table class="slab-table">
                <thead>
                    <tr><th>Slab</th><th>Units</th><th>Rate</th><th>Amount (Rs.)</th></tr>
                </thead>
                <tbody>
                    <tr><td>First 50 units</td><td><%= (int) slab1Units %></td><td>3.50</td><td><%= String.format("%.2f", slab1Amt) %></td></tr>
                    <tr><td>Next 100 units (51&ndash;150)</td><td><%= (int) slab2Units %></td><td>4.00</td><td><%= String.format("%.2f", slab2Amt) %></td></tr>
                    <tr><td>Next 100 units (151&ndash;250)</td><td><%= (int) slab3Units %></td><td>5.20</td><td><%= String.format("%.2f", slab3Amt) %></td></tr>
                    <tr><td>Above 250 units</td><td><%= (int) slab4Units %></td><td>6.50</td><td><%= String.format("%.2f", slab4Amt) %></td></tr>
                    <tr class="total-row"><td colspan="3">Total Bill Amount</td><td>Rs. <%= String.format("%.2f", totalAmount) %></td></tr>
                </tbody>
            </table>
        </div>

        <% if (saved) { %>
            <p style="color:#0f766e; font-weight:600; margin-top:1rem;">&#10003; Bill saved to database.</p>
        <% } %>

        <div class="actions" style="margin-top:1rem;">
            <a href="index.jsp" class="btn btn-secondary">Calculate Another Bill</a>
            <a href="billHistory.jsp" class="btn">View Bill History</a>
        </div>
    </div>
<%
    }
%>
</div>

<footer>Web Technology Assignment &mdash; JSP + MySQL Electricity Billing System</footer>

</body>
</html>
