<%@ page import="java.util.List" %>
<%@ page import="com.project.model.Vehicle" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Vehicles | AutoCare Hub</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="/manual-war/css/style.css" rel="stylesheet">
    <style>

        body {
            background: #f4f7fb;
            font-family: Arial, sans-serif;
        }

        .navbar {
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .page-title {
            font-weight: bold;
            margin-bottom: 5px;
        }

        .subtitle {
            color: gray;
        }

        .card-box {
            background: white;
            border-radius: 20px;
            padding: 25px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            margin-top: 20px;
        }

        .btn-custom {
            background: linear-gradient(135deg, #007bff, #00c6ff);
            border: none;
            color: white;
            font-weight: bold;
            border-radius: 10px;
            padding: 12px;
        }

        .btn-custom:hover {
            opacity: 0.9;
            color: white;
        }

        .table thead {
            background: #212529;
            color: white;
        }

        .vehicle-icon {
            font-size: 50px;
        }

    </style>

</head>

<body>
<h1 style="color: red;">Test new ui</h1>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">

    <a class="navbar-brand fw-bold" href="#">
        🚗 AutoCare Hub
    </a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">

        <span class="navbar-toggler-icon"></span>

    </button>

    <div class="collapse navbar-collapse" id="navbarNav">

        <ul class="navbar-nav ms-auto">

            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/dashboard">
                    Dashboard
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link active" href="${pageContext.request.contextPath}/vehicles">
                    Vehicles
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/book">
                    Book Service
                </a>
            </li>

            <li class="nav-item">
                <a class="btn btn-danger ms-3" href="${pageContext.request.contextPath}/logout">
                    Logout
                </a>
            </li>

        </ul>

    </div>

</nav>

<div class="container mt-4">

    <div class="text-center mb-4">

        <div class="vehicle-icon">🚘</div>

        <h1 class="page-title">
            Vehicle Management
        </h1>

        <p class="subtitle">
            Add and manage all your vehicles easily.
        </p>

    </div>

    <% if (request.getAttribute("error") != null) { %>

        <div class="alert alert-danger">
            <%= request.getAttribute("error") %>
        </div>

    <% } %>

    <% if (request.getParameter("success") != null) { %>

        <div class="alert alert-success">
            <%= request.getParameter("success") %>
        </div>

    <% } %>

    <div class="row">

        <div class="col-md-5">

            <div class="card-box">

                <h3 class="mb-4">
                    ➕ Add Vehicle
                </h3>

                <form action="${pageContext.request.contextPath}/vehicles"
                      method="post">

                    <div class="mb-3">

                        <label class="form-label">
                            Vehicle Type
                        </label>

                        <select name="type"
                                class="form-select"
                                required>

                            <option value="">
                                Select Vehicle
                            </option>

                            <option value="Car">
                                Car
                            </option>

                            <option value="Bike">
                                Bike
                            </option>

                            <option value="Scooty">
                                Scooty
                            </option>

                            <option value="Truck">
                                Truck
                            </option>

                            <option value="Bus">
                                Bus
                            </option>

                            <option value="Auto">
                                Auto Rickshaw
                            </option>

                        </select>

                    </div>

                    <div class="mb-3">

                        <label class="form-label">
                            Model Name
                        </label>

                        <input type="text"
                               name="model"
                               class="form-control"
                               placeholder="Enter model name"
                               required>

                    </div>

                    <div class="mb-4">

                        <label class="form-label">
                            Vehicle Number
                        </label>

                        <input type="text"
                               name="number"
                               class="form-control"
                               placeholder="KA01AB1234"
                               required>

                    </div>

                    <button type="submit"
                            class="btn btn-custom w-100">

                        Add Vehicle

                    </button>

                </form>

            </div>

        </div>

        <div class="col-md-7">

            <div class="card-box">

                <h3 class="mb-4">
                    🚗 Saved Vehicles
                </h3>

                <%
                    List<Vehicle> vehicles =
                    (List<Vehicle>) request.getAttribute("vehicles");

                    if (vehicles == null || vehicles.isEmpty()) {
                %>

                <div class="alert alert-info">

                    No vehicles added yet.

                </div>

                <% } else { %>

                <div class="table-responsive">

                    <table class="table table-hover align-middle">

                        <thead>

                        <tr>

                            <th>Type</th>
                            <th>Model</th>
                            <th>Vehicle Number</th>

                        </tr>

                        </thead>

                        <tbody>

                        <% for (Vehicle vehicle : vehicles) { %>

                        <tr>

                            <td>
                                <%= vehicle.getType() %>
                            </td>

                            <td>
                                <%= vehicle.getModel() %>
                            </td>

                            <td>
                                <%= vehicle.getNumber() %>
                            </td>

                        </tr>

                        <% } %>

                        </tbody>

                    </table>

                </div>

                <% } %>

            </div>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>











<!-- <%@ page import="java.util.List" %>
<%@ page import="com.project.model.Vehicle" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vehicles | AutoCare Hub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="topbar">
    <a class="brand" href="${pageContext.request.contextPath}/dashboard">AutoCare Hub</a>
    <div>
        <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/book">Book Service</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
</nav>

<main class="container">
    <section class="page-head">
        <div>
            <h1>Vehicles</h1>
            <p class="muted">Add cars and bikes linked to your account.</p>
        </div>
    </section>

    <% if (request.getAttribute("error") != null) { %>
    <div class="alert error"><%= request.getAttribute("error") %></div>
    <% } %>
    <% if (request.getParameter("success") != null) { %>
    <div class="alert success"><%= request.getParameter("success") %></div>
    <% } %>

    <section class="grid two">
        <form action="${pageContext.request.contextPath}/vehicles" method="post" class="panel form" data-validate>
            <h2>Add Vehicle</h2>
            <label>Vehicle Type</label>
            <select name="type" required>
                <option value="">Select type</option>
                <option value="Car">Car</option>
                <option value="Bike">Bike</option>
                <option value="Scooty">Scooty</option>
                <option value="Truck">Truck</option>
                <option value="Bus">Bus</option>
                <option value="Auto">Auto Rickshaw</option>
            </select>

            <label>Model Name</label>
            <input type="text" name="model" minlength="2" required>

            <label>Vehicle Number</label>
            <input type="text" name="number" minlength="4" placeholder="KA01AB1234" required>

            <button type="submit" class="btn primary">Add Vehicle</button>
        </form>

        <div class="panel">
            <h2>Saved Vehicles</h2>
            <%
                List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
                if (vehicles == null || vehicles.isEmpty()) {
            %>
            <p class="muted">No vehicles added yet.</p>
            <% } else { %>
            <table>
                <thead><tr><th>Type</th><th>Model</th><th>Number</th></tr></thead>
                <tbody>
                <% for (Vehicle vehicle : vehicles) { %>
                <tr>
                    <td><%= vehicle.getType() %></td>
                    <td><%= vehicle.getModel() %></td>
                    <td><%= vehicle.getNumber() %></td>
                </tr>
                <% } %>
                </tbody>
            </table>
            <% } %>
        </div>
    </section>
</main>
<script src="${pageContext.request.contextPath}/js/app.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> -->
