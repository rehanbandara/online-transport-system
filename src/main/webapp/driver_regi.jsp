<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Driver Registration Form</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Poppins', sans-serif;
      background-color: #121212;
      margin: 0;
      padding: 0;
    }

    .container {
      background-color: #1e1e1e;
      max-width: 500px;
      margin: 50px auto;
      padding: 30px 40px;
      border-radius: 12px;
      box-shadow: 0 0 15px rgba(255, 255, 255, 0.05);
      color: #fff;
    }

    h2 {
      text-align: center;
      color: #f4d03f;
      margin-bottom: 30px;
    }

    label {
      display: block;
      margin-bottom: 8px;
      font-weight: 500;
      color: #e0e0e0;
    }

    input[type="text"],
    input[type="email"],
    input[type="tel"],
    input[type="date"],
    select {
      width: 100%;
      padding: 10px 12px;
      margin-bottom: 20px;
      border: none;
      border-radius: 8px;
      background-color: #2c2c2c;
      color: #fff;
      font-size: 15px;
    }

    input::placeholder {
      color: #999;
    }

    button {
      width: 100%;
      padding: 12px;
      background-color: #f4d03f;
      color: #000;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      font-weight: bold;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    button:hover {
      background-color: #d4b207;
    }

    select {
      appearance: none;
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <jsp:include page="HomeNavbar.jsp" />

  <div class="container">
    <h2>Driver Registration Form</h2>
    <form action="Createdriver" method="POST">
      <label for="fullname">Full Name</label>
      <input type="text" id="fullname" name="fullname" placeholder="Enter full name" required>

      <label for="license">License Number</label>
      <input type="text" id="license" name="license" placeholder="Enter license number" required>

      <label for="dob">Date of Birth</label>
      <input type="date" id="dob" name="dob" required>

      <label for="phone">Phone Number</label>
      <input type="tel" id="phone" name="phone" pattern="[0-9]{10}" placeholder="e.g., 9876543210" required>

      <label for="email">Email</label>
      <input type="email" id="email" name="email" placeholder="Enter your email" required>

      <label for="vehicle">Vehicle Type</label>
      <select id="vehicle" name="vehicle" required>
        <option value="" disabled selected>Select vehicle type</option>
        <option value="car">Car</option>
        <option value="motorcycle">Motorcycle</option>
        <option value="tuk">Tuk</option>
        <option value="van">Van</option>
      </select>

      <label for="vehicleNumber">Vehicle Number</label>
      <input type="text" id="vehicleNumber" name="vehicleNumber" placeholder="Enter vehicle number" required>

      <button type="submit">Register</button>
    </form>
  </div>

</body>
</html>
