<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chi tiet nhan vien</title>
</head>
<body>
<%@ include file="/WEB-INF/views/fragments/header.jsp" %>
<fmt:setLocale value="vi_VN"/>

<h1>Chi tiet nhan vien</h1>

<table>
    <tr><td>Ma NV</td><td><c:out value="${employee.code}"/></td></tr>
    <tr><td>Ho ten</td><td><c:out value="${employee.fullName}"/></td></tr>
    <tr><td>Phong ban</td><td><c:out value="${employee.department}"/></td></tr>
    <tr>
        <td>Luong</td>
        <td>
            <c:choose>
                <c:when test="${sessionScope.role == 'hr_manager'}">
                    <fmt:formatNumber value="${employee.salary}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                </c:when>
                <c:otherwise>***</c:otherwise>
            </c:choose>
        </td>
    </tr>
    <tr><td>Ngay vao lam</td><td><fmt:formatDate value="${employee.joinDate}" pattern="dd/MM/yyyy"/></td></tr>
    <tr><td>Trang thai</td><td><c:out value="${employee.status}"/></td></tr>
</table>

<p><a href="<c:url value='/employees'/>">Quay lai</a></p>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>
</body>
</html>

