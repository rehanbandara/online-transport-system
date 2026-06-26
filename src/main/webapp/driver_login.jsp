<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Driver Login</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Poppins', sans-serif;
      background-image: url('https://images.unsplash.com/photo-1519999482648-25049ddd37b1?auto=format&fit=crop&w=1950&q=80');
      background-size: cover;
      background-position: center;
      height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .container {
      background-color: rgba(0, 0, 0, 0.8);
      padding: 40px;
      border-radius: 15px;
      max-width: 400px;
      width: 100%;
      box-shadow: 0 8px 32px rgba(255, 255, 255, 0.2);
      backdrop-filter: blur(8px);
    }

    h2 {
      text-align: center;
      color: #FFD700;
      margin-bottom: 25px;
    }

    label {
      color: #f1f1f1;
      font-weight: 500;
      margin-top: 10px;
      display: block;
    }

    input[type="email"],
    input[type="text"] {
      width: 100%;
      padding: 12px;
      margin-top: 5px;
      margin-bottom: 20px;
      border: none;
      border-radius: 8px;
      background-color: #2c2c2c;
      color: #fff;
      font-size: 14px;
      box-shadow: inset 0 0 5px rgba(255, 215, 0, 0.1);
    }

    input::placeholder {
      color: #aaa;
    }

    button {
      width: 100%;
      padding: 12px;
      background: linear-gradient(135deg, #FFD700, #FFC300);
      border: none;
      border-radius: 50px;
      color: #000;
      font-weight: bold;
      font-size: 16px;
      cursor: pointer;
      transition: background 0.3s ease;
    }

    button:hover {
      background: linear-gradient(135deg, #e6c200, #ffb700);
    }

    .btn-yellow {
      display: block;
      text-align: center;
      margin-top: 15px;
      padding: 10px 0;
      border-radius: 50px;
      background-color: transparent;
      color: #FFD700;
      border: 1px solid #FFD700;
      text-decoration: none;
      font-weight: 600;
      transition: all 0.3s ease;
    }

    .btn-yellow:hover {
      background-color: #FFD700;
      color: #000;
    }

    @media (max-width: 480px) {
      .container {
        padding: 25px;
      }
    }
  </style>
</head>
<body>

  <div class="container">
    <h2>Driver Login</h2>
    <form action="login_driver" method="POST">
      <label for="email">Email</label>
      <input type="email" id="email" name="email" placeholder="Enter your email" required>

      <label for="license">License Number</label>
      <input type="text" id="license" name="license" placeholder="Enter license number" required>

      <button type="submit">Login</button>
      <a href="driver_regi.jsp" class="btn-yellow">Register</a>
    </form>
  </div>

</body>
</html>
