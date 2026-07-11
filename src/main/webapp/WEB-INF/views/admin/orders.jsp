<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ include file="../header.jsp" %>

<h2>All Orders</h2>
<table class="cart-table">
    <thead><tr><th>Order #</th><th>User ID</th><th>Date</th><th>Total</th><th>Status</th></tr></thead>
    <tbody>
    <c:forEach var="o" items="${orders}">
        <tr>
            <td>#${o.id}</td>
            <td>${o.userId}</td>
            <td><fmt:formatDate value="${o.orderDate}" pattern="dd MMM yyyy HH:mm"/></td>
            <td>$<fmt:formatNumber value="${o.totalAmount}" minFractionDigits="2"/></td>
            <td>
                <form method="post" action="${pageContext.request.contextPath}/admin/orders" class="inline-form">
                    <input type="hidden" name="orderId" value="${o.id}">
                    <select name="status">
                        <option value="PENDING" ${o.status == 'PENDING' ? 'selected' : ''}>PENDING</option>
                        <option value="SHIPPED" ${o.status == 'SHIPPED' ? 'selected' : ''}>SHIPPED</option>
                        <option value="DELIVERED" ${o.status == 'DELIVERED' ? 'selected' : ''}>DELIVERED</option>
                    </select>
                    <button type="submit" class="btn-small">Update</button>
                </form>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<%@ include file="../footer.jsp" %>