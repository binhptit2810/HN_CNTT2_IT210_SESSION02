<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<header style="margin-bottom: 16px; padding: 8px; border-bottom: 1px solid #ddd;">
    <nav>
        <a href="<c:url value='/employees'/>">Danh sach nhan vien</a>
        |
        <a href="<c:url value='/events/search'/>">Tim su kien</a>
        <c:if test="${sessionScope.role == 'hr_manager'}">
            |
            <span>Quan ly nhan su</span>
        </c:if>
    </nav>

    <c:if test="${not empty sessionScope.loggedUser}">
        <p>
            Xin chao, <c:out value="${sessionScope.loggedUser}"/> -
            Vai tro: <c:out value="${sessionScope.role}"/>
        </p>
        <form method="post" action="<c:url value='/logout'/>">
            <button type="submit">Dang xuat</button>
        </form>
    </c:if>
</header>

