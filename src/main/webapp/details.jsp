<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Goodbye Friends!</title>
</head>
<body>

<script>
    // Configs
    let liveChatBaseUrl   = document.location.protocol + '//' + 'livechat.fpt.ai/v36/src'
    let LiveChatSocketUrl = 'livechat.fpt.ai:443'
    let FptAppCode        = 'f67872046251b63e57ede4fe1e3a4ec0'
    let FptAppName        = 'Live support'
    // Define custom styles
    let CustomStyles = {
        // header
        headerBackground: 'linear-gradient(86.7deg, #3353a2ff 0.85%, #31b7b7ff 98.94%)',
        headerTextColor: '#ffffffff',
        headerLogoEnable: false,
        headerLogoLink: 'https://chatbot-tools.fpt.ai/livechat-builder/img/Icon-fpt-ai.png',
        headerText: 'Live support',
        // main
        primaryColor: '#6d9ccbff',
        secondaryColor: '#ecececff',
        primaryTextColor: '#ffffffff',
        secondaryTextColor: '#000000DE',
        buttonColor: '#b4b4b4ff',
        buttonTextColor: '#ffffffff',
        bodyBackgroundEnable: false,
        bodyBackgroundLink: '',
        avatarBot: 'https://chatbot-tools.fpt.ai/livechat-builder/img/bot.png',
        sendMessagePlaceholder: 'Enter your message here',
        // float button
        floatButtonLogo: 'https://chatbot-tools.fpt.ai/livechat-builder/img/Icon-fpt-ai.png',
        floatButtonTooltip: 'Bạn cần hỗ trợ?',
        floatButtonTooltipEnable: true,
        // start screen
        customerLogo: 'https://chatbot-tools.fpt.ai/livechat-builder/img/bot.png',
        customerWelcomeText: 'Please input your name',
        customerButtonText: 'Start',
        prefixEnable: false,
        prefixType: 'radio',
        prefixOptions: ["Anh","Chị"],
        prefixPlaceholder: 'Danh xưng',
        // custom css
        css: ''
    }
    // Get bot code from url if FptAppCode is empty
    if (!FptAppCode) {
        let appCodeFromHash = window.location.hash.substr(1)
        if (appCodeFromHash.length === 32) {
            FptAppCode = appCodeFromHash
        }
    }
    // Set Configs
    let FptLiveChatConfigs = {
        appName: FptAppName,
        appCode: FptAppCode,
        themes : '',
        styles : CustomStyles
    }
    // Append Script
    let FptLiveChatScript  = document.createElement('script')
    FptLiveChatScript.id   = 'fpt_ai_livechat_script'
    FptLiveChatScript.src  = liveChatBaseUrl + '/static/fptai-livechat.js'
    document.body.appendChild(FptLiveChatScript)
    // Append Stylesheet
    let FptLiveChatStyles  = document.createElement('link')
    FptLiveChatStyles.id   = 'fpt_ai_livechat_script'
    FptLiveChatStyles.rel  = 'stylesheet'
    FptLiveChatStyles.href = liveChatBaseUrl + '/static/fptai-livechat.css'
    document.body.appendChild(FptLiveChatStyles)
    // Init
    FptLiveChatScript.onload = function () {
        fpt_ai_render_chatbox(FptLiveChatConfigs, liveChatBaseUrl, LiveChatSocketUrl)
    }
</script>

<%@include file="header.jsp"%>
<H1>Details Page!</H1>
<H1>Online account: ${applicationScope.online}</H1>
<form class="row g-3" method="post" action="details">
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
<table class="table table-hover">
    <thead>
    <tr>
        <th scope="col">#</th>
        <th scope="col">Tên người dùng</th>
        <th scope="col">Email</th>
        <th scope="col">Địa chỉ</th>
        <th scope="col" colspan="2"></th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="item" items="${list}">
        <tr>
            <td>${item.idNguoiDung}</td>
            <td>${item.tenNguoiDung}</td>
            <td>${item.email}</td>
            <td>${item.diaChi}</td>
            <td><a class="btn btn-primary" href="details?id=${item.idNguoiDung}">Chi tiết</a></td>
            <td><a class="btn btn-primary" href="useredit?id=${item.idNguoiDung}">Sửa</a></td>
            <td><a class="btn btn-primary" href="userdelete?id=${item.idNguoiDung}">Xóa</a></td>
            <td><a class="btn btn-primary" href="userdanhgia?id=${item.idNguoiDung}">Đánh giá</a></td>
        </tr>
    </c:forEach>
    <tr>
        <td colspan="6">
            <a class="btn btn-primary" href="useradd">Add</a>
        </td>
    </tr>
    </tbody>
</table>

<%@include file="footer.jsp"%>
</body>
</html>
