<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Ride</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .form-card {
            max-width: 600px;
            margin: 3rem auto;
            border-radius: 1rem;
        }
        .btn {
            min-width: 120px;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="card shadow-lg form-card">
        <div class="card-header bg-warning text-dark text-center">
            <h4 class="mb-0">Edit Ride #${p.rideid}</h4>
        </div>
        <div class="card-body">
            <form action="Updateride" method="post">
                <input type="hidden" name="rideid" value="${p.rideid}" />

                <div class="mb-3">
                    <label for="startdestination" class="form-label">Start Destination</label>
                    <input type="text" class="form-control" id="startdestination" name="startdestination"
                           value="${p.startdestination}" required>
                </div>

                <div class="mb-3">
                    <label for="enddestination" class="form-label">End Destination</label>
                    <input type="text" class="form-control" id="enddestination" name="enddestination"
                           value="${p.enddestination}" required>
                </div>

                <div class="mb-3">
                    <label for="date" class="form-label">Date</label>
                    <input type="date" class="form-control" id="date" name="date"
                           value="${p.ride_date}" required>
                </div>

                <div class="mb-3">
                    <label for="time" class="form-label">Time</label>
                    <input type="time" class="form-control" id="time" name="time"
                           value="${p.ride_time}" required>
                </div>

                <div class="mb-3">
                    <label for="phonenumber" class="form-label">Phone Number</label>
                    <input type="text" class="form-control" id="phonenumber" name="phonenumber"
                           value="${p.phonenumber}" required>
                </div>

                <div class="d-flex justify-content-between">
                    <button type="submit" class="btn btn-success">Update Ride</button>
                    <a href="${pageContext.request.contextPath}/Readride" class="btn btn-outline-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
