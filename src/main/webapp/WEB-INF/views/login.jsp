<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dang nhap portal nhan su</title>
</head>
<body>
<%@ include file="/WEB-INF/views/fragments/header.jsp" %>

<h1>Dang nhap portal nhan su</h1>

<c:if test="${not empty requestScope.errorMessage}">
    <p style="color: red;"><c:out value="${requestScope.errorMessage}"/></p>
</c:if>

<form method="post" action="<c:url value='/login'/>">
    <div>
        <label for="username">Username:</label>
        <input id="username" name="username" type="text" required>
    </div>
    <div>
        <label for="password">Password:</label>
        <input id="password" name="password" type="password" required>
    </div>
    <button type="submit">Dang nhap</button>
</form>

<p>Tai khoan demo: hr_manager/hr123, hr_staff/staff456</p>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>
</body>
</html>
