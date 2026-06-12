<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Toy Store - Products</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #FF6B6B;
            --secondary-color: #4ECDC4;
            --accent-color: #FFE66D;
            --dark-color: #2E4053;
            --light-color: #F5F7FA;
        }

        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            font-family: 'Comic Sans MS', cursive, sans-serif;
            position: relative;
        }

        /* Floating toys animation */
        .floating-toys {
            position: fixed;
            width: 100vw;
            height: 100vh;
            pointer-events: none;
            z-index: 0;
            top: 0;
            left: 0;
        }
        .toy {
            position: absolute;
            font-size: 32px;
            opacity: 0.7;
            animation: float 6s infinite;
            color: var(--primary-color);
        }
        @keyframes float {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(10deg); }
        }

        /* Navbar styling */
        .navbar {
            background-color: var(--primary-color) !important;
            position: relative;
            z-index: 10;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        /* Main content container */
        #main-content-container {
            position: relative;
            z-index: 1;
            background-color: rgba(255,255,255,0.95);
            border-radius: 20px;
            padding: 2rem;
            margin-top: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        /* Store title */
        .store-title {
            color: var(--primary-color);
            font-size: 2.2em;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
            font-weight: bold;
        }

        /* Toy card styling */
        .toy-card {
            border-radius: 30px !important;
            box-shadow: 0 10px 30px rgba(255,107,107,0.10);
            margin-bottom: 30px;
            overflow: hidden;
            transition: transform 0.2s, box-shadow 0.2s;
            border: none;
            background-color: white;
        }
        .toy-card:hover {
            transform: translateY(-5px) scale(1.01);
            box-shadow: 0 8px 32px rgba(255, 107, 107, 0.2);
        }
        .toy-title {
            color: var(--primary-color);
            font-size: 1.5em;
            font-weight: bold;
        }
        .toy-desc {
            color: #555;
            margin-bottom: 1rem;
        }
        .toy-price {
            color: var(--secondary-color);
            font-size: 1.2em;
            font-weight: bold;
        }
        .toy-age {
            display: inline-block;
            background-color: var(--accent-color);
            color: var(--dark-color);
            padding: 0.2rem 0.5rem;
            border-radius: 20px;
            font-size: 0.8em;
            font-weight: bold;
            margin-bottom: 0.5rem;
        }

        /* Button styling */
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
            border-radius: 30px;
            padding: 0.5rem 1.5rem;
            font-weight: bold;
            transition: all 0.2s;
        }
        .btn-primary:hover {
            background-color: #e05a5a;
            border-color: #e05a5a;
            transform: translateY(-2px);
        }
        .btn-outline-primary {
            color: var(--primary-color);
            border-color: var(--primary-color);
            border-radius: 30px;
            padding: 0.5rem 1.5rem;
            font-weight: bold;
            transition: all 0.2s;
        }
        .btn-outline-primary:hover {
            background-color: var(--primary-color);
            color: white;
            transform: translateY(-2px);
        }

        /* Form styling */
        .form-control {
            border-radius: 30px;
            font-family: 'Comic Sans MS', cursive, sans-serif;
            padding: 0.5rem 1rem;
            border: 1px solid #ddd;
        }
        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 107, 107, 0.25);
        }

        /* Card image placeholder */
        .toy-img-placeholder {
            height: 200px;
            background-color: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #ccc;
            font-size: 3rem;
        }

        /* Age group filter */
        .age-filter {
            display: flex;
            gap: 0.5rem;
            margin-bottom: 1.5rem;
            flex-wrap: wrap;
        }
        .age-filter .btn {
            border-radius: 30px;
            padding: 0.5rem 1rem;
            font-size: 0.9em;
        }

        /* Image styling */
        .toy-img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            transition: transform 0.3s;
        }
        .toy-card:hover .toy-img {
            transform: scale(1.05);
        }
    </style>
</head>
<body>
<!-- Floating Toys Animation Background -->
<div class="floating-toys">
    <i class="fas fa-teddy-bear toy" style="top: 10%; left: 10%; animation-delay: 0s;"></i>
    <i class="fas fa-robot toy" style="top: 20%; right: 15%; animation-delay: 1s;"></i>
    <i class="fas fa-gamepad toy" style="bottom: 15%; left: 20%; animation-delay: 2s;"></i>
    <i class="fas fa-puzzle-piece toy" style="bottom: 25%; right: 25%; animation-delay: 3s;"></i>
</div>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <i class="fas fa-store me-2"></i>Toy Store
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/order/history">Order History</a>
                </li>
            </ul>
<%--            <div class="ms-auto d-flex">--%>
<%--                <a href="${pageContext.request.contextPath}/cart" class="btn btn-outline-light">--%>
<%--                    <i class="fas fa-shopping-cart me-1"></i>--%>
<%--                    Cart <span class="badge bg-light text-primary">${cartCount}</span>--%>
<%--                </a>--%>
<%--            </div>--%>
        </div>
    </div>
</nav>

<!-- Main Content -->
<div id="main-content-container" class="container mt-4">
    <div class="row mb-4">
        <div class="col">
            <h2 class="store-title"><i class="fas fa-cubes me-2"></i>Our Amazing Toys</h2>
        </div>
    </div>

    <!-- Search and Filter Section -->
    <div class="row mb-4">
        <div class="col-md-8">
            <form action="${pageContext.request.contextPath}/products" method="get" class="form-inline">
                <div class="input-group w-100">
                    <input type="text" name="search" class="form-control"
                           style="border-radius: 30px 0 0 30px; font-family: 'Comic Sans MS', cursive, sans-serif; font-size: 1.2em;"
                           placeholder="Search toys..." value="${param.search}">
                    <button type="submit" class="btn"
                            style="background: #FF6B6B; color: #fff; border-radius: 0 30px 30px 0; width: 48px; display: flex; align-items: center; justify-content: center; font-size: 1.2em; margin-left: -1px;">
                        <i class="fas fa-search"></i>
                    </button>
                </div>
            </form>
        </div>
        <div class="col-md-4 mt-2 mt-md-0">
            <div class="age-filter">
                <a href="${pageContext.request.contextPath}/products" class="btn btn-outline-primary ${empty param.ageGroup ? 'active' : ''}">
                    All Ages
                </a>
                <a href="${pageContext.request.contextPath}/products?ageGroup=0-2" class="btn btn-outline-primary ${param.ageGroup == '0-2' ? 'active' : ''}">
                    0-2 Years
                </a>
                <a href="${pageContext.request.contextPath}/products?ageGroup=3-5" class="btn btn-outline-primary ${param.ageGroup == '3-5' ? 'active' : ''}">
                    3-5 Years
                </a>
                <a href="${pageContext.request.contextPath}/products?ageGroup=6-8" class="btn btn-outline-primary ${param.ageGroup == '6-8' ? 'active' : ''}">
                    6-8 Years
                </a>
                <a href="${pageContext.request.contextPath}/products?ageGroup=9" class="btn btn-outline-primary ${param.ageGroup == '9+' ? 'active' : ''}">
                    9+ Years
                </a>
            </div>
        </div>
    </div>

    <!-- Toys Grid with Order Forms -->
    <div class="row row-cols-1 row-cols-md-3 g-4">
        <c:forEach items="${toys}" var="toy">
            <div class="col">
                <div class="card toy-card h-100">
                    <c:set var="imagePath" value="${imagesPath}/${toy.imageName}"/>
                    <c:set var="imageUrl" value="${pageContext.request.contextPath}/images/${toy.imageName}"/>
                    <div style="height: 200px; overflow: hidden;">
                        <c:choose>
                            <c:when test="${not empty toy.imageName}">
                                <img src="${imageUrl}"
                                     alt="${toy.name}"
                                     class="toy-img"
                                     onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/default-toy.jpg';">
                            </c:when>
                            <c:otherwise>
                                <div class="d-flex align-items-center justify-content-center h-100">
                                    <i class="fas fa-image fa-3x text-muted"></i>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="card-body">
                        <span class="toy-age">
                            <i class="fas fa-child me-1"></i>${toy.ageGroup}+
                        </span>
                        <h5 class="toy-title"><i class="fas fa-cube me-2"></i>${toy.name}</h5>
                        <p class="toy-desc">${toy.description}</p>
                        <p class="toy-price"><i class="fas fa-tag me-2"></i>$${toy.price}</p>
                    </div>

                    <div class="card-footer bg-transparent border-top-0">
                        <form action="${pageContext.request.contextPath}/order/placement" method="post">
                            <input type="hidden" name="toyId" value="${toy.toyId}">
                            <input type="hidden" name="toyName" value="${toy.name}">
                            <input type="hidden" name="price" value="${toy.price}">
                            <div class="input-group">
                                <input type="number" name="quantity" class="form-control"
                                       value="1" min="1" max="10" required
                                       style="border-radius: 30px 0 0 30px;">
                                <button type="submit" class="btn btn-primary"
                                        style="border-radius: 0 30px 30px 0;">
                                    <i class="fas fa-cart-plus me-2"></i>Order Now
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <c:if test="${empty toys}">
        <div class="alert alert-info mt-4">
            No toys found. Please check back later!
        </div>
    </c:if>
</div>

<!-- Bootstrap JS and jQuery -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    $(document).ready(function() {
        // Form validation for quantity
        $('form').on('submit', function(e) {
            const quantity = $(this).find('input[name="quantity"]').val();
            if (quantity < 1 || quantity > 10) {
                e.preventDefault();
                alert('Please enter a valid quantity (1-10)');
            }
        });

        // Add more floating toys dynamically
        const toyIcons = ['fa-car', 'fa-bicycle', 'fa-dice', 'fa-chess', 'fa-football-ball'];
        for (let i = 0; i < 5; i++) {
            const icon = toyIcons[Math.floor(Math.random() * toyIcons.length)];
            const top = Math.random() * 80 + 10;
            const left = Math.random() * 80 + 10;
            const delay = Math.random() * 4;
            const size = Math.random() * 20 + 24;

            $('.floating-toys').append(
                `<i class="fas ${icon} toy" style="top: ${top}%; left: ${left}%; animation-delay: ${delay}s; font-size: ${size}px;"></i>`
            );
        }

        // Highlight active age filter button
        $('.age-filter .btn').click(function() {
            $('.age-filter .btn').removeClass('active');
            $(this).addClass('active');
        });
    });
</script>
</body>
</html>