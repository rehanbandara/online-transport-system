<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title></title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">


</head>

<body style="background-color:#161819; color:white;">

   <!-- Navbar -->
<jsp:include page="navbar.jsp" />



  <!-- Main Content -->
   <main class="container py-5">
    <div class="card p-4 rounded shadow-lg" style="background-color:#161819; color:white;">
      <h4 class="mb-4 text-warning">Taxi Booking Records</h4>
      <div class="table-responsive">
        <table class="table table-bordered table-dark text-white text-center">
          <thead>
            <tr>
              <th>ID</th>
              <th>Start</th>
              <th>End</th>
              <th>Date</th>
              <th>Time</th>
              <th>Phone No</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>

                <c:forEach var="p" items="${passengers}">
					    <tr>
					        <td>${p.rideid}</td>
					        <td>${p.startdestination}</td>
					        <td>${p.enddestination}</td>
					        <td>${p.ride_date}</td>
					        <td>${p.ride_time}</td>
					        <td>${p.phonenumber}</td>
					        <td>
					            <a href="${pageContext.request.contextPath}/Updateride?rideid=${p.rideid}" class="btn btn-success btn-sm">Edit</a>
					            <a href="${pageContext.request.contextPath}/Deleteride?rideid=${p.rideid}" class="btn btn-danger btn-sm">Delete</a>
					        </td>
					    </tr>
					</c:forEach>

          </tbody>
        </table>
      </div>
    </div>
  </main>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
