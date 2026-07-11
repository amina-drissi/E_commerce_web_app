<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<h2>Manage Categories</h2>

<form method="post" action="${pageContext.request.contextPath}/admin/categories" class="inline-form">
    <input type="text" name="name" placeholder="New category name" required>
    <button type="submit" class="btn-primary">Add</button>
</form>

<table class="cart-table">
    <thead><tr><th>Name</th><th></th></tr></thead>
    <tbody>
    <c:forEach var="cat" items="${categories}">
        <tr>
            <td>${cat.name}</td>
            <td><a href="${pageContext.request.contextPath}/admin/categories?action=delete&id=${cat.id}"
                   onclick="return confirm('Delete this category?');" class="text-danger">Delete</a></td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<%@ include file="../footer.jsp" %>