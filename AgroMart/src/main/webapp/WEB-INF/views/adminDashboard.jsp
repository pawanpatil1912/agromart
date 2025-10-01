<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
  <title>AgroMart - Admin Dashboard</title>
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
    }
    
    .header {
      background-color: #2f7336;
      color: white;
      padding: 20px 30px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .header h1 {
      display: flex;
      align-items: center;
      gap: 10px;
      font-weight: 600;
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
      margin: 30px auto;
      padding: 0 20px;
    }
    
    .dashboard-title {
      color: #2f7336;
      margin-bottom: 30px;
      border-bottom: 2px solid #2f7336;
      padding-bottom: 10px;
      display: flex;
      align-items: center;
      gap: 10px;
    }
    
    .cards-container {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
      gap: 25px;
      margin-top: 30px;
    }
    
    .dashboard-card {
      background-color: white;
      border-radius: 10px;
      padding: 25px;
      box-shadow: 0 4px 6px rgba(0,0,0,0.1);
      transition: transform 0.3s;
      border-top: 4px solid #2f7336;
    }
    
    .dashboard-card:hover {
      transform: translateY(-5px);
    }
    
    .card-title {
      color: #2f7336;
      margin-bottom: 15px;
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 18px;
    }
    
    .card-icon {
      font-size: 24px;
    }
    
    .card-link {
      display: inline-block;
      margin-top: 15px;
      background-color: #2f7336;
      color: white;
      padding: 8px 15px;
      border-radius: 5px;
      text-decoration: none;
      transition: background-color 0.3s;
    }
    
    .card-link:hover {
      background-color: #24582b;
    }
    
    .stats-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
      gap: 20px;
      margin-bottom: 30px;
    }
    
    .stat-card {
      background-color: white;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
      text-align: center;
    }
    
    .stat-value {
      font-size: 28px;
      font-weight: 600;
      color: #2f7336;
      margin: 10px 0;
    }
    
    .stat-label {
      color: #666;
      font-size: 14px;
    }
    
    @media (max-width: 768px) {
      .cards-container {
        grid-template-columns: 1fr;
      }
      
      .stats-grid {
        grid-template-columns: repeat(2, 1fr);
      }
    }
  </style>
</head>
<body>
  <div class="header">
    <h1><i class="fas fa-tractor"></i> AgroMart Admin Dashboard</h1>
    <a href="index1" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a>
  </div>
  
  <div class="container">
    <h2 class="dashboard-title"><i class="fas fa-tachometer-alt"></i> Dashboard Overview</h2>
    
    <div class="stats-grid">
      <div class="stat-card">
        <div class="stat-label">Total Vendors</div>
        <div class="stat-value">1,248</div>
        <div class="stat-label">Registered</div>
      </div>
      
      <div class="stat-card">
        <div class="stat-label">Active Farmers</div>
        <div class="stat-value">5,763</div>
        <div class="stat-label">This Month</div>
      </div>
      
      <div class="stat-card">
        <div class="stat-label">Equipment</div>
        <div class="stat-value">3,892</div>
        <div class="stat-label">Available</div>
      </div>
      
      <div class="stat-card">
        <div class="stat-label">Transactions</div>
        <div class="stat-value">₹12.4M</div>
        <div class="stat-label">This Month</div>
      </div>
    </div>
    
    <div class="cards-container">
      <div class="dashboard-card">
        <h3 class="card-title"><i class="fas fa-store card-icon"></i> Vendor Management</h3>
        <p>Manage all vendor accounts, verify new vendors, and handle vendor-related operations.</p>
        <a href="vendorRegistration1" class="card-link">Add </a>
        <a href="viewAllVendor" class="card-link">View All</a>
      </div>
      
      <div class="dashboard-card">
        <h3 class="card-title"><i class="fas fa-user-tie card-icon"></i> Farmer Management</h3>
        <p>View and manage farmer accounts, resolve issues, and monitor farmer activity.</p>
        <a href="farmerRegistration" class="card-link">Add</a>
        <a href="viewAllfarmer1" class="card-link">View All</a>
      </div>
      
      <div class="dashboard-card">
        <h3 class="card-title"><i class="fas fa-tractor card-icon"></i> Equipment Listings</h3>
        <p>Review all equipment listings, verify details, and manage availability.</p>
        <a href="viewAllEquipment" class="card-link">View All</a>
      </div>
      
      <div class="dashboard-card">
        <h3 class="card-title"><i class="fas fa-chart-line card-icon"></i> Reports & Analytics</h3>
        <p>Generate reports, view platform analytics, and download business insights.</p>
        <a href="reports" class="card-link">View Reports</a>
      </div>
      
      <div class="dashboard-card">
        <h3 class="card-title"><i class="fas fa-cog card-icon"></i> System Settings</h3>
        <p>Configure platform settings, manage admin accounts, and set up notifications.</p>
        <a href="settings" class="card-link">System Settings</a>
      </div>
      
      <div class="dashboard-card">
        <h3 class="card-title"><i class="fas fa-headset card-icon"></i> Support Center</h3>
        <p>Manage customer support tickets and resolve user issues.</p>
        <a href="support" class="card-link">Support Center</a>
      </div>
    </div>
  </div>
</body>
</html>