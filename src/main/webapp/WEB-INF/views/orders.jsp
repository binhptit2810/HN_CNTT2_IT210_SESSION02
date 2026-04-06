<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Orders</title>
    <style>
        table, th, td { border: 1px solid #444; border-collapse: collapse; padding: 6px; }
    </style>
</head>
<body>
<fmt:setLocale value="vi_VN"/>

<h1>Danh sach don hang</h1>
<p>Xin chao, <c:out value="${sessionScope.loggedUser}"/>! Vai tro: <c:out value="${sessionScope.role}"/></p>

<c:choose>
    <c:when test="${empty requestScope.orders}">
        <p>Khong co du lieu don hang.</p>
    </c:when>
    <c:otherwise>
        <table>
            <tr>
                <th>Ma don</th>
                <th>San pham</th>
                <th>Tong tien</th>
                <th>Ngay dat</th>
            </tr>
            <c:forEach var="order" items="${requestScope.orders}">
                <tr>
                    <td><c:out value="${order.orderCode}"/></td>
                    <td><c:out value="${order.productName}"/></td>
                    <td><fmt:formatNumber value="${order.totalAmount}" type="currency" currencyCode="VND" maxFractionDigits="0"/></td>
                    <td><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></td>
                </tr>
            </c:forEach>
        </table>
    </c:otherwise>
</c:choose>

<p>Tong luot xem don hang toan he thong: <c:out value="${applicationScope.totalViewCount}"/></p>
<form method="post" action="<c:url value='/logout'/>">
    <button type="submit">Dang xuat</button>
</form>
</body>
</html>
