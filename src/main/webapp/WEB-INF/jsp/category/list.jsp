<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>分类管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="layout">
    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />
    <div class="main">
        <div class="topbar">分类管理</div>
        <div class="card">
            <div class="toolbar">
                <a class="btn btn-primary" href="${pageContext.request.contextPath}/category?action=add">新增分类</a>
            </div>
            <table>
                <tr>
                    <th>ID</th>
                    <th>分类名称</th>
                    <th>描述</th>
                    <th>创建时间</th>
                    <th>操作</th>
                </tr>
                <c:forEach items="${categoryList}" var="category">
                    <tr>
                        <td>${category.id}</td>
                        <td>${category.name}</td>
                        <td>${category.description}</td>
                        <td>${category.createTime}</td>
                        <td>
                            <a class="btn btn-small" href="${pageContext.request.contextPath}/category?action=edit&id=${category.id}">编辑</a>
                            <a class="btn btn-danger btn-small" href="${pageContext.request.contextPath}/category?action=delete&id=${category.id}" onclick="return confirm('确定删除该分类吗？')">删除</a>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </div>
</div>
</body>
</html>
