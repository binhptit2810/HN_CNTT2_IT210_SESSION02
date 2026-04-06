<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Session 02 Demo</title>
</head>
<body>
<h1>Session 02</h1>
<p><a href="<c:url value='/welcome'/>">Bai 1 - Chao mung</a></p>
<p><a href="<c:url value='/report'/>">Bai 2 - Bao cao JSP</a></p>
<p><a href="<c:url value='/login'/>">Bai 3 - Quan ly don hang</a></p>
<p><a href="<c:url value='/events/search'/>">Bai 4 - Tim kiem su kien</a></p>
<p><a href="<c:url value='/employees'/>">Bai 5 - Portal nhan su</a></p>
</body>
</html>