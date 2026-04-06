<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Report</title>
    <style>
        table, th, td { border: 1px solid #444; border-collapse: collapse; padding: 6px; }
        .good { color: #1f7a1f; }
        .mid { color: #8a6d00; }
        .bad { color: #b30000; }
    </style>
</head>
<body>
<h1>Student Score Report</h1>

<%-- Internal note: always escape user-controlled input with c:out. --%>
<p>
    Search keyword:
    <c:choose>
        <c:when test="${empty keyword}">(all)</c:when>
        <c:otherwise><c:out value="${keyword}"/></c:otherwise>
    </c:choose>
</p>
<p>Generated at: ${generatedAt}</p>

<c:choose>
    <c:when test="${empty reports}">
        <p>No report data found.</p>
    </c:when>
    <c:otherwise>
        <table>
            <tr>
                <th>Student ID</th>
                <th>Student Name</th>
                <th>Subject</th>
                <th>Score</th>
                <th>Classification</th>
            </tr>
            <c:forEach var="row" items="${reports}">
                <tr>
                    <td><c:out value="${row.studentId}"/></td>
                    <td><c:out value="${row.studentName}"/></td>
                    <td><c:out value="${row.subject}"/></td>
                    <td>${row.score}</td>
                    <td>
                        <c:choose>
                            <c:when test="${row.score >= 8}"><span class="good">Good</span></c:when>
                            <c:when test="${row.score >= 5}"><span class="mid">Average</span></c:when>
                            <c:otherwise><span class="bad">Need Improvement</span></c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:otherwise>
</c:choose>

<p><a href="${pageContext.request.contextPath}/welcome">Go to Welcome</a></p>
</body>
</html>

