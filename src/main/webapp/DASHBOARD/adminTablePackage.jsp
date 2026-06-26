<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Package Table</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #fff; /* White background */
            color: #000;
            padding-top: 40px;
        }

        .btn-exit {
            position: absolute;
            top: 20px;
            right: 30px;
            background-color: #ffc107;
            color: #000;
            padding: 8px 18px;
            font-weight: bold;
            border: none;
            border-radius: 6px;
            text-decoration: none;
            box-shadow: 0 0 10px rgba(255, 193, 7, 0.5);
            transition: all 0.3s ease;
            z-index: 1000;
        }

        .btn-exit:hover {
            background-color: #e6b800;
            box-shadow: 0 0 15px rgba(255, 193, 7, 0.7);
        }

        .card {
            background-color: #fff;
            border: none;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
        }

        .card h4 {
            color: #ffc107;
        }

        table thead th {
            background-color: #343a40;
            color: #ffc107;
            border-bottom: 2px solid #ffc107;
            text-align: center;
        }

        table tbody td {
            background-color: #212529;
            color: #fff;
            border-top: 1px solid #444;
            text-align: center;
            vertical-align: middle;
        }

        .btn-data {
            background-color: #28a745;
            color: white;
            font-weight: bold;
            padding: 5px 10px;
            border-radius: 4px;
        }

        .btn-data:hover {
            background-color: #218838;
        }

        .btn-delete {
            background-color: #dc3545;
            color: white;
            font-weight: bold;
            padding: 5px 10px;
            border-radius: 4px;
        }

        .btn-delete:hover {
            background-color: #c82333;
        }

        form {
            margin: 0;
        }
    </style>
</head>
<body style="background-color:#161819; color:white;">

   <!-- Navbar -->
<jsp:include page="navbar.jsp" />

<div class="container" >
    <div class="card p-4 rounded shadow-lg" style="background-color:#161819; color:white;">
        <h4 class="mb-4 text-warning text-center">Package Delivery Records</h4>
        <div class="table-responsive">
            <table class="table table-bordered table-dark text-white text-center" >
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Type</th>
                        <th>Description</th>
                        <th>Receiver's Name</th>
                        <th>Receiver's Address</th>
                        <th>Receiver's P.No</th>
                        <th>Sender's NIC</th>
                        <th>Sender's Name</th>
                        <th>Sender's Address</th>
                        <th>Sender's P.No</th>
                        <th>View</th>
                        <th>Delete</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="pack" items="${packageDelivery}">
                        <tr>
                            <td>${pack.id}</td>
                            <td>${pack.type}</td>
                            <td>${pack.description}</td>
                            <td>${pack.receiverName}</td>
                            <td>${pack.receiverAddress}</td>
                            <td>${pack.receiverPhone}</td>
                            <td>${pack.nic}</td>
                            <td>${pack.senderName}</td>
                            <td>${pack.senderAddress}</td>
                            <td>${pack.senderPhone}</td>
                            <td>
                                <form action="singleDataBtn" method="post">
                                    <input type="hidden" name="id" value="${pack.id}">
                                    <button type="submit" class="btn-data">View</button>
                                </form>
                            </td>
                            <td>
                                <form action="deletePackage" method="post">
                                    <input type="hidden" name="id" value="${pack.id}">
                                    <button type="submit" class="btn-delete">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
