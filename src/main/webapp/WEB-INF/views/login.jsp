<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="header.jsp" %>

<div class="form-card">
    <h2>Login</h2>
    <c:if test="${sessionScope.successMessage != null}">
        <div class="alert alert-success">${sessionScope.successMessage}</div>
        <c:remove var="successMessage" scope="session"/>
    </c:if>
    <c:if test="${error != null}"><div class="alert alert-error">${error}</div></c:if>

    <form method="post" action="${pageContext.request.contextPath}/login">
        <label>Email</label>
        <input type="email" name="email" value="${email}" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <button type="submit" class="btn-primary">Login</button>
    </form>
    <p>No account yet? <a href="${pageContext.request.contextPath}/register">Register here</a></p>
</div>

<%@ include file="footer.jsp" %>