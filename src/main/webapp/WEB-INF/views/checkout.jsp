<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ include file="header.jsp" %>

<h2>Checkout</h2>
<c:if test="${error != null}"><div class="alert alert-error">${error}</div></c:if>

<div class="checkout-layout">
    <table class="cart-table">
        <thead><tr><th>Product</th><th>Qty</th><th>Subtotal</th></tr></thead>
        <tbody>
        <c:set var="total" value="${0}"/>
        <c:forEach var="entry" items="${sessionScope.cart}">
            <c:set var="item" value="${entry.value}"/>
            <c:set var="total" value="${total + item.subtotal}"/>
            <tr>
                <td>${item.product.name}</td>
                <td>${item.quantity}</td>
                <td>$<fmt:formatNumber value="${item.subtotal}" minFractionDigits="2"/></td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
    <h3>Total: $<fmt:formatNumber value="${total}" minFractionDigits="2"/></h3>

    <form method="post" action="${pageContext.request.contextPath}/protected/checkout" class="form-card">
        <label>Shipping Address</label>
        <input type="text" name="shippingAddress" value="${sessionScope.user.address}" required>
        <p class="payment-note">Payment method: <strong>Cash on Delivery</strong></p>
        <button type="submit" class="btn-primary">Place Order</button>
    </form>
</div>

<%@ include file="footer.jsp" %>