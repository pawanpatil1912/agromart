<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
  <title>AgroMart - Farmer Registration</title>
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

    .registration-container {
      width: 100%;
      max-width: 600px;
      background: rgba(255, 255, 255, 0.95);
      padding: 40px;
      border-radius: 15px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
      border-top: 5px solid #2f7336;
    }

    .logo {
      text-align: center;
      margin-bottom: 30px;
      color: #2f7336;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
    }

    .logo i {
      font-size: 32px;
    }

    .logo-text {
      font-size: 24px;
      font-weight: 600;
    }

    h2 {
      text-align: center;
      color: #2f7336;
      margin-bottom: 30px;
      font-size: 22px;
      font-weight: 500;
    }

    .form-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 20px;
    }

    .form-group {
      margin-bottom: 20px;
    }

    .form-group.full-width {
      grid-column: span 2;
    }

    .form-group label {
      display: block;
      margin-bottom: 8px;
      color: #2f7336;
      font-weight: 500;
      font-size: 14px;
    }

    .form-group input {
      width: 100%;
      padding: 12px 15px;
      border: 2px solid #e0e0e0;
      border-radius: 8px;
      font-size: 15px;
      transition: all 0.3s;
    }

    .form-group input:focus {
      border-color: #2f7336;
      outline: none;
      box-shadow: 0 0 5px rgba(47, 115, 54, 0.3);
    }

    .btn-container {
      grid-column: span 2;
      text-align: center;
      margin-top: 20px;
    }

    .btn {
      padding: 12px 30px;
      background-color: #2f7336;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      font-weight: 500;
      cursor: pointer;
      transition: all 0.3s;
      min-width: 200px;
    }

    .btn:hover {
      background-color: #24582b;
      transform: translateY(-2px);
    }

    .login-link {
      text-align: center;
      margin-top: 20px;
      color: #666;
      grid-column: span 2;
    }

    .login-link a {
      color: #2f7336;
      text-decoration: none;
      font-weight: 500;
      transition: all 0.3s;
    }

    .login-link a:hover {
      text-decoration: underline;
    }

    .error-message {
      color: #d9534f;
      text-align: center;
      margin-bottom: 20px;
      font-size: 14px;
      grid-column: span 2;
    }

    @media (max-width: 768px) {
      .form-grid {
        grid-template-columns: 1fr;
      }
      
      .form-group.full-width, 
      .btn-container,
      .login-link {
        grid-column: span 1;
      }
      
      .registration-container {
        padding: 30px 20px;
      }
    }
  </style>
</head>
<body>
  <div class="registration-container">
    <div class="logo">
      <i class="fas fa-tractor"></i>
      <span class="logo-text">AgroMart</span>
    </div>
    
    <h2>Farmer Registration Form</h2>
    
    <% if(request.getAttribute("error") != null) { %>
      <div class="error-message">
        <i class="fas fa-exclamation-circle"></i> <%= request.getAttribute("error") %>
      </div>
    <% } %>
    
    <form action="farmerRegistration" method="post">
      <div class="form-grid">
        <div class="form-group">
          <label for="contact">Mobile Number</label>
          <input type="text" id="contact" name="contact" placeholder="Enter mobile number" required>
        </div>
        
        <div class="form-group">
          <label for="accHolder">Farmer Name</label>
          <input type="text" id="accHolder" name="name" placeholder="Enter full name" required>
        </div>
        
        <div class="form-group full-width">
          <label for="address">Address</label>
          <input type="text" id="address" name="address" placeholder="Enter complete address" required>
        </div>
        
        <div class="form-group">
          <label for="village">Village</label>
          <input type="text" id="village" name="village" placeholder="Enter village name" required>
        </div>
        
        <div class="form-group">
          <label for="taluka">Taluka</label>
          <input type="text" id="taluka" name="taluka" placeholder="Enter taluka" required>
        </div>
        
        <div class="form-group">
          <label for="district">District</label>
          <input type="text" id="district" name="district" placeholder="Enter district" required>
        </div>
        
        <div class="form-group full-width">
          <label for="password">Password</label>
          <input type="password" id="password" name="password" placeholder="Create a strong password" required>
        </div>
        
        <div class="btn-container">
          <button type="submit" class="btn">
            <i class="fas fa-user-plus"></i> Register Farmer
          </button>
        </div>
        
        <div class="login-link">
          Already have an account? <a href="farmerLogin1">Login here</a>
        </div>
      </div>
    </form>
  </div>
</body>
</html>