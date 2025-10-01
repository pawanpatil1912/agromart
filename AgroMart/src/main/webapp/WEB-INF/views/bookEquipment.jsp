<%@page import="com.pawan.model.Equipment"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
  <title>AgroMart - Equipment Booking</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <style>
    * {
      margin: 0;
      padding: 0;
      font-family: 'Poppins', sans-serif;
      box-sizing: border-box;
    }

    body {
      background-color: #f5f7fa;
      color: #333;
      padding: 20px;
    }

    .header {
      background-color: #2f7336;
      color: white;
      padding: 20px;
      margin-bottom: 30px;
      border-radius: 8px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .logout-btn {
      background-color: white;
      color: #2f7336;
      padding: 8px 15px;
      border-radius: 5px;
      text-decoration: none;
      font-weight: 500;
      transition: all 0.3s;
    }

    .logout-btn:hover {
      background-color: #e0e0e0;
    }

    .vendor-table {
      width: 100%;
      border-collapse: collapse;
      background-color: white;
      box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
      border-radius: 8px;
      overflow: hidden;
    }

    .vendor-table thead tr {
      background-color: #2f7336;
      color: white;
      text-align: left;
    }

    .vendor-table th, .vendor-table td {
      padding: 12px 15px;
    }

    .vendor-table input[type="text"] {
      padding: 5px;
      width: 120px;
      border-radius: 4px;
      border: 1px solid #ccc;
    }

    .vendor-table form {
      display: flex;
      align-items: center;
      gap: 5px;
    }

    .action-btn {
      background-color: #2f7336;
      color: white;
      padding: 6px 10px;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }

    .action-btn:hover {
      background-color: #24582b;
    }

    @media (max-width: 768px) {
      .vendor-table {
        display: block;
        overflow-x: auto;
      }

      .header {
        flex-direction: column;
        gap: 15px;
        text-align: center;
      }
    }
  </style>
</head>
<body>

  <div class="header">
    <h1><i class="fas fa-store"></i> Equipment Booking</h1>
    <a href="farmerDashboard1" class="logout-btn"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
  </div>

  <table class="vendor-table">
    <thead>
      <tr>
        <th>EqipId</th>
        <th>Vendor Name</th>
        <th>Vendor Contact</th>
        <th>Type Of Equipment</th>
        <th>Rent per day</th>
        <th>Booking Status</th>
        <th>Start Date</th>
        <th>End Date</th>
        <th>Action</th>
      </tr>
    </thead>
    <tbody>
      <%
        List<Equipment> allequipment = (List<Equipment>)request.getAttribute("allequipment");
        if (allequipment != null && !allequipment.isEmpty()) {
          for (Equipment c : allequipment) {
      %>
      <tr>
        <td><%= c.getEqipId() %></td>
        <td><%= c.getName() %></td>
        <td><%= c.getvContact() %></td>
        <td><%= c.getType() %></td>
        <td><%= c.getRentPerDay() %></td>
        <td><%= c.getBook() %></td>
        <td colspan="3">
          <form action="book1Equipment" method="post">
            <input type="hidden" name="eqipId" value="<%= c.getEqipId() %>">
            <input type="text" name="startDate" placeholder="Start Date (yyyy-mm-dd)" required>
            <input type="text" name="endDate" placeholder="End Date (yyyy-mm-dd)" required>
            <button type="submit" class="action-btn">Book</button>
          </form>
        </td>
      </tr>
      <%
          }
        }
      %>
    </tbody>
  </table>

</body>
</html>
