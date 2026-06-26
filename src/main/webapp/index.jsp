<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Home</title>
  
  
  
  <jsp:include page="HomeNavbar.jsp" />
  
  
  <style>
  body {
  font-family: 'Poppins', sans-serif;
  margin: 0;
  padding: 0;
  background-color: #f9f9f9;
}

.hero {
  background: url('app_advertice_banner.jpeg') center/cover no-repeat;
  height: 60vh;
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  text-align: center;
  padding: 2rem;
}

.hero h1 {
  font-size: 3rem;
  font-weight: 700;
}

.actions {
  background-color: #fff;
  padding: 2rem 1rem;
  text-align: center;
}

.btn-yellow {
  background-color: #FFD600;
  color: #000;
  font-weight: 600;
  border-radius: 50px;
  padding: 12px 30px;
  margin: 0.5rem;
  text-decoration: none;
  display: inline-block;
}

.btn-yellow:hover {
  background-color: #e6c200;
}

.section {
  padding: 4rem 1rem;
}

.section h2 {
  font-weight: 700;
  margin-bottom: 1rem;
}

.trusted, .footer {
  background-color: #000;
  color: #FFD600;
}

.footer {
  text-align: center;
  padding: 1rem 0;
}

.review-card {
  background: #fff;
  box-shadow: 0 0 10px rgba(0,0,0,0.1);
  padding: 1.5rem;
  border-radius: 10px;
  text-align: center;
}

.stars {
  color: #FFD700;
  font-size: 1.2rem;
}
  
  </style>
</head>
<body>

  <!-- HERO -->
  <div class="hero">
    <div>
      <h1>Ride Easy. Ride Smart. Ride TaxiGo.</h1>
    </div>
  </div>

  <!-- ACTIONS -->
  <div class="actions">
    <a href="./Book_Ride.jsp" class="btn-yellow">🚖 Book a Taxi</a>
    <a href="./packagedeliveryForm.jsp" class="btn-yellow">📦 Package Delivery</a>
  </div>

  <!-- ABOUT SECTION -->
  <section class="section text-center">
    <div class="container">
      <h2>Services With A Wide Range Of Cars</h2>
      <p class="mb-4">Find the perfect ride for a stress‑free journey, whether for city travel or long distance.</p>
      <a href="#" class="btn-yellow">About More</a>
    </div>
  </section>

  <!-- TRUSTED SECTION -->
  <section class="trusted section">
    <div class="container d-md-flex align-items-center justify-content-between">
      <img src="banner (3).jpeg" alt="Trusted Services" class="img-fluid rounded mb-3 mb-md-0" style="max-width: 400px;">
      <div class="ms-md-4">
        <h2>We Provide Trusted Cab Services</h2>
        <p>Enjoy 24/7 service, reliable vehicles, and great customer support.</p>
        <ul class="list-unstyled">
          <li>✔️ Online Booking</li>
          <li>✔️ 24/7 Support</li>
        </ul>
        <a href="./Ride_Book.jsp" class="btn-yellow">Book Now</a>
      </div>
    </div>
  </section>

  <!-- REVIEWS -->
  <section class="section">
    <div class="container text-center">
      <h2>What Our Clients Say</h2>
      <div class="row justify-content-center mt-4">
        <div class="col-md-4">
          <div class="review-card">
            <h5>Ralph Edwards</h5>
            <small>Software Tester</small>
            <p class="mt-3">“Consectetur adipiscing integer nunc viverra laoreet est…”</p>
            <div class="stars">★★★★☆</div>
          </div>
        </div>
        <div class="col-md-4">
          <div class="review-card">
            <h5>Jane Doe</h5>
            <small>Graphic Designer</small>
            <p class="mt-3">“Amazing service! Fast and reliable. Highly recommend!”</p>
            <div class="stars">★★★★★</div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- FOOTER -->
  <footer class="footer">
    &copy; 2025 TaxiGo. All rights reserved.
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
