<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>库存记录</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="layout">
    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />
    <div class="main">
        <div class="topbar">库存记录</div>
        <div class="card">
            <div class="toolbar">
                <a class="btn btn-primary" href="${pageContext.request.contextPath}/stock?action=in">入库</a>
                <a class="btn btn-warning" href="${pageContext.request.contextPath}/stock?action=out">出库</a>
            </div>
            <table>
                <tr>
                    <th>ID</th>
                    <th>商品</th>
                    <th>类型</th>
                    <th>数量</th>
                    <th>操作前库存</th>
                    <th>操作后库存</th>
                    <th>操作人</th>
                    <th>备注</th>
                    <th>时间</th>
                </tr>
                <c:forEach items="${recordList}" var="record">
                    <tr>
                        <td>${record.id}</td>
                        <td>${record.productName}</td>
                        <td>
                            <span class="tag ${record.type == 1 ? 'tag-green' : 'tag-orange'}">${record.typeName}</span>
                        </td>
                        <td>${record.quantity}</td>
                        <td>${record.beforeStock}</td>
                        <td>${record.afterStock}</td>
                        <td>${record.operator}</td>
                        <td>${record.remark}</td>
                        <td>${record.createTime}</td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </div>
</div>
</body>
</html>
