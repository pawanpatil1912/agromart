<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
  <title>AgroMart - Farmer Login</title>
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

    .login-container {
      width: 100%;
      max-width: 450px;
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

    h1 {
      text-align: center;
      color: #2f7336;
      margin-bottom: 30px;
      font-size: 22px;
      font-weight: 500;
    }

    .form-group {
      margin-bottom: 20px;
      position: relative;
    }

    .form-group label {
      display: block;
      margin-bottom: 8px;
      color: #2f7336;
      font-weight: 500;
    }

    .form-group input {
      width: 100%;
      padding: 12px 15px 12px 40px;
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

    .form-group i {
      position: absolute;
      left: 15px;
      top: 40px;
      color: #2f7336;
    }

    .btn {
      width: 100%;
      padding: 12px;
      background-color: #2f7336;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      font-weight: 500;
      cursor: pointer;
      transition: all 0.3s;
      margin-top: 10px;
    }

    .btn:hover {
      background-color: #24582b;
      transform: translateY(-2px);
    }

    .register-link {
      text-align: center;
      margin-top: 20px;
      color: #666;
    }

    .register-link a {
      color: #2f7336;
      text-decoration: none;
      font-weight: 500;
      transition: all 0.3s;
    }

    .register-link a:hover {
      text-decoration: underline;
    }

    .error-message {
      color: #d9534f;
      text-align: center;
      margin-bottom: 20px;
      font-size: 14px;
    }

    @media (max-width: 480px) {
      .login-container {
        padding: 30px 20px;
      }
      
      .logo-text {
        font-size: 20px;
      }
    }
  </style>
</head>
<body>
  <div class="login-container">
    <div class="logo">
      <i class="fas fa-tractor"></i>
      <span class="logo-text">AgroMart</span>
    </div>
    
    <h1>Farmer Login</h1>
    
    <% if(request.getAttribute("error") != null) { %>
      <div class="error-message">
        <i class="fas fa-exclamation-circle"></i> <%= request.getAttribute("error") %>
      </div>
    <% } %>
    
    <form action="farmerLogin" method="get">
      <div class="form-group">
        <label for="contact">Mobile Number</label>
        <i class="fas fa-mobile-alt"></i>
        <input type="text" id="contact" name="contact" placeholder="Enter your mobile number" required>
      </div>
      
      <div class="form-group">
        <label for="password">Password</label>
        <i class="fas fa-lock"></i>
        <input type="password" id="password" name="password" placeholder="Enter your password" required>
      </div>
      
      <button type="submit" class="btn">Login <i class="fas fa-sign-in-alt"></i></button>
    </form>
    
    <div class="register-link">
      New to AgroMart? <a href="farmerRegistration">Create an account</a>
    </div>
  </div>
</body>
</html>