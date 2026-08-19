<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ include file="/WEB-INF/jspf/dbconn.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bill History - Electricity Bill Calculator</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<header>
    <h1>&#9889; Electricity Bill Calculator</h1>
    <p>Slab-based billing &mdash; calculate, store and review monthly electricity bills</p>
</header>

<nav>
    <a href="index.jsp">Calculate Bill</a>
    <a href="billHistory.jsp" class="active">Bill History</a>
</nav>

<div class="container">
<%
    int recordCount = 0;
    double totalUnits = 0;
    double totalAmount = 0;
    String errorMessage = null;
%>
    <div class="card">
        <h2>Monthly Bill History</h2>
        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Consumer</th>
                        <th>Month</th>
                        <th>Year</th>
                        <th>Units</th>
                        <th>Amount (Rs.)</th>
                    </tr>
                </thead>
                <tbody>
<%
    try (Connection con = getConnection()) {
        String sql = "SELECT consumer_name, bill_month, bill_year, units_consumed, bill_amount "
                + "FROM electricity_bills "
                + "ORDER BY bill_year DESC, month_number DESC, bill_id DESC";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            recordCount++;
            double units = rs.getDouble("units_consumed");
            double amount = rs.getDouble("bill_amount");
            totalUnits += units;
            totalAmount += amount;
%>
                    <tr>
                        <td><%= rs.getString("consumer_name") %></td>
                        <td><%= rs.getString("bill_month") %></td>
                        <td><%= rs.getInt("bill_year") %></td>
                        <td><%= (int) units %></td>
                        <td>Rs. <%= String.format("%.2f", amount) %></td>
                    </tr>
<%
        }
        rs.close();
        ps.close();
    } catch (Exception e) {
        errorMessage = e.getMessage();
    }
%>
                </tbody>
            </table>
        </div>
<%
    if (errorMessage != null) {
%>
        <div class="error">Could not load bill history: <%= errorMessage %></div>
<%
    } else if (recordCount == 0) {
%>
        <p class="empty-state">No bills saved yet. <a href="index.jsp">Calculate your first bill</a>.</p>
<%
    }
%>
    </div>

<%
    if (recordCount > 0) {
%>
    <div class="summary">
        <div class="stat">
            <div class="value"><%= recordCount %></div>
            <div class="label">Bills Recorded</div>
        </div>
        <div class="stat">
            <div class="value"><%= (int) totalUnits %></div>
            <div class="label">Total Units Consumed</div>
        </div>
        <div class="stat">
            <div class="value">Rs. <%= String.format("%.2f", totalAmount) %></div>
            <div class="label">Total Amount Billed</div>
        </div>
    </div>
<%
    }
%>
</div>

<footer>Web Technology Assignment &mdash; JSP + MySQL Electricity Billing System</footer>

</body>
</html>
