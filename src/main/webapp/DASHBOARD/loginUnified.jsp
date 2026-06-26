<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true" %>
<%
    String action = request.getParameter("action");
    
    if ("process".equals(action)) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        if ("sliit".equals(username) && "123456".equals(password)) {
            session.setAttribute("user", username);
            response.sendRedirect("mainDashboard.jsp");
            return;
        } else {
            response.sendRedirect("loginUnified.jsp?error=true");
            return;
        }
    } else if ("logout".equals(action)) {
        session.invalidate();
        response.sendRedirect("../index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Login - TaxiGo</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background-color: #f8f9fa;
    }

    .login-container {
      max-width: 400px;
      margin: 80px auto;
      padding: 30px;
      background-color: #fff;
      border-radius: 16px;
      box-shadow: 0 0 12px rgba(0, 0, 0, 0.1);
    }

    .btn-yellow {
      background-color: #ffc107;
      border: none;
      color: #000;
    }

    .btn-yellow:hover {
      background-color: #e0a800;
    }
  </style>
</head>
<body>
  <!-- Navbar -->
  <jsp:include page="navbar.jsp" />

  <div class="container">
    <div class="login-container text-center">
      <h3 class="mb-4">Login to <strong>TaxiGo</strong></h3>

      <form action="loginUnified.jsp?action=process" method="post">
        <input type="text" class="form-control mb-3" name="username" placeholder="Username" required>
        <input type="password" class="form-control mb-3" name="password" placeholder="Password" required>

        <button type="submit" class="btn btn-yellow w-100">Login</button>

        <%
          String error = request.getParameter("error");
          if ("true".equals(error)) {
        %>
          <p class="text-danger mt-3">Invalid username or password!</p>
        <% } %>
      </form>
    </div>
  </div>

</body>
</html>
