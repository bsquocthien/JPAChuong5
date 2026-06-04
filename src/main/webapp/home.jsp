<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 5/22/2026
  Time: 2:48 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Home Page</title>
</head>
<body>
    Welcome's to Home Page

    <table>
        <tr>
            <th>Name</th>
            <th>Email</th>
        </tr>
        <tbody>
<c:forEach items="${list}" var="user">
    <tr>
        <td>${user.idNguoiDung}</td>
        <td>${user.email}</td>
    </tr>
</c:forEach>
        </tbody>
    </table>
</body>
</html>
