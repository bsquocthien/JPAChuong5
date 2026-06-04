<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html lang="en" data-bs-theme="dark">
<head>
    <title>Thông tin tài khoản người dùng</title>
</head>
<body>
<%@include file="header.jsp"%>
<form class="row g-3" method="post" action="goodbye">
    <div class="col-md-6">
        <label for="inputID" class="form-label">ID</label>
        <input type="text" class="form-control" name ="inputID" value=${user.idNguoiDung} readonly>
    </div>
    <div class="col-md-6">
        <label for="inputName" class="form-label">Tên người dùng</label>
        <input type="text" class="form-control" name ="inputName" value="${user.tenNguoiDung}" readonly>
    </div>

    <div class="col-md-6">
        <label for="inputEmail" class="form-label">Email</label>
        <input type="email" class="form-control" name ="inputEmail" value=${user.email} readonly>
    </div>

    <div class="col-md-6">
        <label for="inputPassword" class="form-label">Password</label>
        <input type="password" class="form-control" name ="inputPassword">
    </div>
    <div class="col-12">
        <label for="inputAddress" class="form-label">Địa chỉ</label>
        <input type="text" class="form-control" name="inputAddress" value="${user.diaChi}" readonly>
    </div>
    <div class="col-12">
        <label for="inputDistrict" class="form-label">Quận</label>
        <input type="text" class="form-control" name="inputDistrict" value="${user.quan}" readonly>
    </div>
    <div class="col-md-4">
        <label for="inputGender" class="form-label">Giới tính</label>
        <select name="inputGender" class="form-select">
            <option ${ user.gioiTinh == "Nam" ? "Selected" : ""}>Nam</option>
            <option ${ user.gioiTinh == "Nữ"  ? "Selected" : ""}>Nữ</option>
        </select>
    </div>
    <div class="col-md-2">
        <label for="inputPhone" class="form-label">SĐT</label>
        <input type="text" class="form-control" name="inputPhone" value=${user.sdt} readonly>
    </div>
    <div class="col-12">
        <button type="submit" class="btn btn-primary">Trở về</button>
    </div>
</form>
</body>
<%@include file="footer.jsp"%>
</html>
