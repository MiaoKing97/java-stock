<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商品表单</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="layout">
    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />
    <div class="main">
        <div class="topbar">${empty product ? '新增商品' : '编辑商品'}</div>
        <div class="card form-card">
            <form action="${pageContext.request.contextPath}/product" method="post" onsubmit="return validateProductForm()">
                <input type="hidden" name="id" value="${product.id}">
                <div class="form-group">
                    <label>商品名称</label>
                    <input type="text" id="name" name="name" value="${product.name}" placeholder="请输入商品名称">
                </div>
                <div class="form-group">
                    <label>商品编码</label>
                    <input type="text" id="code" name="code" value="${product.code}" placeholder="请输入商品编码">
                </div>
                <div class="form-group">
                    <label>商品分类</label>
                    <select id="categoryId" name="categoryId">
                        <option value="">请选择分类</option>
                        <c:forEach items="${categoryList}" var="category">
                            <option value="${category.id}" ${product.categoryId == category.id ? 'selected' : ''}>${category.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label>单价</label>
                    <input type="number" step="0.01" min="0" id="price" name="price" value="${empty product.price ? '0.00' : product.price}">
                </div>
                <div class="form-group">
                    <label>库存</label>
                    <input type="number" min="0" id="stock" name="stock" value="${empty product.stock ? '0' : product.stock}">
                </div>
                <div class="form-group">
                    <label>单位</label>
                    <input type="text" id="unit" name="unit" value="${product.unit}" placeholder="如：个、台、箱">
                </div>
                <div class="form-group">
                    <label>商品描述</label>
                    <textarea name="description" rows="4">${product.description}</textarea>
                </div>
                <button class="btn btn-primary" type="submit">保存</button>
                <a class="btn" href="${pageContext.request.contextPath}/product?action=list">返回</a>
            </form>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/js/validate.js"></script>
</body>
</html>
