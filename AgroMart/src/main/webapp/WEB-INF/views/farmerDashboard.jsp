<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
  <title>Farmer Dashboard | AgroMart</title>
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

    .user-info {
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

    .quick-stats {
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

    .action-cards {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
      gap: 25px;
      margin-top: 30px;
    }

    .action-card {
      background-color: white;
      border-radius: 10px;
      padding: 25px;
      box-shadow: 0 4px 6px rgba(0,0,0,0.1);
      transition: transform 0.3s;
      border-top: 4px solid #2f7336;
    }

    .action-card:hover {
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

    @media (max-width: 768px) {
      .header {
        flex-direction: column;
        align-items: flex-start;
        gap: 15px;
      }
      
      .quick-stats, .action-cards {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>
  <div class="header">
    <h1><i class="fas fa-tractor"></i> AgroMart Farmer Dashboard</h1>
    <div class="user-info">
      <span>Welcome, Farmer</span>
      <a href="index1" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>
  </div>
  
  <div class="container">
    <h2 class="dashboard-title"><i class="fas fa-tachometer-alt"></i> Dashboard Overview</h2>
    
    <div class="quick-stats">
      <div class="stat-card">
        <div class="stat-label">Active Rentals</div>
        <div class="stat-value">3</div>
        <div class="stat-label">Equipment in use</div>
      </div>
      
      <div class="stat-card">
        <div class="stat-label">Upcoming</div>
        <div class="stat-value">2</div>
        <div class="stat-label">Scheduled rentals</div>
      </div>
      
      <div class="stat-card">
        <div class="stat-label">History</div>
        <div class="stat-value">12</div>
        <div class="stat-label">Past rentals</div>
      </div>
      
      <div class="stat-card">
        <div class="stat-label">Savings</div>
        <div class="stat-value">₹24,500</div>
        <div class="stat-label">This season</div>
      </div>
    </div>
    
    <div class="action-cards">
      <div class="action-card">
        <h3 class="card-title"><i class="fas fa-search card-icon"></i> Find Equipment</h3>
        <p>Browse and rent agricultural equipment from local vendors.</p>
        <a href="viewAllEquipment2" class="card-link">Book Equipment</a>
      </div>
      
      <div class="action-card">
        <h3 class="card-title"><i class="fas fa-calendar-check card-icon"></i> My Rentals</h3>
        <p>View your current and upcoming equipment rentals.</p>
        <a href="viewMyRental" class="card-link">View Rentals</a>
      </div>
      
      <div class="action-card">
        <h3 class="card-title"><i class="fas fa-history card-icon"></i> Rental History</h3>
        <p>Review your past equipment rentals and payments.</p>
        <a href="viewMyRental" class="card-link">View History</a>
      </div>
      
      <div class="action-card">
        <h3 class="card-title"><i class="fas fa-user-circle card-icon"></i> My Profile</h3>
        <p>Update your personal information and farm details.</p>
        <a href="profile" class="card-link">Edit Profile</a>
      </div>
      
      <div class="action-card">
        <h3 class="card-title"><i class="fas fa-question-circle card-icon"></i> Help Center</h3>
        <p>Get assistance with the platform or your rentals.</p>
        <a href="help" class="card-link">Get Help</a>
      </div>
    </div>
  </div>
</body>
</html>