<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ include file="header.jsp" %>

<div class="toolbar">
    <form method="get" action="${pageContext.request.contextPath}/products" class="search-form">
        <input type="text" name="keyword" placeholder="Search products..." value="${keyword}">
        <button type="submit" class="btn-primary">Search</button>
    </form>
    <div class="category-links">
        <a href="${pageContext.request.contextPath}/products" class="${empty selectedCategory ? 'active' : ''}">All</a>
        <c:forEach var="cat" items="${categories}">
            <a href="${pageContext.request.contextPath}/products?categoryId=${cat.id}"
               class="${selectedCategory == cat.id ? 'active' : ''}">${cat.name}</a>
        </c:forEach>
    </div>
</div>

<div class="product-grid">
    <c:forEach var="p" items="${products}">
        <div class="product-card">
            <a href="${pageContext.request.contextPath}/product?id=${p.id}">
                <img src="${p.imageUrl}" alt="${p.name}">
                <h3>${p.name}</h3>
            </a>
            <p class="category-tag">${p.categoryName}</p>
            <p class="price">$<fmt:formatNumber value="${p.price}" minFractionDigits="2"/></p>
            <c:choose>
                <c:when test="${p.stock > 0}"><span class="in-stock">In stock</span></c:when>
                <c:otherwise><span class="out-stock">Out of stock</span></c:otherwise>
            </c:choose>
        </div>
    </c:forEach>
    <c:if test="${empty products}"><p>No products found.</p></c:if>
</div>

<%@ include file="footer.jsp" %>
