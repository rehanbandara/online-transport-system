<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">



  <title>Login</title>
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
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .card {
      background-color: rgba(0, 0, 0, 0.8);
      color: white;
      border: none;
      width: 100%;
      max-width: 400px;
    }

    .form-label {
      color: #ffd700;
    }

    .form-control {
      background-color: rgba(255, 255, 255, 0.95);
    }

    .btn-warning {
      font-weight: bold;
    }

    .create-account-link {
      color: #ffd700;
      text-decoration: none;
      display: block;
      text-align: center;
      margin-top: 15px;
    }

    .create-account-link:hover {
      color: white;
    }
  </style>
</head>
<body>

<div class="card p-4 rounded shadow-lg">
  <h3 class="text-center text-warning mb-4">User Login</h3>
  <form action="login" method="post">
    <div class="mb-3">
      <label for="email" class="form-label">email</label>
      <input type="email" class="form-control" id="email" name="email" required>
    </div>

    <div class="mb-4">
      <label for="password" class="form-label">Password</label>
      <input type="password" class="form-control" id="password" name="password" required>
    </div>

    <button type="submit" class="btn btn-warning w-100" >Login</button>
  </form>

  <a href="createaccount.jsp" class="create-account-link">Create Account</a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
