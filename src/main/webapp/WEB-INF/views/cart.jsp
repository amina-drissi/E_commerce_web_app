<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ include file="header.jsp" %>

<h2>Your Cart</h2>

<c:choose>
<c:when test="${empty sessionScope.cart}">
    <p>Your cart is empty. <a href="${pageContext.request.contextPath}/products">Continue shopping</a></p>
</c:when>
<c:otherwise>
    <table class="cart-table">
        <thead>
            <tr><th>Product</th><th>Price</th><th>Quantity</th><th>Subtotal</th><th></th></tr>
        </thead>
        <tbody>
        <c:set var="total" value="${0}"/>
        <c:forEach var="entry" items="${sessionScope.cart}">
            <c:set var="item" value="${entry.value}"/>
            <c:set var="total" value="${total + item.subtotal}"/>
            <tr>
                <td>${item.product.name}</td>
                <td>$<fmt:formatNumber value="${item.product.price}" minFractionDigits="2"/></td>
                <td>
                    <form method="get" action="${pageContext.request.contextPath}/protected/cart" class="inline-form">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="productId" value="${item.product.id}">
                        <input type="number" name="quantity" value="${item.quantity}" min="1" max="${item.product.stock}" class="qty-input">
                        <button type="submit" class="btn-small">Update</button>
                    </form>
                </td>
                <td>$<fmt:formatNumber value="${item.subtotal}" minFractionDigits="2"/></td>
                <td>
                    <a href="${pageContext.request.contextPath}/protected/cart?action=remove&productId=${item.product.id}" class="btn-small btn-danger">Remove</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
    <div class="cart-summary">
        <h3>Total: $<fmt:formatNumber value="${total}" minFractionDigits="2"/></h3>
        <a href="${pageContext.request.contextPath}/protected/checkout" class="btn-primary">Proceed to Checkout</a>
    </div>
</c:otherwise>
</c:choose>

<%@ include file="footer.jsp" %>