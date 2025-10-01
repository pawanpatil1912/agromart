<%@ page import="com.pawan.model.Equipment" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="ISO-8859-1">
  <title>AgroMart - Vendor Equipment</title>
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

    .add-equipment-btn {
      padding: 10px 20px;
      background-color: #2f7336;
      color: white;
      text-decoration: none;
      border-radius: 8px;
      font-weight: 500;
      transition: all 0.3s;
    }

    .add-equipment-btn:hover {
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
      padding: 15px;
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

    .action-btns {
      display: flex;
      gap: 8px;
      flex-wrap: wrap;
    }

    .btn {
      padding: 8px 12px;
      border-radius: 6px;
      font-size: 14px;
      text-decoration: none;
      transition: all 0.3s;
      display: inline-flex;
      align-items: center;
      gap: 5px;
    }

    .btn-approve {
      background-color: #2f7336;
      color: white;
    }

    .btn-reject {
      background-color: #f39c12;
      color: white;
    }

    .btn-delete {
      background-color: #e74c3c;
      color: white;
    }

    .btn:hover {
      opacity: 0.9;
      transform: translateY(-2px);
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
      
      .action-btns {
        flex-direction: column;
        gap: 5px;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <h1><i class="fas fa-tractor"></i> My Equipment List</h1>
      <a href="addEquipment" class="add-equipment-btn">
        <i class="fas fa-plus"></i> Add New Equipment
      </a>
    </div>

    <table class="equipment-table">
      <thead>
        <tr>
          <th>Equipment ID</th>
          <th>Name</th>
          <th>Type</th>
          <th>Rent/Day (₹)</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <%
        List<Equipment> allEquipment = (List<Equipment>) request.getAttribute("allEquipment");
        if (allEquipment != null && !allEquipment.isEmpty()) {
          boolean hasEquipment = false;
          for (Equipment e : allEquipment) {
            if ("yes".equalsIgnoreCase(e.getBook())) {
              hasEquipment = true;
        %>
        <tr>
          <td><%= e.getEqipId() %></td>
          <td><%= e.getName() %></td>
          <td><%= e.getType() %></td>
          <td>₹<%= e.getRentPerDay() %></td>
          <td>
            <div class="action-btns">
              <a href="approveEquipment?eqipId=<%= e.getEqipId() %>" class="btn btn-approve">
                <i class="fas fa-check"></i> Approve
              </a>
              <a href="rejectEquipment?eqipId=<%= e.getEqipId() %>" class="btn btn-reject">
                <i class="fas fa-times"></i> Reject
              </a>
              <a href="deleteEquipment?eqId=<%= e.getEqipId() %>" class="btn btn-delete">
                <i class="fas fa-trash"></i> Delete
              </a>
            </div>
          </td>
        </tr>
        <%
            }
          }
          if (!hasEquipment) {
        %>
        <tr>
          <td colspan="5" class="no-equipment">
            <i class="fas fa-info-circle"></i>
            <h3>No Equipment Available</h3>
            <p>You haven't added any equipment yet.</p>
          </td>
        </tr>
        <%
          }
        } else {
        %>
        <tr>
          <td colspan="5" class="no-equipment">
            <i class="fas fa-info-circle"></i>
            <h3>No Equipment Found</h3>
            <p>You haven't added any equipment yet.</p>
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