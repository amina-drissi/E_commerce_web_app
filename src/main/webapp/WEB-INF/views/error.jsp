<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ include file="header.jsp" %>
<div class="form-card">
    <h2>Something went wrong</h2>
    <p>An unexpected error occurred. Please try again later.</p>
    <a href="${pageContext.request.contextPath}/products" class="btn-primary">Back to shop</a>
</div>
<%@ include file="footer.jsp" %>