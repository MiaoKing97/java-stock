<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>仓库管理系统 - 登录</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="login-body">
<div class="login-box">
    <h2>仓库管理系统</h2>
    <form action="${pageContext.request.contextPath}/login" method="post" onsubmit="return validateLoginForm()">
        <div class="form-group">
            <label>用户名</label>
            <input type="text" id="username" name="username" placeholder="请输入用户名">
        </div>
        <div class="form-group">
            <label>密码</label>
            <input type="password" id="password" name="password" placeholder="请输入密码">
        </div>
        <div class="error-msg">${error}</div>
        <button type="submit" class="btn btn-primary btn-block">登录</button>
        <p class="tip">默认账号：admin / admin123</p>
    </form>
</div>
<script src="${pageContext.request.contextPath}/js/validate.js"></script>
</body>
</html>
