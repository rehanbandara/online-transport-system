<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Dashboard - Create Account</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    body, html {
      height: 100%;
      margin: 0;
      font-family: Arial, sans-serif;
    }

    body {
      background: linear-gradient(135deg, black 50%, yellow 50%);
      background-size: cover;
      background-repeat: no-repeat;
    }

    .navbar {
      background-color: rgba(0, 0, 0, 0.9);
    }

    .navbar-brand, .nav-link {
      color: #ffd700 !important;
      font-weight: 500;
    }

    .nav-link:hover {
      color: white !important;
    }

    .dashboard-header {
      color: #ffd700;
      text-align: center;
      padding: 30px 0 10px;
      font-size: 2rem;
      font-weight: bold;
    }

    .card {
      background-color: rgba(0, 0, 0, 0.7);
      color: white;
      border: none;
    }

    label {
      color: #ffd700;
    }

    .form-control, .form-select {
      background-color: rgba(255, 255, 255, 0.9);
    }

    .form-check-label {
      color: white;
    }

    .btn-sm {
      margin-right: 5px;
    }
  </style>
</head>

<body>

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg">
    <div class="container-fluid">
      <button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>

      <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav ms-auto">
          <li class="nav-item"><a class="nav-link" href="../index.jsp">Home</a></li>
          <li class="nav-item"><a class="nav-link" href="./RideDashboard.jsp">Taxi Bookings</a></li>
          <li class="nav-item"><a class="nav-link" href="./PackageDashboard.jsp">Package Deliveries</a></li>
          <li class="nav-item"><a class="nav-link" href="./UsersdetailsDashboard.jsp">Users Details</a></li>
          <li class="nav-item"><a class="nav-link" href="./DriversdetailsDashboard.jsp">Drivers Details</a></li>
          <li class="nav-item"><a class="nav-link text-danger" href="logout.jsp">Logout</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Header -->
  <div class="dashboard-header">
    Online Transport System Dashboard
  </div>

  <!-- Main Content -->
  <main class="container py-5">
    <div class="card p-4 rounded shadow-lg">
      <h4 class="mb-4 text-warning">Create Account</h4>
      <form action="updateuser" method="post" onsubmit="return validatePasswords()">
        
        <div class="mb-3">
          <label for="nic" class="form-label">NIC</label>
          <input type="text" class="form-control" id="nic" name="nic" value="${param.nic }">
        </div>

        <div class="mb-3">
          <label for="dob" class="form-label">Date of Birth</label>
          <input type="date" class="form-control" id="dob" name="dob" value="${param.date_of_birth}">
        </div>

        <div class="mb-3">
          <label for="name" class="form-label">Full Name</label>
          <input type="text" class="form-control" id="name" name="name" value="${param.fname}">
        </div>

        <div class="mb-3">
          <label for="Email" class="form-label">Email</label>
          <input type="email" class="form-control" id="Email" name="Email" required value="${param.email}">
        </div>

        <div class="row mb-3">
          <div class="col-md-4">
            <label for="country" class="form-label">Country</label>
            <input type="text" class="form-control" id="country" name="country" value="Sri Lanka" readonly>
          </div>
          <div class="col-md-4">
            <label for="province" class="form-label">Province</label>
            <select class="form-select" id="province" name="province" required value="${param.province}">
              <option selected disabled value="">Choose...</option>
              <option>Central</option><option>Eastern</option><option>Northern</option>
              <option>Southern</option><option>Western</option><option>North Western</option>
              <option>North Central</option><option>Uva</option><option>Sabaragamuwa</option>
            </select>
          </div>
          <div class="col-md-4">
            <label for="district" class="form-label">District</label>
            <select class="form-select" id="district" name="district"  value="${param.district}" >
              <option selected disabled value="">Choose...</option>
              <option>Ampara</option><option>Anuradhapura</option><option>Badulla</option>
              <option>Batticaloa</option><option>Colombo</option><option>Galle</option>
              <option>Gampaha</option><option>Hambantota</option><option>Jaffna</option>
              <option>Kalutara</option><option>Kandy</option><option>Kegalle</option>
              <option>Kilinochchi</option><option>Kurunegala</option><option>Mannar</option>
              <option>Matale</option><option>Matara</option><option>Monaragala</option>
              <option>Mullaitivu</option><option>Nuwara Eliya</option><option>Polonnaruwa</option>
              <option>Puttalam</option><option>Ratnapura</option><option>Trincomalee</option>
              <option>Vavuniya</option>
            </select>
          </div>
        </div>

        <div class="row mb-3">
          <div class="col-md-4">
            <label for="house" class="form-label">House Number</label>
            <input type="text" class="form-control" id="house" name="house" value="${param.housenumber}"required>
          </div>
          <div class="col-md-8">
            <label for="street" class="form-label">Street</label>
            <input type="text" class="form-control" id="street" name="street" value="${param.street}"required>
          </div>
          <div class="col-md-8 mt-3">
            <label for="Hometown" class="form-label">Home Town</label>
            <input type="text" class="form-control" id="Hometown" name="Hometown" value="${param.hometown}"required>
          </div>
        </div>

        <div class="mb-3">
          <label for="phone" class="form-label">Phone Number</label>
          <div class="input-group">
            <span class="input-group-text">+94</span>
            <input type="tel" class="form-control" id="phone" name="phone" pattern="[0-9]{9}" placeholder="77XXXXXXX" value="${param.phonenumber}"required>
          </div>
        </div>

        <div class="mb-3">
          <label class="form-label d-block">Gender</label>
          <div class="form-check form-check-inline">
            <input class="form-check-input" type="radio" name="gender" id="male" value="Male" required>
            <label class="form-check-label" for="male">Male</label>
          </div>
          <div class="form-check form-check-inline">
            <input class="form-check-input" type="radio" name="gender" id="female" value="Female">
            <label class="form-check-label" for="female">Female</label>
          </div>
        </div>

        <div class="mb-3">
          <label for="Password" class="form-label">Password</label>
          <input type="password" class="form-control" id="Password" name="Password" required>
        </div>
        <input type="hidden" name="id" value="${param.id}">

        <div class="mb-3">
          <label for="RePassword" class="form-label">Re-enter Password</label>
          <input type="password" class="form-control" id="RePassword" name="RePassword" required>
          <div id="passwordError" class="text-danger mt-1" style="display: none;">Passwords do not match.</div>
        </div>

        <button type="submit" class="btn btn-warning text-dark fw-bold">update Account</button>
      </form>
   <script>
    function validatePasswords() {
      const pass = document.getElementById("Password").value;
      const rePass = document.getElementById("RePassword").value;
      const errorDiv = document.getElementById("passwordError");

      if (pass !== rePass) {
        errorDiv.style.display = "block";
        return false;
      }
      errorDiv.style.display = "none";
      return true;
    }
  </script>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
   
   
    </div>
  </main>

  
</body>
</html>
