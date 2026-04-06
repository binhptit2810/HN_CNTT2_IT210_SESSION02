<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
    <title>Tim kiem su kien</title>
    <style>
        table, th, td { border: 1px solid #444; border-collapse: collapse; padding: 6px; }
        .sold-out { color: #c40000; font-weight: bold; }
        .low-stock { color: #d97900; font-weight: bold; }
        .in-stock { color: #188038; }
        .disabled-link { color: #888; text-decoration: none; pointer-events: none; cursor: not-allowed; }
        .badge-free { color: #0b57d0; font-weight: bold; }
    </style>
</head>
<body>
<h1>Ket qua tim kiem cho: <c:out value="${keyword}"/></h1>
<p>Tim thay <c:out value="${fn:length(events)}"/> su kien</p>

<c:if test="${empty events}">
    <p>Khong tim thay su kien nao phu hop.</p>
</c:if>

<c:if test="${not empty events}">
    <table>
        <tr>
            <th>STT</th>
            <th>Ten su kien</th>
            <th>Ngay to chuc</th>
            <th>Gia ve</th>
            <th>Ve con lai</th>
            <th>Thao tac</th>
        </tr>
        <c:forEach var="event" items="${events}" varStatus="status">
            <tr>
                <td>${status.count}</td>
                <td><c:out value="${event.name}"/></td>
                <td><c:out value="${event.eventDate}"/></td>
                <td>
                    <c:choose>
                        <c:when test="${event.price == 0}">
                            <span class="badge-free">MIEN PHI</span>
                        </c:when>
                        <c:otherwise>
                            <fmt:formatNumber value="${event.price}" pattern="#,##0"/> VND
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:choose>
                        <c:when test="${event.remainingTickets == 0}">
                            <span class="sold-out">HET VE</span>
                        </c:when>
                        <c:when test="${event.remainingTickets < 10}">
                            <span class="low-stock">Sap het (con ${event.remainingTickets} ve)</span>
                        </c:when>
                        <c:otherwise>
                            <span class="in-stock">${event.remainingTickets}</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:url var="bookUrl" value="/events/${event.id}/book"/>
                    <c:choose>
                        <c:when test="${event.remainingTickets == 0}">
                            <span class="disabled-link">Dat ve</span>
                        </c:when>
                        <c:otherwise>
                            <a href="${bookUrl}">Dat ve</a>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </table>
</c:if>

<c:if test="${not empty events and not empty events[0]}">
    <p>Su kien dau tien: <c:out value="${fn:toUpperCase(events[0].name)}"/></p>
</c:if>
<p>Do dai tu khoa: <c:out value="${fn:length(keyword)}"/> ky tu</p>

<p><a href="${pageContext.request.contextPath}/index.jsp">Ve trang chu</a></p>
</body>
</html>

