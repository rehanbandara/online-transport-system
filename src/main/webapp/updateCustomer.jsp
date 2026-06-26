<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Package Details</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            background-color: #000;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #000;
            margin: 0;
            padding: 20px;
        }

        form {
            background-color: #fff;
            border: 2px solid #ffc107;
            border-radius: 10px;
            max-width: 950px;
            margin: auto;
            padding: 30px;
            box-shadow: 0 0 15px rgba(255, 193, 7, 0.4);
            color: #000;
        }

        h1 {
            color: #ffc107;
            font-size: 24px;
            text-align: center;
            margin-bottom: 20px;
            font-weight: bold;
        }

        label {
            font-weight: 600;
            margin-bottom: 6px;
            display: block;
            color: #000;
        }

        input[type="text"],
        select {
            width: 100%;
            padding: 10px 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
        }

        input[type="text"]:focus,
        select:focus {
            border-color: #ffc107;
            outline: none;
            box-shadow: 0 0 5px rgba(255, 193, 7, 0.5);
        }

        .row {
            display: flex;
            flex-wrap: wrap;
            gap: 30px;
            margin-top: 20px;
        }

        .col-md-6 {
            flex: 1 1 45%;
            min-width: 300px;
        }

        .btn {
            background-color: #ffc107;
            border: none;
            color: #000;
            padding: 12px 20px;
            font-size: 16px;
            font-weight: bold;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .btn:hover {
            background-color: #e0a800;
        }

        .text-center {
            text-align: center;
        }

        .mb-3 {
            margin-bottom: 25px;
        }

        .mt-4 {
            margin-top: 30px;
        }

        .w-100 {
            width: 100%;
        }

        .form-select {
            appearance: none;
            background-color: #fff;
            border: 1px solid #ccc;
            padding: 10px;
            font-size: 14px;
            border-radius: 5px;
        }

        @media (max-width: 768px) {
            .col-md-6 {
                flex: 1 1 100%;
            }
        }
    </style>
</head>
<body>
<p style="color:white">ID: ${param.id}</p>
   <form method="post" action="updateCustomer">
        <h1 class="text-center mb-4">Package Details</h1>

        <div class="mb-3">
            <input type="hidden" class="form-control" id="id" name="id" value="${param.id}">
            
        </div>
        <div class="mb-3">
            <label for="packageType">Package Type</label>
            <select id="packageType" class="form-select" name="type" value="${param.type}">
                <option disabled <c:if test="${param.type == null}">selected</c:if>>Select Package Type</option>
                <option value="Small Parcels - e.g., electronics, clothing" <c:if test="${param.type == 'Small Parcels - e.g., electronics, clothing'}">selected</c:if>>Small Parcels - e.g., electronics, clothing</option>
                <option value="Large packages - e.g., appliances, furniture" <c:if test="${param.type == 'Large packages - e.g., appliances, furniture'}">selected</c:if>>Large packages - e.g., appliances, furniture</option>
                <option value="Documents" <c:if test="${param.type == 'Documents'}">selected</c:if>>Documents</option>
                <option value="Perishable goods" <c:if test="${param.type == 'Perishable goods'}">selected</c:if>>Perishable goods</option>
                <option value="Fragile items" <c:if test="${param.type == 'Fragile items'}">selected</c:if>>Fragile items</option>
                <option value="Medical supplies" <c:if test="${param.type == 'Medical supplies'}">selected</c:if>>Medical supplies</option>
            </select>
        </div>

        <div class="mb-3">
            <label for="description">Description of the Package</label>
            <input type="text" class="form-control" id="description" name="description" value="${param.description}" >
        </div>

        <div class="row">
            <!-- Receiver's Details -->
            <div class="col-md-6">
                <h1>Receiver's Details</h1>

                <div class="mb-3">
                    <label for="receiverName">Receiver's Name</label>
                    <input type="text" class="form-control" id="receiverName" name="receiverName" value="${param.receiverName}" >
                </div>

                <div class="mb-3">
                    <label for="receiverAddress">Receiver's Address</label>
                    <input type="text" class="form-control" id="receiverAddress" name="receiverAddress" value="${param.receiverAddress}" >
                </div>

                <div class="mb-3">
                    <label for="receiverPhone">Receiver's Phone Number</label>
                    <input type="text" class="form-control" id="receiverPhone" name="receiverPhone" value="${param.receiverPhone}" >
                </div>
            </div>

            <!-- Sender's Details -->
            <div class="col-md-6">
                <h1>Sender's Details</h1>

                <div class="mb-3">
                    <label for="senderNIC">Sender's NIC Number</label>
                    <input type="text" class="form-control" id="nic" name="nic" value="${param.nic}" >
                </div>

                <div class="mb-3">
                    <label for="senderName">Sender's Name</label>
                    <input type="text" class="form-control" id="senderName" name="senderName" value="${param.senderName}" >
                </div>

                <div class="mb-3">
                    <label for="senderAddress">Sender's Address</label>
                    <input type="text" class="form-control" id="senderAddress" name="senderAddress" value="${param.senderAddress}" >
                </div>

                <div class="mb-3">
                    <label for="senderPhone">Sender's Phone Number</label>
                    <input type="text" class="form-control" id="senderPhone" name="senderPhone" value="${param.senderPhone}" >
                </div>
            </div>
        </div>


        <button type="submit" class="btn btn-warning mt-4 w-100">Submit</button>
    </form>

</body>
</html>