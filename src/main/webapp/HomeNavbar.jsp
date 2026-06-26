<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
<style>
.navbar {
  background-color: #000;
}

.navbar-brand, .nav-link {
  color: #FFD600 !important;
  font-weight: 600;
}



</style>

<nav class="navbar navbar-expand-lg">
  <div class="container">
    <a class="navbar-brand" href="#">Yelo_Taxi</a>
    <button class="navbar-toggler text-warning" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navMenu">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link active" href="./index.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="./Book_Ride.jsp">Book Ride</a></li>
        <li class="nav-item"><a class="nav-link" href="#">Contact</a></li>
        <li class="nav-item"><a class="nav-link" href="./driver_login.jsp">Driver account</a></li>
        <li class="nav-item"><a class="nav-link" href="./DASHBOARD/mainDashboard.jsp">Dashboard</a></li>
        <li class="nav-item"><a class="nav-link" href="landing.jsp">Logout</a></li>
      </ul>
    </div>
  </div>
</nav>
