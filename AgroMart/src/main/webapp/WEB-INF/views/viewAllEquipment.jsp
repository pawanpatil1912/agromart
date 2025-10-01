<%@page import="com.pawan.model.Equipment"%>
<%@page import="com.pawan.model.Vendor"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
  <title>AgroMart - Vendor Management</title>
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

    .header h1 {
      display: flex;
      align-items: center;
      gap: 10px;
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

    .container {
      max-width: 1200px;
      margin: 0 auto;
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

    .vendor-table th,
    .vendor-table td {
      padding: 12px 15px;
    }

    .vendor-table tbody tr {
      border-bottom: 1px solid #dddddd;
    }

    .vendor-table tbody tr:nth-of-type(even) {
      background-color: #f3f3f3;
    }

    .vendor-table tbody tr:last-of-type {
      border-bottom: 2px solid #2f7336;
    }

    .vendor-table tbody tr:hover {
      background-color: rgba(47, 115, 54, 0.1);
    }

    .action-btn {
      display: inline-block;
      padding: 6px 12px;
      background-color: #d9534f;
      color: white;
      border-radius: 4px;
      text-decoration: none;
      transition: all 0.3s;
    }

    .action-btn:hover {
      background-color: #c9302c;
      transform: translateY(-2px);
    }

    .add-vendor-btn {
      display: inline-block;
      margin-bottom: 20px;
      padding: 10px 20px;
      background-color: #2f7336;
      color: white;
      border-radius: 5px;
      text-decoration: none;
      transition: all 0.3s;
    }

    .add-vendor-btn:hover {
      background-color: #24582b;
    }

    .no-vendors {
      text-align: center;
      padding: 40px;
      color: #666;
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

  <div class="container">
    <div class="header">
      <h1><i class="fas fa-store"></i> Vendor Management</h1>
      <a href="adminDashboard1" class="logout-btn"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
    </div>

    <a href="vendorRegistration1" class="add-vendor-btn">
      <i class="fas fa-plus-circle"></i> Add New Vendor
    </a>

    <table class="vendor-table">
      <thead>
        <tr>
          <th>EqipId</th>
          <th>Vendor Name</th>
          <th>Vendor Contact</th>
          <th>Type Of Equipment</th>
          <th>Rent per day</th>
          <th>Booking</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <%
        List<Equipment> allequipment = (List<Equipment>)request.getAttribute("allequipment");
        if(allequipment != null && !allequipment.isEmpty()) {
          for(Equipment c : allequipment) {
        %>
        <tr>
          <td><%=c.getEqipId() %></td>
          <td><%=c.getName() %></td>
          <td><%=c.getvContact() %></td>
          <td><%=c.getType()%></td>
          <td><%=c.getRentPerDay()%></td>
          <td><%=c.getBook()%></td>
          <td>
            <a href="deleteEquipment?eqId=<%=c.getEqipId() %>" class="action-btn">
              <i class="fas fa-trash-alt"></i> Delete
            </a>
          </td>
        </tr>
        <%
          }
        } else {
        %>
        <tr>
          <td colspan="7" class="no-vendors">
            <i class="fas fa-info-circle" style="font-size: 24px;"></i>
            <h3>No Vendors Found</h3>
            <p>Add new vendors to get started</p>
          </td>
        </tr>
        <%
        }
        %>
      </tbody>
    </table>
  </div>

</body>
</html>