<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Yelo_Taxi</title>

    <!-- Font Awesome for social icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            background: #161819;
            color: white;
        }

        header {
            background-color: #000;
            color: #FFD700;
            padding: 20px;
            text-align: center;
        }

        header h1 {
            margin: 0;
            font-size: 28px;
        }

        nav {
            margin-top: 10px;
        }

        nav a {
            margin: 0 10px;
            text-decoration: none;
            color: #000;
            background-color: #FFD700;
            padding: 8px 16px;
            border-radius: 5px;
            font-weight: bold;
            transition: background-color 0.3s;
        }

        nav a:hover {
            background-color: #ffcc00;
        }

        .hero {
            background-color: #fdf6d3;
            text-align: center;
            padding: 40px 20px 30px;
            color : black;
        }

        .hero img {
            max-width: 150px;
        }

        .hero h2 {
            margin: 20px 0 10px;
            font-size: 26px;
        }

        .hero p {
            font-size: 18px;
        }

        .container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .section {
            margin-bottom: 50px;
            
        }

        .section h2 {
            border-left: 5px solid #FFD700;
            padding-left: 12px;
            font-size: 24px;
            margin-bottom: 20px;
        }

        .features {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
            justify-content: space-between;
        }

        .feature-box {
            flex: 1;
            background: #fff5b0;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            min-width: 250px;
        }

        .feature-box img {
            width: 80px;
            margin-bottom: 10px;
        }

        .cta-buttons {
            text-align: center;
            margin-top: 20px;
        }

        .cta-buttons a {
            display: inline-block;
            margin: 15px;
            padding: 14px 24px;
            background-color: #FFD700;
            color: white;
            text-decoration: none;
            font-weight: bold;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        .cta-buttons a:hover {
            background-color: #ffcc00;
        }

        .footer {
            background-color: #222;
            color: #fff;
            padding: 30px 20px;
            text-align: center;
        }

        .footer a {
            color: #FFD700;
            margin: 0 10px;
            text-decoration: none;
        }

        .social-icons {
            margin: 15px 0;
        }

        .social-icons a {
            margin: 0 10px;
            color: #FFD700;
            font-size: 20px;
        }

        .map-container {
            margin-top: 20px;
        }

        iframe {
            width: 100%;
            height: 250px;
            border: none;
            border-radius: 10px;
        }

        @media (max-width: 768px) {
            .features {
                flex-direction: column;
                align-items: center;
            }
        }
    </style>
</head>
<body>

<header>
    <h1>Yelo_Taxi - Smart Transport & Delivery</h1>
    <nav>
        <a href="Login.jsp">User Login</a>
        <a href="./DASHBOARD/mainDashboard.jsp">Staff Login</a>
        <a href="driver_login.jsp">Driver Login</a>
        <a href="createaccount.jsp">Sign Up</a>
    </nav>
</header>

<div class="hero">
    <img src="https://cdn-icons-png.flaticon.com/512/854/854878.png" alt="Taxi Icon">
    <h2>Reliable Rides & Package Delivery</h2>
    <p>Fast, friendly, and always on time — Yelo_Taxi has you covered.</p>
</div>

<div class="container">
    <div class="section">
        <h2>Our Services</h2>
        <div class="features" style="color:black;">
            <div class="feature-box" ">
                <img src="https://cdn-icons-png.flaticon.com/512/484/484167.png" alt="Parcel Icon">
                <h3>Package Delivery</h3>
                <p>Send parcels quickly and safely within the city.</p>
            </div>
            <div class="feature-box">
                <img src="https://cdn-icons-png.flaticon.com/512/2642/2642493.png" alt="Taxi Icon">
                <h3>Ride Booking</h3>
                <p>Book comfortable rides with just a few taps.</p>
            </div>
            <div class="feature-box">
                <img src="https://cdn-icons-png.flaticon.com/512/3524/3524659.png" alt="Support Icon">
                <h3>24/7 Support</h3>
                <p>Need help? We’re here for you anytime.</p>
            </div>
        </div>
    </div>

    <div class="section">
        <h2>Get Started</h2>
        <p style="text-align:center;">
            🚖 Want to travel smart or deliver fast? Join Yelo_Taxi today!<br>
            👤 Users — Book rides or send packages instantly.<br>
            🧑‍✈️ Drivers — Partner with Yelo_Taxi and start earning.
        </p>
        <div class="cta-buttons">
            <a href="createaccount.jsp">Join as a User</a>
        </div>
    </div>

    <div class="section">
        <h2>About Us</h2>
        <p>Yelo_Taxi is based in Colombo, Sri Lanka. We deliver smarter urban mobility by connecting users with efficient drivers and reliable package delivery. Whether you're heading to work or sending a gift — we’ve got your journey covered.</p>
    </div>

    <div class="section">
        <h2>Contact Us</h2>
        <p><strong>Email:</strong> <a href="mailto:support@Yelo_Taxi.com">support@Yelo_Taxi.com</a></p>
        <p><strong>WhatsApp:</strong> +94-77-123-4567</p>
        <p><strong>Location:</strong> 101 Galle Road, Colombo, Sri Lanka</p>
        <div class="map-container">
            <iframe 
                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d126744.5476356446!2d79.7822952!3d6.9270786!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3ae25944c6c68ed5%3A0x4b0f2c422a5b36b0!2sColombo!5e0!3m2!1sen!2slk!4v1625068745353!5m2!1sen!2slk" 
                allowfullscreen="" 
                loading="lazy">
            </iframe>
        </div>
    </div>
</div>

<div class="footer">
    <p>Follow Yelo_Taxi on Social Media</p>
    <div class="social-icons">
        <a href="https://facebook.com/Yelo_Taxi" target="_blank" title="Yelo_Taxi on Facebook"><i class="fab fa-facebook"></i></a>
        <a href="https://twitter.com/Yelo_Taxi" target="_blank" title="Yelo_Taxi on Twitter"><i class="fab fa-twitter"></i></a>
        <a href="https://instagram.com/Yelo_Taxi" target="_blank" title="Yelo_Taxi on Instagram"><i class="fab fa-instagram"></i></a>
    </div>
    <p>&copy; 2025 Yelo_Taxi. All rights reserved.</p>
</div>

</body>
</html>
