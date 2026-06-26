<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Driver Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #121212;
            color: #EAEAEA;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #FFBB33;
            margin-bottom: 20px;
        }

        .container {
            max-width: 900px;
            margin: auto;
            color:yellow;
        }

        .table {
            background-color: #1E1E1E;
            box-shadow: 0 0 15px rgba(255, 187, 51, 0.3);
        }

        .table thead {
            background-color: #FFBB33;
            color: #121212;
        }

        .table tbody tr:nth-child(even) {
            background-color: #282828;
        }

        .btn-update {
            background-color: #28a745; 
            color: white;
            transition: transform 0.2s;
        }

        .btn-update:hover {
            background-color: #218838;
            transform: scale(1.05);
        }

        .btn-delete {
            background-color: #dc3545; 
            color: white;
            transition: transform 0.2s;
        }

        .btn-delete:hover {
            background-color: #b02a2a;
            transform: scale(1.05);
        }
    </style>
</head>
<body style="background-color:#161819; color:white;">

    <!-- Navbar -->
    <jsp:include page="/DASHBOARD/navbar.jsp" />

    <div class="container" >
        <h2>Driver Details</h2>

        <table class="table table-dark table-striped text-center">
            <thead>
                <tr>
                    <th>Full Name</th>
                    <th>License Number</th>
                    <th>Date of Birth</th>
                    <th>Phone Number</th>
                    <th>Email</th>
                    <th>Vehicle Type</th>
                    <th>Vehicle Number</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="dr" items="${driv}">
                    <tr>
                        <td>${dr.fullname}</td>
                        <td>${dr.license}</td>
                        <td>${dr.dob}</td>
                        <td>${dr.phone}</td>
                        <td>${dr.email}</td>
                        <td>${dr.vehicle}</td>
                        <td>${dr.vehicleNumber}</td>
                        <td>
                            <a href="updateDriver.jsp?fullname=${dr.fullname}&license=${dr.license}&dob=${dr.dob}&phone=${dr.phone}&email=${dr.email}&vehicle=${dr.vehicle}&vehicleNumber=${dr.vehicleNumber}" class="btn btn-success btn-sm btn-update">Update</a>
                            <form action="Deletedriver" method="post" style="display:inline;"> 
                                <input type="hidden" name="fullname" value="${dr.fullname}"/>        
                                <button class="btn btn-danger btn-sm btn-delete">Delete</button>
                            </form>    
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
