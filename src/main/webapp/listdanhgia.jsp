<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html lang="en" data-bs-theme="dark">
<head>
    <title>Danh sách đánh giá</title>
</head>
<body>
<%@include file="header.jsp"%>

<main class="container flex-shrink-0">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <div>
            <h3 class="mb-1">Danh sách đánh giá</h3>
            <div class="text-body-secondary">
                Người dùng: ${user.tenNguoiDung} - Email: ${user.email}
            </div>
        </div>
        <a class="btn btn-secondary" href="index">Trở về</a>
    </div>

    <c:choose>
        <c:when test="${empty listDanhGia}">
            <div class="alert alert-info">
                Người dùng này chưa có đánh giá.
            </div>
        </c:when>
        <c:otherwise>
            <table class="table table-hover table-bordered align-middle">
                <thead>
                <tr>
                    <th scope="col">ID đánh giá</th>
                    <th scope="col">ID nhà trọ</th>
                    <th scope="col">Điểm</th>
                    <th scope="col">Nội dung</th>
                    <th scope="col">Ngày đánh giá</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="item" items="${listDanhGia}">
                    <tr>
                        <td>${item.idDanhGia}</td>
                        <td>${item.idNhaTro}</td>
                        <td>${item.danhGia}</td>
                        <td>${item.noiDungDanhGia}</td>
                        <td>${item.ngayDanhGia}</td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>
</main>

<%@include file="footer.jsp"%>
</body>
</html>
