<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Taxi Booking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background: url('https://th.bing.com/th/id/R.1b5ea01477812808ee40b55059e8521c?rik=VgRRNNBY7M%2fKQg&pid=ImgRaw&r=0') no-repeat center center fixed;
            background-size: fit;
            min-height: 100vh;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            position: relative;
            background-color:#212121;
            
        }

        .profile-icon {
            position: absolute;
            top: 20px;
            left: 30px;
            font-size: 80px;
            color: #e6f2ff;
        }

        .profile-icon:hover {
            color: #ffc107;
            text-decoration: none;
        }

        .booking-form {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(8px);
            border-radius: 16px;
            padding: 40px 30px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
            max-width: 600px;
            width: 100%;
        }

        .booking-form h3 {
            font-weight: bold;
            margin-bottom: 25px;
            color: #343a40;
        }

        .form-control {
            border-radius: 10px;
        }

        .btn-yellow {
            background-color: #ffc107;
            border: none;
            font-weight: bold;
            transition: 0.3s;
        }

        .btn-yellow:hover {
            background-color: #e0a800;
        }
    </style>
</head>
<body>


<!-- Profile icon link -->
<a href="${pageContext.request.contextPath}/ViewPassengerProfile" class="profile-icon" title="Your Profile">
    <i class="fas fa-user-circle"></i>
</a>

<!-- Booking Form -->
<div class="booking-form text-center">
    <h3>Book Your Taxi Ride!</h3>
    <form method="post" action="Createride">
        <div class="row mb-3">
            <div class="col">
                <input type="text" class="form-control" name="startdestination" placeholder="Start Destination" required>
            </div>
            <div class="col">
                <input type="text" class="form-control" name="enddestination" placeholder="End Destination" required>
            </div>
        </div>
        <div class="row mb-3">
            <div class="col">
                <input type="date" class="form-control" name="ride_date" required>
            </div>
            <div class="col">
                <input type="time" class="form-control" name="ride_time" required>
            </div>
        </div>
        <div class="mb-3">
            <input type="tel" class="form-control" name="phonenumber" placeholder="Phone Number" required>
        </div>
        <button type="submit" class="btn btn-yellow w-100">Find a Taxi</button>
    </form>
</div>

</body>
</html>
