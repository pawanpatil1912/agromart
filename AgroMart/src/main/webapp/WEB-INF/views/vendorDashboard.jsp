<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
  <title>Welcome Vendor | AgroMart</title>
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
      background: url('https://images.unsplash.com/photo-1500382017468-9049fed747ef?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
      background-size: cover;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 20px;
    }

    .welcome-container {
      width: 100%;
      max-width: 600px;
      background: rgba(255, 255, 255, 0.95);
      padding: 40px;
      border-radius: 15px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
      text-align: center;
      border-top: 5px solid #2f7336;
    }

    .logo {
      text-align: center;
      margin-bottom: 20px;
      color: #2f7336;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
    }

    .logo i {
      font-size: 40px;
    }

    .logo-text {
      font-size: 28px;
      font-weight: 600;
    }

    h1 {
      color: #2f7336;
      margin-bottom: 20px;
      font-size: 28px;
    }

    .welcome-message {
      color: #555;
      margin-bottom: 30px;
      line-height: 1.6;
      font-size: 16px;
    }

    .btn-container {
      display: flex;
      justify-content: center;
      gap: 15px;
      margin-top: 30px;
      flex-wrap: wrap;
    }

    .btn {
      padding: 12px 25px;
      background-color: #2f7336;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      font-weight: 500;
      text-decoration: none;
      cursor: pointer;
      transition: all 0.3s;
      min-width: 180px;
    }

    .btn:hover {
      background-color: #24582b;
      transform: translateY(-2px);
      box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    }

    .btn-outline {
      background-color: transparent;
      border: 2px solid #2f7336;
      color: #2f7336;
    }

    .btn-outline:hover {
      background-color: #f5f7fa;
    }

    .features {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 20px;
      margin: 30px 0;
    }

    .feature {
      background: rgba(47, 115, 54, 0.1);
      padding: 15px;
      border-radius: 8px;
      border-left: 3px solid #2f7336;
    }

    .feature i {
      color: #2f7336;
      font-size: 20px;
      margin-bottom: 10px;
    }

    @media (max-width: 480px) {
      .welcome-container {
        padding: 30px 20px;
      }
      
      .btn-container {
        flex-direction: column;
        gap: 10px;
      }
      
      .btn {
        width: 100%;
      }
    }
  </style>
</head>
<body>
  <div class="welcome-container">
    <div class="logo">
      <i class="fas fa-tractor"></i>
      <span class="logo-text">AgroMart</span>
    </div>
    
    <h1>Welcome Dear Vendor!</h1>
    
    <div class="welcome-message">
      <p>Thank you for joining AgroMart's vendor network. Together, we'll help farmers access quality equipment and grow their businesses.</p>
    </div>
    
    <div class="features">
      <div class="feature">
        <i class="fas fa-chart-line"></i>
        <h3>Grow Your Business</h3>
        <p>Reach thousands of farmers looking to rent equipment</p>
      </div>
      
      <div class="feature">
        <i class="fas fa-calendar-check"></i>
        <h3>Easy Scheduling</h3>
        <p>Manage your equipment availability with our simple tools</p>
      </div>
    </div>
    
    <div class="btn-container">
      <a href="index1" class="btn">
        <i class="fas fa-tachometer-alt"></i> Go to Dashboard
      </a>
      <a href="addEquipment1" class="btn btn-outline">
        <i class="fas fa-plus-circle"></i> Add Equipment
      </a>
      
      <a href="viewVendorEquipment" class="btn btn-outline">
        <i class="fas fa-plus-circle"></i> View Equipment
      </a>
    </div>
  </div>
</body>
</html>