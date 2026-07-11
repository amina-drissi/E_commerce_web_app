<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="form-card">
    <h2>${product != null ? 'Edit Product' : 'New Product'}</h2>
    <form method="post" action="${pageContext.request.contextPath}/admin/products">
        <c:if test="${product != null}">
            <input type="hidden" name="id" value="${product.id}">
        </c:if>

        <label>Name</label>
        <input type="text" name="name" value="${product.name}" required>

        <label>Description</label>
        <textarea name="description" rows="4">${product.description}</textarea>

        <label>Price</label>
        <input type="number" step="0.01" name="price" value="${product.price}" required>

        <label>Image URL</label>
        <input type="text" name="imageUrl" value="${product.imageUrl}">

        <label>Stock</label>
        <input type="number" name="stock" value="${product.stock}" required>

        <label>Category</label>
        <select name="categoryId" required>
            <c:forEach var="cat" items="${categories}">
                <option value="${cat.id}" ${product != null && product.categoryId == cat.id ? 'selected' : ''}>${cat.name}</option>
            </c:forEach>
        </select>

        <button type="submit" class="btn-primary">Save Product</button>
    </form>
</div>

<%@ include file="../footer.jsp" %>