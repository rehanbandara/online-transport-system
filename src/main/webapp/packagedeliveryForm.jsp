<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Package Delivery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body {
            background: url('https://img.freepik.com/free-psd/3d-rendering-delivery-sales-blank-banner_23-2151558571.jpg?ga=GA1.1.14985791.1723919306&semt=ais_hybrid&w=740') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .form-wrapper {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(8px);
            border-radius: 16px;
            padding: 40px 30px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
            max-width: 900px;
            width: 100%;
            color: #343a40;
        }

        h1 {
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 25px;
            color: #212529;
            text-align: center;
        }

        label {
            font-weight: 500;
        }

        .form-control, .form-select {
            border-radius: 10px;
        }

        .btn-yellow {
            background-color: #ffc107;
            color: #000;
            font-weight: bold;
            border: none;
            border-radius: 10px;
            transition: 0.3s;
        }

        .btn-yellow:hover {
            background-color: #e0a800;
        }

        .btn-exit {
            display: inline-block;
            margin-top: 20px;
            background-color: #dc3545;
            color: #fff;
            font-weight: bold;
            padding: 12px 30px;
            border: none;
            border-radius: 10px;
            text-decoration: none;
            box-shadow: 0 0 12px rgba(0, 0, 0, 0.3);
            text-align: center;
            width: 100%;
            transition: background-color 0.3s ease, box-shadow 0.3s ease;
        }

        .btn-exit:hover {
            background-color: #bb2d3b;
            box-shadow: 0 0 18px rgba(220, 53, 69, 0.7);
        }

        .mb-3 {
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

<div class="form-wrapper">
    <form method="post" action="addPackage">
        <input type="hidden" class="form-control" id="id" name="id" value="${param.id}">
        <h1>Add Package Details</h1>

        <div class="mb-3">
            <label for="packageType">Package Type</label>
            <select id="packageType" class="form-select" name="type" required>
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
            <input type="text" class="form-control" id="description" name="description" placeholder="e.g., 3kg, 10 clothing packs" required>
        </div>

        <div class="row">
            <!-- Receiver -->
            <div class="col-md-6">
                <h1 class="fs-5">Receiver's Details</h1>
                <div class="mb-3">
                    <label for="receiverName">Receiver's Name</label>
                    <input type="text" class="form-control" id="receiverName" name="receiverName" placeholder="A.K.Perera" required>
                </div>
                <div class="mb-3">
                    <label for="receiverAddress">Receiver's Address</label>
                    <input type="text" class="form-control" id="receiverAddress" name="receiverAddress" placeholder="No.45, Flower Rd, Colombo" required>
                </div>
                <div class="mb-3">
                    <label for="receiverPhone">Receiver's Phone Number</label>
                    <input type="text" class="form-control" id="receiverPhone" name="receiverPhone" placeholder="0712345678" required>
                </div>
            </div>

            <!-- Sender -->
            <div class="col-md-6">
                <h1 class="fs-5">Sender's Details</h1>
                <div class="mb-3">
                    <label for="nic">Sender's NIC Number</label>
                    <input type="text" class="form-control" id="nic" name="nic" placeholder="200363420xxx" required>
                </div>
                <div class="mb-3">
                    <label for="senderName">Sender's Name</label>
                    <input type="text" class="form-control" id="senderName" name="senderName" placeholder="P.T.Rathnayake" required>
                </div>
                <div class="mb-3">
                    <label for="senderAddress">Sender's Address</label>
                    <input type="text" class="form-control" id="senderAddress" name="senderAddress" placeholder="No.24, Dodamdeniya, Matale" required>
                </div>
                <div class="mb-3">
                    <label for="senderPhone">Sender's Phone Number</label>
                    <input type="text" class="form-control" id="senderPhone" name="senderPhone" placeholder="0771234567" required>
                </div>
            </div>
        </div>

        <button type="submit" class="btn btn-yellow mt-3 w-100">Submit</button>
    </form>

    <a href="index.jsp" class="btn-exit mt-3">Exit</a>
</div>

</body>
</html>
