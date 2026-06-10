<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="sidebar">
    <h2>仓库管理</h2>
    <a href="${pageContext.request.contextPath}/home">系统首页</a>
    <a href="${pageContext.request.contextPath}/category?action=list">分类管理</a>
    <a href="${pageContext.request.contextPath}/product?action=list">商品管理</a>
    <a href="${pageContext.request.contextPath}/stock?action=in">商品入库</a>
    <a href="${pageContext.request.contextPath}/stock?action=out">商品出库</a>
    <a href="${pageContext.request.contextPath}/stock?action=list">库存记录</a>
    <a href="${pageContext.request.contextPath}/login?action=logout">退出登录</a>
</div>
