<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商品出库</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="layout">
    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />
    <div class="main">
        <div class="topbar">商品出库</div>
        <div class="card form-card">
            <c:if test="${not empty param.error}">
                <div class="error-msg">${param.error}</div>
            </c:if>
            <form action="${pageContext.request.contextPath}/stock" method="post" onsubmit="return validateStockForm()">
                <input type="hidden" name="type" value="2">
                <div class="form-group">
                    <label>选择商品</label>
                    <select id="productId" name="productId">
                        <option value="">请选择商品</option>
                        <c:forEach items="${productList}" var="product">
                            <option value="${product.id}">${product.name}（当前库存：${product.stock}${product.unit}）</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label>出库数量</label>
                    <input type="number" min="1" id="quantity" name="quantity" placeholder="请输入出库数量">
                </div>
                <div class="form-group">
                    <label>备注</label>
                    <textarea name="remark" rows="4" placeholder="请输入备注"></textarea>
                </div>
                <button class="btn btn-warning" type="submit">确认出库</button>
                <a class="btn" href="${pageContext.request.contextPath}/stock?action=list">返回</a>
            </form>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/js/validate.js"></script>
</body>
</html>
