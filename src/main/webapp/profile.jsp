<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background-color: #000;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 40px 0;
        color: #fff;
    }

    h1 {
        text-align: center;
        font-weight: bold;
        color: #FFD700;
        margin-bottom: 30px;
    }

    .form-container {
        max-width: 900px;
        margin: auto;
        background-color: #fff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 0 15px rgba(255, 255, 0, 0.2);
        color: #000;
    }

    fieldset {
        border: none;
        padding: 0;
        margin: 0;
    }

    label {
        font-weight: 600;
        margin-bottom: 6px;
        color: #000;
    }

    .form-control, .form-select {
        background-color: #fdfdfd;
        border: 1px solid #ccc;
        border-radius: 6px;
        padding: 10px 12px;
        font-size: 15px;
    }

    .row {
        gap: 30px;
    }

    .col-md-6 h1 {
        font-size: 20px;
        margin-top: 20px;
        color: #333;
        border-bottom: 1px solid #ddd;
        padding-bottom: 8px;
    }

    .action-buttons {
        text-align: center;
        margin-top: 30px;
    }

    .action-buttons button {
        margin: 0 10px;
        padding: 12px 20px;
        font-size: 16px;
        font-weight: bold;
        border-radius: 8px;
        border: none;
        color: #fff;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn-update {
        background-color: #28a745;
    }

    .btn-update:hover {
        background-color: #218838;
    }

    .btn-delete {
        background-color: #dc3545;
    }

    .btn-delete:hover {
        background-color: #c82333;
    }

    .btn-okay {
        background-color: #FFD700;
        color: #000;
    }

    .btn-okay:hover {
        background-color: #e6c200;
    }

    .message {
        text-align: center;
        margin-top: 20px;
        font-size: 16px;
    }

    .message.success {
        color: #28a745;
    }

    .message.error {
        color: #dc3545;
    }
</style>
</head>
<body>

<h1>PROFILE:Admin View</h1>

<c:set var="pack" value="${packageDelivery}"/>

<!-- Success or Error Message -->
<c:if test="${not empty deleteSuccess}">
    <div class="message ${deleteSuccess ? 'success' : 'error'}">
        <c:choose>
            <c:when test="${deleteSuccess}">
                Package deleted successfully.
            </c:when>
            <c:otherwise>
                Failed to delete the package. Please try again.
            </c:otherwise>
        </c:choose>
    </div>
</c:if>

<fieldset disabled>
<div class="form-container">
    <h1 class="text-center mb-4" style="color: #000;">Package Details</h1>

    <input type="hidden" class="form-control" id="id" name="id" value="${pack.id}" >

    <div class="mb-3">
        <label for="packageType">Package Type</label>
        <select id="packageType" class="form-select" name="type" value="${pack.type}">
            <option selected disabled>Select Package Type</option>
            <option>Small Parcels - e.g., electronics, clothing</option>
            <option>Large packages - e.g., appliances, furniture</option>
            <option>Documents</option>
            <option>Perishable goods</option>
            <option>Fragile items</option>
            <option>Medical supplies</option>
        </select>
    </div>

    <div class="mb-3">
        <label for="description">Description of the Package</label>
        <input type="text" class="form-control" id="description" name="description" value="${pack.description}">
    </div>

    <div class="row">
        <div class="col-md-6">
            <h1>Receiver's Details</h1>
            <div class="mb-3">
                <label for="receiverName">Receiver's Name</label>
                <input type="text" class="form-control" id="receiverName" name="receiverName" value="${pack.receiverName}" placeholder="A.K.Perera">
            </div>
            <div class="mb-3">
                <label for="receiverAddress">Receiver's Address</label>
                <input type="text" class="form-control" id="receiverAddress" name="receiverAddress" value="${pack.receiverAddress}" placeholder="No.45, Flower Rd, Colombo">
            </div>
            <div class="mb-3">
                <label for="receiverPhone">Receiver's Phone Number</label>
                <input type="text" class="form-control" id="receiverPhone" name="receiverPhone" value="${pack.receiverPhone}" placeholder="0712345678">
            </div>
        </div>

        <div class="col-md-6">
            <h1>Sender's Details</h1>
            <div class="mb-3">
                <label for="senderNIC">Sender's NIC Number</label>
                <input type="text" class="form-control" id="nic" name="nic" value="${pack.nic}" placeholder="200363420xxx">
            </div>
            <div class="mb-3">
                <label for="senderName">Sender's Name</label>
                <input type="text" class="form-control" id="senderName" name="senderName" value="${pack.senderName}" placeholder="P.T.Rathnayake">
            </div>
            <div class="mb-3">
                <label for="senderAddress">Sender's Address</label>
                <input type="text" class="form-control" id="senderAddress" name="senderAddress" value="${pack.senderAddress}" placeholder="No.24, Dodamdeniya, Matale">
            </div>
            <div class="mb-3">
                <label for="senderPhone">Sender's Phone Number</label>
                <input type="text" class="form-control" id="senderPhone" name="senderPhone" value="${pack.senderPhone}" placeholder="0771234567">
            </div>
        </div>
    </div>
</div>
</fieldset>

<!-- Action Buttons -->
<div class="action-buttons">
    <form action="update.jsp" method="post" style="display: inline-block;">
        <input type="hidden" name="id" value="${pack.id}">
        <input type="hidden" name="type" value="${pack.type}">
        <input type="hidden" name="description" value="${pack.description}">
        <input type="hidden" name="receiverName" value="${pack.receiverName}">
        <input type="hidden" name="receiverAddress" value="${pack.receiverAddress}">
        <input type="hidden" name="receiverPhone" value="${pack.receiverPhone}">
        <input type="hidden" name="nic" value="${pack.nic}">
        <input type="hidden" name="senderName" value="${pack.senderName}">
        <input type="hidden" name="senderAddress" value="${pack.senderAddress}">
        <input type="hidden" name="senderPhone" value="${pack.senderPhone}">

        <button type="submit" class="btn-update">Edit Details</button>
    </form>

  
</div>

</body>
</html>
