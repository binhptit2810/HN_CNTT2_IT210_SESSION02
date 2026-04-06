<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Danh sach nhan vien</title>
    <style>
        table, th, td { border: 1px solid #444; border-collapse: collapse; padding: 6px; }
        .status-working { color: #188038; font-weight: bold; }
        .status-leave { color: #d97900; font-weight: bold; }
        .status-probation { color: #0b57d0; font-weight: bold; }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/fragments/header.jsp" %>
<fmt:setLocale value="vi_VN"/>

<h1>Danh sach nhan vien</h1>

<table>
    <tr>
        <th>STT</th>
        <th>Ma NV</th>
        <th>Ho ten</th>
        <th>Phong ban</th>
        <th>Luong</th>
        <th>Ngay vao lam</th>
        <th>Trang thai</th>
        <th>Thao tac</th>
    </tr>
    <c:forEach var="emp" items="${employees}" varStatus="status">
        <tr>
            <td>${status.count}</td>
            <td><c:out value="${emp.code}"/></td>
            <td><c:out value="${emp.fullName}"/></td>
            <td><c:out value="${emp.department}"/></td>
            <td><fmt:formatNumber value="${emp.salary}" type="currency" currencyCode="VND" maxFractionDigits="0"/></td>
            <td><fmt:formatDate value="${emp.joinDate}" pattern="dd/MM/yyyy"/></td>
            <td>
                <c:choose>
                    <c:when test="${emp.status == 'Dang lam'}"><span class="status-working">Dang lam</span></c:when>
                    <c:when test="${emp.status == 'Nghi phep'}"><span class="status-leave">Nghi phep</span></c:when>
                    <c:otherwise><span class="status-probation">Thu viec</span></c:otherwise>
                </c:choose>
            </td>
            <td>
                <c:url var="detailUrl" value="/employees/${emp.code}"/>
                <a href="${detailUrl}">Xem chi tiet</a>
            </td>
        </tr>
    </c:forEach>
</table>

<p>
    Tong luong phong Ky thuat:
    <strong><fmt:formatNumber value="${technicalTotalSalary}" type="currency" currencyCode="VND" maxFractionDigits="0"/></strong>
</p>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>
</body>
</html>

