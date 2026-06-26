<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Completed Orders</title>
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
      flex-direction: column;
      padding: 40px 0;
    }

    .card {
      background-color: rgba(0, 0, 0, 0.85);
      color: white;
      border: none;
      width: 90%;
      max-width: 1000px;
    }

    .table td {
      background-color: rgba(255, 255, 255, 0.95);
      color: black;
    }

    .table th {
      background-color: black;
      color: #ffd700;
    }

    h4 {
      color: #ffd700;
    }

    .btn-danger {
      font-weight: bold;
    }
  </style>
</head>
<body>

  <!-- Orders Table -->
  <h4 class="mb-4">Completed Orders</h4>

  <div class="card p-4 rounded shadow-lg">
    <table class="table table-bordered table-hover">
      <thead class="table-dark">
        <tr>
          <th scope="col">Date</th>
          <th scope="col">Order No</th>
          <th scope="col">Driver Number</th>
          <th scope="col">Status</th>
          <th scope="col">Actions</th>
        </tr>
      </thead>
      <tbody>
       <c:forEach var="user" items="#">
       <tr>
       	<td>$[user.Date]</td>
       	<td>$[user.orderNo]</td>
       	<td>$[user.drivernumber]</td>
       	<td></td>
       	<td></td>
       	 
       </tr>
      </tbody>
      </c:forEach>
    </table>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
