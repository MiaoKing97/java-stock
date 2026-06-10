<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>仓库管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="layout">
    <div class="sidebar">
        <h2>仓库管理</h2>
        <a class="active" href="${pageContext.request.contextPath}/home">系统首页</a>
        <a href="${pageContext.request.contextPath}/category?action=list">分类管理</a>
        <a href="${pageContext.request.contextPath}/product?action=list">商品管理</a>
        <a href="${pageContext.request.contextPath}/stock?action=in">商品入库</a>
        <a href="${pageContext.request.contextPath}/stock?action=out">商品出库</a>
        <a href="${pageContext.request.contextPath}/stock?action=list">库存记录</a>
        <a href="${pageContext.request.contextPath}/login?action=logout">退出登录</a>
    </div>
    <div class="main">
        <div class="topbar">
            <span>系统首页</span>
            <span class="welcome">欢迎您，${sessionScope.loginUser.realName}</span>
        </div>

        <div class="dashboard-grid">
            <div class="stat-card blue">
                <div class="stat-title">商品总数</div>
                <div class="stat-value">${productCount}</div>
                <div class="stat-desc">当前系统已登记商品</div>
            </div>
            <div class="stat-card green">
                <div class="stat-title">分类数量</div>
                <div class="stat-value">${categoryCount}</div>
                <div class="stat-desc">商品分类覆盖范围</div>
            </div>
            <div class="stat-card orange">
                <div class="stat-title">库存总量</div>
                <div class="stat-value">${totalStock}</div>
                <div class="stat-desc">所有商品库存合计</div>
            </div>
            <div class="stat-card purple">
                <div class="stat-title">库存记录</div>
                <div class="stat-value">${recordCount}</div>
                <div class="stat-desc">累计入库/出库操作</div>
            </div>
        </div>

        <div class="home-panels">
            <div class="card">
                <h2>低库存提醒</h2>
                <p class="muted">库存小于等于 30 的商品会显示在这里，便于及时补货。</p>
                <table>
                    <tr>
                        <th>商品编码</th>
                        <th>商品名称</th>
                        <th>分类</th>
                        <th>当前库存</th>
                        <th>操作</th>
                    </tr>
                    <c:forEach items="${lowStockList}" var="product">
                        <tr>
                            <td>${product.code}</td>
                            <td>${product.name}</td>
                            <td>${product.categoryName}</td>
                            <td><span class="danger-text">${product.stock}${product.unit}</span></td>
                            <td>
                                <a class="btn btn-small btn-primary" href="${pageContext.request.contextPath}/stock?action=in">去入库</a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty lowStockList}">
                        <tr>
                            <td colspan="5" class="empty-text">暂无低库存商品</td>
                        </tr>
                    </c:if>
                </table>
            </div>

            <div class="card quick-card">
                <h2>快捷操作</h2>
                <div class="quick-actions">
                    <a href="${pageContext.request.contextPath}/product?action=add">新增商品</a>
                    <a href="${pageContext.request.contextPath}/category?action=add">新增分类</a>
                    <a href="${pageContext.request.contextPath}/stock?action=in">商品入库</a>
                    <a href="${pageContext.request.contextPath}/stock?action=out">商品出库</a>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
