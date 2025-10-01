<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
  <title>AgroMart - Admin Login</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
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
    }

    .login-container {
      width: 400px;
      background: rgba(255, 255, 255, 0.9);
      padding: 40px;
      border-radius: 20px;
      box-shadow: 0 0 20px rgba(0, 0, 0, 0.2);
      text-align: center;
    }

    .logo {
      color: #2f7336;
      margin-bottom: 30px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      font-size: 24px;
    }

    .logo i {
      font-size: 32px;
    }

    h1 {
      color: #2f7336;
      margin-bottom: 30px;
      font-size: 28px;
    }

    .form-group {
      margin-bottom: 20px;
      text-align: left;
    }

    .form-group label {
      display: block;
      margin-bottom: 8px;
      color: #2f7336;
      font-weight: 500;
    }

    .form-group input {
      width: 100%;
      padding: 12px 15px;
      border: 2px solid #ddd;
      border-radius: 8px;
      font-size: 16px;
      transition: all 0.3s;
    }

    .form-group input:focus {
      border-color: #2f7336;
      outline: none;
      box-shadow: 0 0 5px rgba(47, 115, 54, 0.5);
    }

    .btn {
      width: 100%;
      padding: 12px;
      background-color: #2f7336;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s;
      margin-top: 10px;
    }

    .btn:hover {
      background-color: #24582b;
      transform: translateY(-2px);
    }

    .footer {
      margin-top: 30px;
      color: #666;
      font-size: 14px;
    }

    .error-message {
      color: #d9534f;
      margin-top: 15px;
      font-size: 14px;
    }

    @media screen and (max-width: 480px) {
      .login-container {
        width: 90%;
        padding: 30px 20px;
      }
    }
  </style>
</head>
<body>
  <div class="login-container">
    <div class="logo">
      <i class="fas fa-tractor"></i>
      <span>AgroMart</span>
    </div>
    
    <h1>Admin Portal Login</h1>
    
    <% if(request.getAttribute("error") != null) { %>
      <div class="error-message">
        <%= request.getAttribute("error") %>
      </div>
    <% } %>
    
    <form action="adminLogin" method="post">
      <div class="form-group">
        <label for="email"><i class="fas fa-envelope"></i> Email Address</label>
        <input type="email" id="email" name="email" placeholder="admin@agromart.com" required>
      </div>
      
      <div class="form-group">
        <label for="password"><i class="fas fa-lock"></i> Password</label>
        <input type="password" id="password" name="password" placeholder="Enter your password" required>
      </div>
      
      <button type="submit" class="btn">Login <i class="fas fa-sign-in-alt"></i></button>
    </form>
    
    <div class="footer">
      <p>Restricted access to authorized personnel only</p>
      <p><i class="fas fa-shield-alt"></i> Secure Admin Portal</p>
    </div>
  </div>
</body>
</html>