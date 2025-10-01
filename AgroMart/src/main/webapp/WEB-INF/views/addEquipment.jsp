<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
  <title>AgroMart - Add Equipment</title>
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
    }

    .form-container {
      width: 100%;
      max-width: 500px;
      background: rgba(255, 255, 255, 0.95);
      padding: 40px;
      border-radius: 15px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
      border-top: 5px solid #2f7336;
    }

    .form-header {
      text-align: center;
      margin-bottom: 30px;
      color: #2f7336;
    }

    .form-header h1 {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      margin-bottom: 10px;
    }

    .form-group {
      margin-bottom: 20px;
    }

    .form-group label {
      display: block;
      margin-bottom: 8px;
      color: #2f7336;
      font-weight: 500;
    }

    .form-group input,
    .form-group select {
      width: 100%;
      padding: 12px 15px;
      border: 2px solid #e0e0e0;
      border-radius: 8px;
      font-size: 16px;
      transition: all 0.3s;
    }

    .form-group input:focus,
    .form-group select:focus {
      border-color: #2f7336;
      outline: none;
      box-shadow: 0 0 5px rgba(47, 115, 54, 0.3);
    }

    .btn-submit {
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

    .btn-submit:hover {
      background-color: #24582b;
      transform: translateY(-2px);
    }

    .back-link {
      display: block;
      text-align: center;
      margin-top: 20px;
      color: #666;
    }

    .back-link a {
      color: #2f7336;
      text-decoration: none;
      font-weight: 500;
    }

    .back-link a:hover {
      text-decoration: underline;
    }

    @media (max-width: 480px) {
      .form-container {
        padding: 30px 20px;
        margin: 20px;
      }
    }
  </style>
</head>
<body>

  <div class="form-container">
    <div class="form-header">
      <h1><i class="fas fa-tractor"></i> Add Equipment</h1>
      <p>Register new equipment to make it available for rental</p>
    </div>

    <form action="addEquipment" method="post">
      <div class="form-group">
        <label for="type"><i class="fas fa-cog"></i> Equipment Type</label>
        <input type="text" id="type" name="type" placeholder="e.g. Tractor, Harvester, Sprayer" required>
      </div>

      <div class="form-group">
        <label for="rentPerDay"><i class="fas fa-rupee-sign"></i> Rent Per Day (₹)</label>
        <input type="number" id="rentPerDay" name="rentPerDay" placeholder="Enter amount in rupees" min="1" required>
      </div>

      <button type="submit" class="btn-submit">
        <i class="fas fa-plus-circle"></i> Add Equipment
      </button>
    </form>

    <div class="back-link">
      <a href="vendorDashboard1"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
    </div>
  </div>

</body>
</html>