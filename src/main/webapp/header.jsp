<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<link rel="canonical" href="https://getbootstrap.com/docs/5.3/examples/headers/" />
<script src="${pageContext.request.contextPath}/assets/js/color-modes.js"></script>
<link href="${pageContext.request.contextPath}/assets/dist/css/bootstrap.min.css" rel="stylesheet" />
<meta name="theme-color" content="#712cf9" />

<style>
    html,
    body {
        min-height: 100vh;
    }

    body {
        display: flex;
        flex-direction: column;
        margin: 0;
    }

    .bi {
        vertical-align: -0.125em;
        fill: currentColor;
    }
</style>

<div class="container flex-shrink-0">
    <header class="d-flex flex-wrap justify-content-center py-3 mb-4 border-bottom">
        <a
                href="${pageContext.request.contextPath}/"
                class="d-flex align-items-center mb-3 mb-md-0 me-md-auto link-body-emphasis text-decoration-none"
        >
            <svg class="bi me-2" width="40" height="32" aria-hidden="true">
                <use xlink:href="#bootstrap"></use>
            </svg>
            <span class="fs-4">Simple header</span>
        </a>

        <ul class="nav nav-pills">
            <li class="nav-item">
                <a href="${pageContext.request.contextPath}/" class="nav-link active" aria-current="page">Home</a>
            </li>
            <li class="nav-item"><a href="#" class="nav-link">Features</a></li>
            <li class="nav-item"><a href="#" class="nav-link">Pricing</a></li>
            <li class="nav-item"><a href="#" class="nav-link">FAQs</a></li>
            <li class="nav-item"><a href="#" class="nav-link">About</a></li>
            <li class="nav-item"><a href="logout" class="nav-link">${sessionScope.user.tenNguoiDung}</a></li>
        </ul>
    </header>
</div>
