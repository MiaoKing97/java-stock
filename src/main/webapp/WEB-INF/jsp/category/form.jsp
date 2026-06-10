<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>分类表单</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="layout">
    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />
    <div class="main">
        <div class="topbar">${empty category ? '新增分类' : '编辑分类'}</div>
        <div class="card form-card">
            <form action="${pageContext.request.contextPath}/category" method="post" onsubmit="return validateCategoryForm()">
                <input type="hidden" name="id" value="${category.id}">
                <div class="form-group">
                    <label>分类名称</label>
                    <input type="text" id="name" name="name" value="${category.name}" placeholder="请输入分类名称">
                </div>
                <div class="form-group">
                    <label>分类描述</label>
                    <textarea name="description" rows="4" placeholder="请输入分类描述">${category.description}</textarea>
                </div>
                <button class="btn btn-primary" type="submit">保存</button>
                <a class="btn" href="${pageContext.request.contextPath}/category?action=list">返回</a>
            </form>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/js/validate.js"></script>
</body>
</html>
