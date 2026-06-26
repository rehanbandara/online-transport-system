<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Custom CSS -->
<style>
  .navbar-custom {
    background-color: #343a40; /* Dark background */
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); /* Subtle shadow */
  }

  .navbar-custom .nav-link {
    color: #ffffff;
    margin-right: 15px;
    transition: color 0.3s ease, background-color 0.3s ease;
  }

  .navbar-custom .nav-link:hover {
    color: #ffc107; /* Bootstrap warning color */
    background-color: rgba(255, 193, 7, 0.1);
    border-radius: 5px;
  }

  .navbar-custom .nav-link.text-danger:hover {
    background-color: rgba(220, 53, 69, 0.1);
  }

  .navbar-toggler {
    border: none;
  }
</style>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-custom">
  <div class="container-fluid">
    <a class="navbar-brand text-white" href="${pageContext.request.contextPath}/index.jsp">Yelo_Taxi</a>
    <button class="navbar-toggler bg-warning" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/index.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/Readride">Taxi Bookings</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/adminPackage">Package Deliveries</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/displaydetails.java">User Details</a></li>
        <li class="nav-item">
  		<form id="driverForm" action="${pageContext.request.contextPath}/Readedriver" method="post" style="display: none;"></form>
  			<a class="nav-link" href="#" onclick="document.getElementById('driverForm').submit(); return false;">Driver Details</a>
		</li>

        <li class="nav-item">
          <a href="<%= request.getContextPath() %>/DASHBOARD/loginUnified.jsp?action=logout" class="nav-link text-danger">Logout</a>
        </li>
      </ul>
    </div>
  </div>
</nav>
