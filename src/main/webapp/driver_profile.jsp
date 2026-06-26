<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>  

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Driver Registration Form</title>
  <style>
    body {
      margin: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: url('https://images.unsplash.com/photo-1519999482648-25049ddd37b1?auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
      background-size: cover;
      display: flex;
      align-items: center;
      justify-content: center;
      height: 100vh;
      padding: 20px;
    }

    .container {
      background-color: rgba(0, 0, 0, 0.8);
      backdrop-filter: blur(5px);
      padding: 30px;
      border-radius: 15px;
      max-width: 500px;
      width: 100%;
      box-shadow: 0 8px 16px rgba(255, 255, 255, 0.1);
      color: #f5f5f5;
    }

    h2 {
      text-align: center;
      color: #ffcc00;
      margin-bottom: 25px;
    }

    label {
      display: block;
      margin-bottom: 6px;
      font-weight: 500;
    }

    input[type="text"],
    input[type="email"],
    input[type="tel"],
    input[type="date"],
    select {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: none;
      border-radius: 8px;
      background-color: #333;
      color: #fff;
      font-size: 14px;
    }

    input::placeholder {
      color: #aaa;
    }

    .btn {
      width: 100%;
      padding: 12px;
      margin-top: 10px;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      font-weight: bold;
      cursor: pointer;
      transition: all 0.3s ease;
    }

    .btn-update {
      background-color: #ffc107;
      color: #000;
    }

    .btn-update:hover {
      background-color: #e0a800;
    }

    .btn-delete {
      background-color: #dc3545;
      color: #fff;
    }

    .btn-delete:hover {
      background-color: #c82333;
    }

    form {
      margin-bottom: 15px;
    }
  </style>
</head>
<body>

  <div class="container">
    <h2>Driver Profile</h2>

    <c:set var="dr" value="${driver}" />

    <label for="fullname">Full Name</label>
    <input type="text" id="fullname" name="fullname" value="${dr.fullname}">

    <label for="license">License Number</label>
    <input type="text" id="license" name="license" value="${dr.license}">

    <label for="dob">Date of Birth</label>
    <input type="date" id="dob" name="dob" value="${dr.dob}">

    <label for="phone">Phone Number</label>
    <input type="tel" id="phone" name="phone" required pattern="[0-9]{10}" value="${dr.phone}" placeholder="e.g., 9876543210">

    <label for="email">Email</label>
    <input type="email" id="email" name="email" value="${dr.email}">

    <label for="vehicle">Vehicle Type</label>
    <select id="vehicle" name="vehicle">
      <option value="car" ${dr.vehicle == 'car' ? 'selected' : ''}>Car</option>
      <option value="motorcycle" ${dr.vehicle == 'motorcycle' ? 'selected' : ''}>Motorcycle</option>
      <option value="tuk" ${dr.vehicle == 'tuk' ? 'selected' : ''}>Tuk</option>
      <option value="van" ${dr.vehicle == 'van' ? 'selected' : ''}>Van</option>
    </select>

    <label for="vehicleNumber">Vehicle Number</label>
    <input type="text" id="vehicleNumber" name="vehicleNumber" value="${dr.vehicleNumber}">

    <!-- Update Form -->
    <form action="update_DriverProfile.jsp" method="post">
      <input type="hidden" name="fullname" value="${dr.fullname}">
      <input type="hidden" name="license" value="${dr.license}">
      <input type="hidden" name="dob" value="${dr.dob}">
      <input type="hidden" name="phone" value="${dr.phone}">
      <input type="hidden" name="email" value="${dr.email}">
      <input type="hidden" name="vehicle" value="${dr.vehicle}">
      <input type="hidden" name="vehicleNumber" value="${dr.vehicleNumber}">
      <button type="submit" class="btn btn-update">Update</button>
    </form>

    <!-- Delete Form -->
    <form action="Delete_driverProfile" method="post">
      <input type="hidden" name="fullname" value="${dr.fullname}">
      <button type="submit" class="btn btn-delete">Delete</button>
    </form>
  </div>

</body>
</html>
