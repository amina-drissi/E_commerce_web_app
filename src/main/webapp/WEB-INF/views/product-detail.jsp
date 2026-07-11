<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ include file="header.jsp" %>

<div class="detail-card">
    <img src="${product.imageUrl}" alt="${product.name}" class="detail-img">
    <div class="detail-info">
        <h2>${product.name}</h2>
        <p class="category-tag">${product.categoryName}</p>
        <p class="detail-desc">${product.description}</p>
        <p class="price">$<fmt:formatNumber value="${product.price}" minFractionDigits="2"/></p>

        <c:choose>
            <c:when test="${product.stock > 0}">
                <p class="in-stock">${product.stock} in stock</p>
                <c:choose>
                    <c:when test="${sessionScope.user != null}">
                        <form method="get" action="${pageContext.request.contextPath}/protected/cart" class="add-cart-form">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="productId" value="${product.id}">
                            <label>Quantity</label>
                            <input type="number" name="quantity" value="1" min="1" max="${product.stock}">
                            <button type="submit" class="btn-primary">Add to Cart</button>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <p><a href="${pageContext.request.contextPath}/login">Login</a> to add this to your cart.</p>
                    </c:otherwise>
                </c:choose>
            </c:when>
            <c:otherwise>
                <p class="out-stock">Currently out of stock</p>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<%@ include file="footer.jsp" %>