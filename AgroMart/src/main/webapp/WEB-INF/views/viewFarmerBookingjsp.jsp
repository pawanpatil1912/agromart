<%@page import="com.pawan.model.Bookings"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
  <title>AgroMart - Available Equipment</title>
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
      min-height: 100vh;
      background: url('https://media.istockphoto.com/id/506164764/photo/tractor-spraying-soybean-field.jpg?s=612x612&w=0&k=20&c=h27yHr07QNSghYS20iwYBCGjZIa2HlXqrZDkM0ZsYEw=') no-repeat center center fixed;
      background-size: cover;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 20px;
    }

    .container {
      width: 100%;
      max-width: 1200px;
      background: rgba(255, 255, 255, 0.95);
      border-radius: 15px;
      box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
      padding: 30px;
      border-top: 5px solid #2f7336;
    }

    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 30px;
    }

    .header h1 {
      color: #2f7336;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .back-btn {
      padding: 8px 16px;
      background-color: #2f7336;
      color: white;
      text-decoration: none;
      border-radius: 8px;
      font-weight: 500;
      transition: all 0.3s;
    }

    .back-btn:hover {
      background-color: #24582b;
      transform: translateY(-2px);
    }

    .equipment-table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 20px;
    }

    .equipment-table th {
      background-color: #2f7336;
      color: white;
      padding: 12px 15px;
      text-align: left;
    }

    .equipment-table td {
      padding: 12px 15px;
      border-bottom: 1px solid #e0e0e0;
    }

    .equipment-table tr:nth-child(even) {
      background-color: rgba(47, 115, 54, 0.05);
    }

    .equipment-table tr:hover {
      background-color: rgba(47, 115, 54, 0.1);
    }

    .no-equipment {
      text-align: center;
      padding: 40px;
      color: #666;
    }

    .no-equipment i {
      font-size: 40px;
      color: #2f7336;
      margin-bottom: 15px;
    }

    .status-available {
      color: #2f7336;
      font-weight: 500;
    }

    .status-booked {
      color: #d9534f;
      font-weight: 500;
    }

    @media (max-width: 768px) {
      .container {
        padding: 20px;
      }
      
      .header {
        flex-direction: column;
        gap: 15px;
        align-items: flex-start;
      }
      
      .equipment-table {
        display: block;
        overflow-x: auto;
      }
    }
  </style>
</head>
<body>

  <div class="container">
    <div class="header">
      <h1><i class="fas fa-tractor"></i> Our Booking Equipment</h1>
      <a href="farmerDashboard1" class="back-btn"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
    </div>

    <table class="equipment-table">
      <thead>
        <tr>
          <th>Booking ID</th>
          <th>Address</th>
          <th>District</th>
          <th>Start Date</th>
          <th>End Date</th>
          <th>Farmer Contact</th>
          <th>Status</th>
        </tr>
      </thead>
      <tbody>
        <%
        List<Bookings> allfarmer = (List<Bookings>) request.getAttribute("allfarmer");
        boolean found = false;
        if (allfarmer != null && !allfarmer.isEmpty()) {
          for (Bookings c : allfarmer) {
            if (!"Booked".equalsIgnoreCase(c.getStatus())) {
              found = true;
        %>
        <tr>
          <td><%=c.getBookpId()%></td>
          <td><%=c.getAddress()%></td>
          <td><%=c.getDistrict()%></td>
          <td><%=c.getsDate()%></td>
          <td><%=c.geteDate()%></td>
          <td><%=c.getFcontact()%></td>
          <td class="status-available"><%=c.getStatus()%></td>
        </tr>
        <%
            }
          }
        }
        if (!found) {
        %>
        <tr>
          <td colspan="7" class="no-equipment">
            <i class="fas fa-info-circle"></i>
            <h3>No Available Equipment</h3>
            <p>All equipment is currently booked. Please check back later.</p>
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