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
        background-color: #f8f9fa;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        padding: 40px 0;
        color: #343a40;
    }

    h1.page-title {
        text-align: center;
        font-weight: bold;
        color: #0d6efd;
        margin-bottom: 30px;
    }

    .form-container {
        max-width: 950px;
        margin: auto;
        background-color: #ffffff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 0 15px rgba(0, 0, 0, 0.08);
        border: 2px solid rgba(13, 110, 253, 0.3);
    }

    fieldset:disabled .form-control,
    fieldset:disabled .form-select {
        background-color: #e9ecef;
        color: #6c757d;
    }

    .form-label {
        font-weight: 600;
        margin-bottom: 5px;
    }

    .section-title {
        font-size: 20px;
        margin-top: 25px;
        color: #495057;
        border-bottom: 1px solid #dee2e6;
        padding-bottom: 6px;
    }

    .action-buttons {
        text-align: center;
        margin-top: 30px;
    }

    .action-buttons button,
    .action-buttons a button {
        margin: 0 10px;
        padding: 10px 20px;
        font-size: 16px;
        border-radius: 6px;
        font-weight: 500;
    }

    .btn-update {
        background-color: #0d6efd;
        color: #fff;
        border: none;
    }

    .btn-update:hover {
        background-color: #0b5ed7;
    }

    .btn-delete {
        background-color: #dc3545;
        color: #fff;
        border: none;
    }

    .btn-delete:hover {
        background-color: #bb2d3b;
    }

    .btn-done {
        background-color: #198754;
        color: #fff;
        border: none;
    }

    .btn-done:hover {
        background-color: #157347;
    }

    .message {
        text-align: center;
        margin-bottom: 20px;
        font-size: 16px;
    }

    .message.success {
        color: #198754;
    }

    .message.error {
        color: #dc3545;
    }

    .package-item {
        background-color: #fff;
        border: 1px solid #dee2e6;
        padding: 15px;
        border-radius: 10px;
        margin-bottom: 15px;
    }
</style>
</head>
<body>
  <jsp:include page="HomeNavbar.jsp" />
<h1 class="page-title">My Profile</h1>

<!-- Delete Status Message -->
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

<!-- Show Single Package -->
<c:if test="${not empty pack}">
<fieldset disabled>
<div class="form-container">
    <h2 class="section-title">Package Details</h2>

    <div class="mb-3">
        <label class="form-label" for="packageType">Package Type</label>
        <select id="packageType" class="form-select">
            <option selected>${pack.type}</option>
        </select>
    </div>

    <div class="mb-3">
        <label class="form-label" for="description">Description</label>
        <input type="text" class="form-control" id="description" value="${pack.description}">
    </div>

    <div class="row">
        <!-- Receiver -->
        <div class="col-md-6">
            <h2 class="section-title">Receiver's Details</h2>
            <div class="mb-3">
                <label class="form-label" for="receiverName">Name</label>
                <input type="text" class="form-control" id="receiverName" value="${pack.receiverName}">
            </div>
            <div class="mb-3">
                <label class="form-label" for="receiverAddress">Address</label>
                <input type="text" class="form-control" id="receiverAddress" value="${pack.receiverAddress}">
            </div>
            <div class="mb-3">
                <label class="form-label" for="receiverPhone">Phone</label>
                <input type="text" class="form-control" id="receiverPhone" value="${pack.receiverPhone}">
            </div>
        </div>

        <!-- Sender -->
        <div class="col-md-6">
            <h2 class="section-title">Sender's Details</h2>
            <div class="mb-3">
                <label class="form-label" for="nic">NIC</label>
                <input type="text" class="form-control" id="nic" value="${pack.nic}">
            </div>
            <div class="mb-3">
                <label class="form-label" for="senderName">Name</label>
                <input type="text" class="form-control" id="senderName" value="${pack.senderName}">
            </div>
            <div class="mb-3">
                <label class="form-label" for="senderAddress">Address</label>
                <input type="text" class="form-control" id="senderAddress" value="${pack.senderAddress}">
            </div>
            <div class="mb-3">
                <label class="form-label" for="senderPhone">Phone</label>
                <input type="text" class="form-control" id="senderPhone" value="${pack.senderPhone}">
            </div>
        </div>
    </div>
</div>
</fieldset>

<!-- Action Buttons -->
<div class="action-buttons">
    <form action="updateCustomer.jsp" method="post" style="display: inline;">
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
        <button type="submit" class="btn-update">Edit</button>
    </form>

    <form action="CusDelete" method="post" style="display: inline;" onsubmit="return confirm('Are you sure?');">
        <input type="hidden" name="id" value="${pack.id}">
        <button type="submit" class="btn-delete">Delete</button>
    </form>

    <a href="index.jsp"><button type="button" class="btn-done">Done</button></a>
</div>
</c:if>

<!-- No Package -->
<c:if test="${empty pack && empty packageList}">
    <div class="text-center mt-5">
        <h2>No package found.</h2>
        <a href="packagedeliveryForm.jsp" class="btn btn-primary mt-3">Create New Package</a>
    </div>
</c:if>

<!-- Package List -->
<c:if test="${not empty packageList}">
<div class="form-container">
    <h2 class="section-title">Your Packages</h2>
    <c:forEach var="packageItem" items="${packageList}">
        <div class="package-item">
            <p><strong>Type:</strong> ${packageItem.type}</p>
            <p><strong>Description:</strong> ${packageItem.description}</p>
            <div class="text-end">
                <a href="customerPackage?id=${packageItem.id}" class="btn btn-sm btn-outline-primary">View Details</a>
            </div>
        </div>
    </c:forEach>
</div>
</c:if>

</body>
</html>
