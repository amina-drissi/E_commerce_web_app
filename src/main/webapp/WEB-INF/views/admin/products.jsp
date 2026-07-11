<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ include file="../header.jsp" %>

<div class="admin-toolbar">
    <h2>Manage Products</h2>
    <a href="${pageContext.request.contextPath}/admin/products?action=new" class="btn-primary">+ Add Product</a>
    <a href="${pageContext.request.contextPath}/admin/categories" class="btn-outline">Manage Categories</a>
    <a href="${pageContext.request.contextPath}/admin/orders" class="btn-outline">View Orders</a>
</div>

<table class="cart-table">
    <thead><tr><th>Name</th><th>Category</th><th>Price</th><th>Stock</th><th></th></tr></thead>
    <tbody>
    <c:forEach var="p" items="${products}">
        <tr>
            <td>${p.name}</td>
            <td>${p.categoryName}</td>
            <td>$<fmt:formatNumber value="${p.price}" minFractionDigits="2"/></td>
            <td>${p.stock}</td>
            <td>
                <a href="${pageContext.request.contextPath}/admin/products?action=edit&id=${p.id}">Edit</a> |
                <a href="${pageContext.request.contextPath}/admin/products?action=delete&id=${p.id}"
                   onclick="return confirm('Delete this product?');" class="text-danger">Delete</a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<%@ include file="../footer.jsp" %>