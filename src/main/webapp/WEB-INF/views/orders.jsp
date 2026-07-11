<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ include file="header.jsp" %>

<h2>My Orders</h2>
<c:choose>
<c:when test="${empty orders}">
    <p>You haven't placed any orders yet.</p>
</c:when>
<c:otherwise>
    <table class="cart-table">
        <thead><tr><th>Order #</th><th>Date</th><th>Status</th><th>Total</th><th></th></tr></thead>
        <tbody>
        <c:forEach var="o" items="${orders}">
            <tr>
                <td>#${o.id}</td>
                <td><fmt:formatDate value="${o.orderDate}" pattern="dd MMM yyyy HH:mm"/></td>
                <td><span class="status-badge status-${o.status}">${o.status}</span></td>
                <td>$<fmt:formatNumber value="${o.totalAmount}" minFractionDigits="2"/></td>
                <td><a href="${pageContext.request.contextPath}/protected/orders?id=${o.id}">View</a></td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</c:otherwise>
</c:choose>

<%@ include file="footer.jsp" %>