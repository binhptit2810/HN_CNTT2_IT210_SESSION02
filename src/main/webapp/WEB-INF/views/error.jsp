<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Loi he thong</title>
</head>
<body>

<h1>Da co loi xay ra</h1>
<p><c:out value="${requestScope.errorMessage}"/></p>
<p><a href="<c:url value='/employees'/>">Quay ve danh sach nhan vien</a></p>

</body>
</html>
