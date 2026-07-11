<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="header.jsp" %>

<div class="form-card">
    <h2>Create an Account</h2>
    <c:if test="${error != null}"><div class="alert alert-error">${error}</div></c:if>

    <form method="post" action="${pageContext.request.contextPath}/register">
        <label>Full Name</label>
        <input type="text" name="fullName" value="${fullName}" required>

        <label>Email</label>
        <input type="email" name="email" value="${email}" required>

        <label>Password</label>
        <input type="password" name="password" required>
        <small>At least 8 characters, with an uppercase letter, a lowercase letter, a number, and a special character.</small>

        <label>Confirm Password</label>
        <input type="password" name="confirmPassword" required>

        <label>Address</label>
        <input type="text" name="address" value="${address}" required>

        <button type="submit" class="btn-primary">Register</button>
    </form>
    <p>Already have an account? <a href="${pageContext.request.contextPath}/login">Login here</a></p>
</div>

<%@ include file="footer.jsp" %>