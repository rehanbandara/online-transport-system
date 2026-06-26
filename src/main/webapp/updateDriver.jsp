<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>  
    
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Driver Registration Form</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background-color: #000000; /* Black background */
      padding: 20px;
    }

    .container {
      background-color: #1a1a1a; /* Dark container */
      max-width: 500px;
      margin: auto;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 0 10px rgba(255, 255, 0, 0.2); /* Yellow shadow */
    }

    h2 {
      text-align: center;
      color: #ffff00; /* Bright yellow */
    }

    label {
      display: block;
      margin-top: 15px;
      margin-bottom: 5px;
      color: #ffff66; /* Light yellow */
    }

    input[type="text"],
    input[type="email"],
    input[type="tel"],
    input[type="date"],
    select {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: 1px solid #ffff00; /* Yellow border */
      border-radius: 5px;
      box-sizing: border-box;
      background-color: #333; /* Dark input background */
      color: #fff; /* White text */
    }

    button {
      width: 100%;
      padding: 12px;
      background-color: #ffff00; /* Yellow button */
      color: #000000; /* Black text */
      border: none;
      border-radius: 5px;
      font-size: 16px;
      cursor: pointer;
      font-weight: bold;
    }

    button:hover {
      background-color: #e6e600; /* Slightly darker yellow */
    }
  </style>
</head>
<body>

     <%
         
     String fullname = request.getParameter("fullname");
 	String license =  request.getParameter("license");
 	String dob =  request.getParameter("dob");
 	String phone =  request.getParameter("phone");
 	String email =  request.getParameter("email");
 	String vehicle =  request.getParameter("vehicle");
 	String vehicleNumber =  request.getParameter("vehicleNumber");


      %>

  <div class="container">
    <h2> Update Driver </h2>
    <form action="updat" method="POST">
      <label for="fullname">Full Name</label>
      <input type="text" id="fullname" name="fullname" value="<%=fullname%>" >

      <label for="license">License Number</label>
      <input type="text" id="license" name="license" value="<%=license%>">

      <label for="dob">Date of Birth</label>
      <input type="date" id="dob" name="dob" value="<%=dob%>">

      <label for="phone">Phone Number</label>
      <input type="tel" id="phone" name="phone" required pattern="[0-9]{10}" value="<%=phone%>">

      <label for="email">Email</label>
      <input type="email" id="email" name="email" value="<%=email%>">

      <label for="vehicle">Vehicle Type</label>
      <select id="vehicle" name="vehicle" >
        <option value="car">Car</option>
        <option value="motorcycle">Motorcycle</option>
        <option value="tuk">Tuk</option>
        <option value="van">Van</option>
      </select>

      <label for="vehicleNumber">Vehicle Number</label>
      <input type="text" id="vehicleNumber" name="vehicleNumber"  value="<%=vehicleNumber%>">

      <button type="submit">update</button>
    </form>
  </div>

</body>
</html>
