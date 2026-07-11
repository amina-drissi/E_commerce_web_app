<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ include file="header.jsp" %>

<h2>Order #${order.id}</h2>
<p>Status: <span class="status-badge status-${order.status}">${order.status}</span></p>
<p>Placed on <fmt:formatDate value="${order.orderDate}" pattern="dd MMM yyyy HH:mm"/></p>
<p>Shipping to: ${order.shippingAddress}</p>
<p>Payment method: Cash on Delivery</p>

<table class="cart-table">
    <thead><tr><th>Product</th><th>Qty</th><th>Unit Price</th><th>Subtotal</th></tr></thead>
    <tbody>
    <c:forEach var="item" items="${order.items}">
        <tr>
            <td>${item.productName}</td>
            <td>${item.quantity}</td>
            <td>$<fmt:formatNumber value="${item.unitPrice}" minFractionDigits="2"/></td>
            <td>$<fmt:formatNumber value="${item.subtotal}" minFractionDigits="2"/></td>
        </tr>
    </c:forEach>
    </tbody>
</table>
<h3>Total: $<fmt:formatNumber value="${order.totalAmount}" minFractionDigits="2"/></h3>

<%@ include file="footer.jsp" %>