<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Passenger Profile</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        .profile-pic {
            width: 300px;
            height: 300px;
            object-fit: cover;
            border-radius: 50%;
        }
    </style>
    
    <jsp:include page="HomeNavbar.jsp" />
</head>
<body class="bg-dark text-white">

<main class="container py-5">
    <div class="card bg-secondary text-white p-4 shadow-lg">

        <div class="d-flex align-items-center mb-4">
            <!--Profile pic -->
            <img src="https://webstockreview.net/images/face-clipart-scooby-doo-5.jpg" alt="Profile Picture" class="profile-pic me-4">

            <!-- Passenger info-->
            <div>
                <h4 class="text-warning">Name: Mr. Dooobi</h4>
                <h6>Email: it23......@my.sliit.lk</h6>
                <h6>Phone: 075 0000 000</h6>
            </div>
        </div>

        <!--Ride History table -->
        <h5 class="text-warning mt-4">Ride History</h5>
        <div class="table-responsive">
            <table class="table table-bordered table-dark text-white text-center">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Start</th>
                    <th>End</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Phone No</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="p" items="${passengers}">
                    <tr>
                        <td>${p.rideid}</td>
                        <td>${p.startdestination}</td>
                        <td>${p.enddestination}</td>
                        <td>${p.ride_date}</td>
                        <td>${p.ride_time}</td>
                        <td>${p.phonenumber}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/Updateride?rideid=${p.rideid}" class="btn btn-success btn-sm">Edit</a>
                            <a href="${pageContext.request.contextPath}/Deleteride?rideid=${p.rideid}" class="btn btn-danger btn-sm">Delete</a>

                            
                            <a href="https://www.google.com/maps/dir/${p.startdestination}/${p.enddestination}" 
                               target="_blank" 
                               class="btn btn-info btn-sm mt-1">Show Map</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</main>

</body>
</html>
