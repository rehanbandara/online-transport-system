<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%> 
<%
  String user = (String) session.getAttribute("user");
  if (user == null) {
      response.sendRedirect("loginUnified.jsp");
      return;
  }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Main Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background-color:#161819; color:white;">

  <!-- Navbar -->
  <jsp:include page="navbar.jsp" />

  <!-- Main Content -->
  <div class="container text-center mt-5">
    <h1>Welcome to Yelo_Taxi</h1>
    <p class="lead">You have successfully logged into the dashboard.</p>
    
    <img src="https://i.chzbgr.com/full/9649331712/h4A407AF2/sunglasses" alt="Taxi Dashboard" 
         class="img-fluid my-4" style="max-width: 400px;">
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
