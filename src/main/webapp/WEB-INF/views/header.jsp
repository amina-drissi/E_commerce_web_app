<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mini Shop</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<header class="navbar">
    <a href="${pageContext.request.contextPath}/products" class="logo">MiniShop</a>
    <nav>
        <a href="${pageContext.request.contextPath}/products">Products</a>
        <c:if test="${sessionScope.user != null}">
            <a href="${pageContext.request.contextPath}/protected/cart">Cart</a>
            <a href="${pageContext.request.contextPath}/protected/orders">My Orders</a>
        </c:if>
        <c:if test="${sessionScope.user != null && sessionScope.user.admin}">
            <a href="${pageContext.request.contextPath}/admin/products">Admin</a>
        </c:if>
        <c:choose>
            <c:when test="${sessionScope.user != null}">
                <span class="welcome-text">Hi, ${sessionScope.user.fullName}</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn-outline">Logout</a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/login">Login</a>
                <a href="${pageContext.request.contextPath}/register" class="btn-outline">Register</a>
            </c:otherwise>
        </c:choose>
    </nav>
</header>
<main class="container">