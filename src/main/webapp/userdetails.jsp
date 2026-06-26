<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Dashboard - USER DETAILS</title>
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
      background-color: rgba(0, 0, 0, 0.8);
      color: white;
      border: none;
    }

    label {
      color: #ffd700;
    }

    .form-control-plaintext {
      color: white;
      font-weight: 500;
    }

    .btn-warning {
      font-weight: bold;
    }

    .btn-danger {
      font-weight: bold;
    }

    .btn-group-custom {
      display: flex;
      justify-content: center;
      gap: 20px;
      margin-top: 30px;
    }

    @media (max-width: 576px) {
      .btn-group-custom {
        flex-direction: column;
        gap: 10px;
      }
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
<div class="dashboard-header">Online Transport System Dashboard</div>

<!-- Main Content -->
<main class="container py-5">
  <div class="card p-4 rounded shadow-lg">
    <h4 class="mb-4 text-warning text-center">User Account Details</h4>

    <c:set var="user0" value="${Userlg}" />

    <div class="row mb-3">
      <div class="col-md-6">
        <label class="form-label">NIC</label>
        <p class="form-control-plaintext">${user0.nic}</p>
      </div>
      <div class="col-md-6">
        <label class="form-label">Date of Birth</label>
        <p class="form-control-plaintext">${user0.date_of_birth}</p>
      </div>
    </div>

    <div class="mb-3">
      <label class="form-label">Full Name</label>
      <p class="form-control-plaintext">${user0.fname}</p>
    </div>

    <div class="mb-3">
      <label class="form-label">Email</label>
      <p class="form-control-plaintext">${user0.email}</p>
    </div>

    <div class="row mb-3">
      <div class="col-md-4">
        <label class="form-label">Country</label>
        <p class="form-control-plaintext">${user0.country}</p>
      </div>
      <div class="col-md-4">
        <label class="form-label">Province</label>
        <p class="form-control-plaintext">${user0.province}</p>
      </div>
      <div class="col-md-4">
        <label class="form-label">District</label>
        <p class="form-control-plaintext">${user0.district}</p>
      </div>
    </div>

    <div class="mb-3">
      <label class="form-label">Address</label>
      <p class="form-control-plaintext">${user0.housenumber}, ${user0.street}, ${user0.hometown}</p>
    </div>

    <div class="row mb-3">
      <div class="col-md-6">
        <label class="form-label">Phone Number</label>
        <p class="form-control-plaintext">+94 ${user0.phonenumber}</p>
      </div>
      <div class="col-md-6">
        <label class="form-label">Gender</label>
        <p class="form-control-plaintext">${user0.gender}</p>
      </div>
    </div>

    <!-- Button Group -->
    <div class="btn-group-custom">
      <form action="updateuser.jsp" method="post">
      <input type="hidden" name="name" value="${user0.email}">
      
	      <input type="hidden" name="nic" value="${user0.nic}">
	<input type="hidden" name="date_of_birth" value="${user0.date_of_birth}">
	<input type="hidden" name="fname" value="${user0.fname}">
	
	<input type="hidden" name="country" value="${user0.country}">
	<input type="hidden" name="province" value="${user0.province}">
	<input type="hidden" name="district" value="${user0.district}">
	<input type="hidden" name="housenumber" value="${user0.housenumber}">
	<input type="hidden" name="street" value="${user0.street}">
	<input type="hidden" name="hometown" value="${user0.hometown}">
	<input type="hidden" name="phonenumber" value="${user0.phonenumber}">
	<input type="hidden" name="gender" value="${user0.gender}">
	<input type="hidden" name="id" value="${user0.id}">
      
        <button type="submit" class="btn btn-warning px-4" value="update">Update Account</button>
      </form>
      <form action="deleteuser" method="post" onsubmit="return confirm('Are you sure you want to delete your account?');">
        <input type="hidden" name="id" value="${user0.id}" />
        <button type="submit" class="btn btn-danger px-4">Delete Account</button>
      </form>
    </div>

  </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
