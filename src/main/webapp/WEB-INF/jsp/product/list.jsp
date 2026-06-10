<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商品管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="layout">
    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />
    <div class="main">
        <div class="topbar">商品管理</div>
        <div class="card">
            <div class="toolbar">
                <a class="btn btn-primary" href="${pageContext.request.contextPath}/product?action=add">新增商品</a>
                <form class="search-form" action="${pageContext.request.contextPath}/product" method="get">
                    <input type="hidden" name="action" value="list">
                    <input type="text" name="keyword" value="${keyword}" placeholder="按名称或编码搜索">
                    <button class="btn" type="submit">搜索</button>
                </form>
            </div>
            <table>
                <tr>
                    <th>ID</th>
                    <th>编码</th>
                    <th>名称</th>
                    <th>分类</th>
                    <th>单价</th>
                    <th>库存</th>
                    <th>单位</th>
                    <th>操作</th>
                </tr>
                <c:forEach items="${productList}" var="product">
                    <tr>
                        <td>${product.id}</td>
                        <td>${product.code}</td>
                        <td>${product.name}</td>
                        <td>${product.categoryName}</td>
                        <td>${product.price}</td>
                        <td><span class="stock-num">${product.stock}</span></td>
                        <td>${product.unit}</td>
                        <td>
                            <a class="btn btn-small" href="${pageContext.request.contextPath}/product?action=edit&id=${product.id}">编辑</a>
                            <a class="btn btn-danger btn-small" href="${pageContext.request.contextPath}/product?action=delete&id=${product.id}" onclick="return confirm('确定删除该商品吗？')">删除</a>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </div>
</div>
</body>
</html>
