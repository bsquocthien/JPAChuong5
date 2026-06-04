<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html lang="en" data-bs-theme="dark">
<head>
    <title>Danh sách nhà trọ</title>
</head>
<body>
<%@include file="header.jsp"%>

<main class="container flex-shrink-0">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <div>
            <h3 class="mb-1">Danh sách nhà trọ</h3>
            <div class="text-body-secondary">
                Người dùng: ${user.tenNguoiDung} - Email: ${user.email}
            </div>
        </div>
        <a class="btn btn-secondary" href="index">Trở về</a>
    </div>

    <c:choose>
        <c:when test="${empty listNhaTro}">
            <div class="alert alert-info">
                Người dùng này chưa có nhà trọ.
            </div>
        </c:when>
        <c:otherwise>
            <table class="table table-hover table-bordered align-middle">
                <thead>
                <tr>
                    <th scope="col">ID</th>
                    <th scope="col">Loại hình</th>
                    <th scope="col">Diện tích</th>
                    <th scope="col">Giá phòng</th>
                    <th scope="col">Địa chỉ</th>
                    <th scope="col">Quận</th>
                    <th scope="col">Mô tả</th>
                    <th scope="col">Ngày đăng</th>
                    <th scope="col">Người liên hệ</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="item" items="${listNhaTro}">
                    <tr>
                        <td>${item.idNhaTro}</td>
                        <td>${item.loaiHinhChoThue}</td>
                        <td>${item.dienTich}</td>
                        <td>${item.giaoPhong}</td>
                        <td>${item.diaChi}</td>
                        <td>${item.quan}</td>
                        <td>${item.moTaPhongTro}</td>
                        <td>${item.ngayDangTin}</td>
                        <td>${item.nguoiLienHe}</td>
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
