<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
  <title>Success | AgroMart</title>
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

    .success-container {
      width: 100%;
      max-width: 500px;
      background: rgba(255, 255, 255, 0.95);
      padding: 40px;
      border-radius: 15px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
      text-align: center;
      border-top: 5px solid #2f7336;
    }

    .success-icon {
      color: #2f7336;
      font-size: 80px;
      margin-bottom: 20px;
      animation: bounce 1s;
    }

    h1 {
      color: #2f7336;
      margin-bottom: 15px;
      font-size: 28px;
    }

    p {
      color: #555;
      margin-bottom: 30px;
      line-height: 1.6;
    }

    .btn {
      display: inline-block;
      padding: 12px 30px;
      background-color: #2f7336;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      font-weight: 500;
      text-decoration: none;
      cursor: pointer;
      transition: all 0.3s;
      margin: 10px 5px;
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

    @keyframes bounce {
      0%, 20%, 50%, 80%, 100% {transform: translateY(0);}
      40% {transform: translateY(-20px);}
      60% {transform: translateY(-10px);}
    }

    @media (max-width: 480px) {
      .success-container {
        padding: 30px 20px;
      }
      
      .success-icon {
        font-size: 60px;
      }
      
      h1 {
        font-size: 24px;
      }
      
      .btn {
        display: block;
        width: 100%;
        margin: 10px 0;
      }
    }
  </style>
</head>
<body>
  <div class="success-container">
    <div class="success-icon">
      <i class="fas fa-check-circle"></i>
    </div>
    
    <h1>Registration Successful!</h1>
    
    <p>Thank you for joining AgroMart. Your farmer account has been created successfully. You can now login and start renting farm equipment.</p>
    
    <div class="btn-group">
      <a href="farmerLogin" class="btn">
        <i class="fas fa-sign-in-alt"></i> Login Now
      </a>
      <a href="index.html" class="btn btn-outline">
        <i class="fas fa-home"></i> Return Home
      </a>
    </div>
  </div>
</body>
</html>