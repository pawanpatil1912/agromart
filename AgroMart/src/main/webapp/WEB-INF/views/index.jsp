<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>AgroMart - Farm Equipment Rental</title>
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
      background: url('https://media.istockphoto.com/id/506164764/photo/tractor-spraying-soybean-field.jpg?s=612x612&w=0&k=20&c=h27yHr07QNSghYS20iwYBCGjZIa2HlXqrZDkM0ZsYEw=') no-repeat center center fixed;
      background-size: cover;
      display: flex;
      flex-direction: column;
    }

    header {
      background: rgba(0, 0, 0, 0.6);
      color: #ffffff;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 20px 30px;
      position: relative;
      z-index: 10;
    }

    header h2 {
      font-size: 24px;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .header-buttons a {
      margin-left: 15px;
      padding: 8px 16px;
      background: #ffffff;
      color: #2f7336;
      text-decoration: none;
      border-radius: 8px;
      font-weight: 600;
      transition: all 0.3s ease;
      cursor: pointer;
    }

    .header-buttons a:hover {
      background: #2f7336;
      color: white;
      transform: translateY(-2px);
    }

    .floating-images {
      display: flex;
      justify-content: center;
      gap: 20px;
      padding: 20px;
      background: rgba(255, 255, 255, 0.8);
      margin: 20px;
      border-radius: 10px;
      animation: float 6s ease-in-out infinite;
    }

    @keyframes float {
      0% { transform: translateY(0px); }
      50% { transform: translateY(-10px); }
      100% { transform: translateY(0px); }
    }

    .floating-images i {
      font-size: 40px;
      color: #2f7336;
      background: white;
      padding: 15px;
      border-radius: 50%;
      box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
    }

    .benefits-section {
      background: rgba(255, 255, 255, 0.9);
      padding: 40px;
      margin: 30px;
      border-radius: 10px;
      box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
    }

    .benefits-section h2 {
      color: #2f7336;
      text-align: center;
      margin-bottom: 30px;
      font-size: 28px;
    }

    .benefits-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
      gap: 20px;
    }

    .benefit-card {
      background: white;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
      transition: transform 0.3s ease;
    }

    .benefit-card:hover {
      transform: translateY(-5px);
    }

    .benefit-card h3 {
      color: #2f7336;
      margin-bottom: 10px;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .benefit-card i {
      color: #4CAF50;
      font-size: 20px;
    }

    footer {
      background: rgba(0, 0, 0, 0.8);
      color: white;
      padding: 30px;
      text-align: center;
      margin-top: auto;
    }

    .footer-content {
      max-width: 1200px;
      margin: 0 auto;
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 30px;
      text-align: left;
    }

    .footer-column h3 {
      color: #4CAF50;
      margin-bottom: 15px;
      font-size: 18px;
    }

    .footer-column p, .footer-column a {
      color: #ddd;
      margin-bottom: 10px;
      display: block;
      text-decoration: none;
      transition: color 0.3s;
    }

    .footer-column a:hover {
      color: #4CAF50;
    }

    .social-icons {
      display: flex;
      gap: 15px;
      margin-top: 15px;
    }

    .social-icons a {
      color: white;
      font-size: 20px;
      transition: color 0.3s;
    }

    .social-icons a:hover {
      color: #4CAF50;
    }

    .copyright {
      margin-top: 30px;
      padding-top: 20px;
      border-top: 1px solid #444;
      font-size: 14px;
    }
  </style>
</head>
<body>
  <header>
    <h2><i class="fas fa-tractor"></i> AgroMart</h2>
    <div class="header-buttons">
      <a  href="adminLogin"><i class="fas fa-user-shield"></i> Admin</a>
      <a  href="farmerLogin1"><i class="fas fa-user-tie"></i> Farmer</a>
      <a  href="vendorLogin1"><i class="fas fa-store"></i> Vendor</a>
    </div>
  </header>

  <div class="floating-images">
    <i class="fas fa-tractor"></i>
    <i class="fas fa-seedling"></i>
    <i class="fas fa-tools"></i>
    <i class="fas fa-truck"></i>
    <i class="fas fa-water"></i>
  </div>

  <div class="benefits-section">
    <h2>How AgroMart Helps Farmers</h2>
    <div class="benefits-grid">
      <div class="benefit-card">
        <h3><i class="fas fa-money-bill-wave"></i> Affordable Equipment</h3>
        <p>Rent high-quality farm machinery at a fraction of purchase costs, saving you capital for other farming needs.</p>
      </div>
      <div class="benefit-card">
        <h3><i class="fas fa-clock"></i> Time-Saving</h3>
        <p>Access equipment when you need it, reducing downtime during critical farming seasons.</p>
      </div>
      <div class="benefit-card">
        <h3><i class="fas fa-tools"></i> Modern Technology</h3>
        <p>Use the latest agricultural equipment without the burden of ownership and maintenance costs.</p>
      </div>
      <div class="benefit-card">
        <h3><i class="fas fa-calendar-alt"></i> Seasonal Flexibility</h3>
        <p>Rent equipment only when needed, perfect for seasonal operations and special projects.</p>
      </div>
      <div class="benefit-card">
        <h3><i class="fas fa-truck"></i> Convenient Delivery</h3>
        <p>Many rentals include delivery and pickup options, saving you transportation hassles.</p>
      </div>
      <div class="benefit-card">
        <h3><i class="fas fa-users"></i> Community Support</h3>
        <p>Connect with local equipment owners and fellow farmers through our trusted network.</p>
      </div>
    </div>
  </div>

  <footer>
    <div class="footer-content">
      <div class="footer-column">
        <h3>About AgroMart</h3>
        <p>AgroMart is a farm equipment rental platform connecting farmers with equipment owners, making modern farming tools accessible to all.</p>
        <div class="social-icons">
          <a href="#"><i class="fab fa-facebook"></i></a>
          <a href="#"><i class="fab fa-twitter"></i></a>
          <a href="#"><i class="fab fa-instagram"></i></a>
          <a href="#"><i class="fab fa-linkedin"></i></a>
        </div>
      </div>
      <div class="footer-column">
        <h3>Quick Links</h3>
        <a href="#">Home</a>
        <a href="#">Equipment Catalog</a>
        <a href="#">How It Works</a>
        <a href="#">Pricing</a>
        <a href="#">Contact Us</a>
      </div>
      <div class="footer-column">
        <h3>Contact Info</h3>
        <p><i class="fas fa-map-marker-alt"></i> 123 Farm Road, Agricultural Zone</p>
        <p><i class="fas fa-phone"></i> +1 (555) 123-4567</p>
        <p><i class="fas fa-envelope"></i> info@agromart.com</p>
      </div>
    </div>
    <div class="copyright">
      <p>&copy; 2023 AgroMart. All Rights Reserved.</p>
    </div>
  </footer>

  <script>
    function showLoginModal(role) {
      alert(role + ' login modal would open here.');
    }
  </script>
</body>
</html>