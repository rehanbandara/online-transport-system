<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    
    
<!DOCTYPE html>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Driver Details </title>
    <style>
    
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            background-color: #000; /* Black background */
            color: #fff;
        }

        h2 {
            text-align: center;
            color: #FFD700; /* Yellow */
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: #111; /* Dark background for table */
            box-shadow: 0 0 10px rgba(255, 215, 0, 0.2); /* Yellowish shadow */
        }

        th, td {
            border: 1px solid #FFD700; /* Yellow border */
            padding: 12px;
            text-align: center;
            color: #fff;
        }

        th {
            background-color: #FFD700; /* Yellow */
            color: #000; /* Black text */
        }

        tr:nth-child(even) {
            background-color: #1a1a1a; /* Slightly lighter black for alternate rows */
        }
        .btn {
    display: inline-block;
    padding: 8px 14px;
    margin: 2px;
    font-size: 14px;
    font-weight: bold;
    text-align: center;
    text-decoration: none;
    border-radius: 5px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    border: none;
}

.btn-update {
    background-color: #28a745; /* Green */
    color: white;
}

.btn-update:hover {
    background-color: #218838;
}

.btn-delete {
    background-color: #dc3545; /* Red */
    color: white;
}

.btn-delete:hover {
    background-color: #c82333;
}
        
        
    </style>
</head>
<body>

   <!-- Navbar -->
<jsp:include page="/DASHBOARD/navbar.jsp" />


    <h2>Driver Details</h2>

    <table>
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
        
        <c:forEach var ="dr" items ="${driv}">
        
        <tr>
        
          <td>${dr.fullname}</td>
          <td>${dr.license}</td>
          <td>${dr.dob}</td>
          <td>${dr.phone}</td>
          <td>${dr.email}</td>
          <td>${dr.vehicle}</td>
          <td>${dr.vehicleNumber}</td>
          
       <td>
             <a href="updateDriver.jsp?fullname=${dr.fullname}&license=${dr.license}&dob=${dr.dob}&phone=${dr.phone}&email=${dr.email}&vehicle=${dr.vehicle}&vehicleNumber=${dr.vehicleNumber}" class="btn btn-update">Update</a>
                              
                              
                   <form action="Deletedriver" method ="post"> 
                   
                   <input type ="hidden" name="fullname" value="${dr.fullname}"/>        
                                <button class="btn btn-delete">Delete</button>
                         
                         
                     </form>    
                              
      </td>
        
        </tr>
        
        
        
        
        
        </c:forEach>
        
        
        </tbody>
       
    </table>

</body>
</html>
