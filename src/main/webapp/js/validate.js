// 登录表单校验
function validateLoginForm() {
    var username = document.getElementById('username').value.trim();
    var password = document.getElementById('password').value.trim();
    if (username === '') {
        alert('请输入用户名');
        return false;
    }
    if (password === '') {
        alert('请输入密码');
        return false;
    }
    return true;
}

// 分类表单校验
function validateCategoryForm() {
    var name = document.getElementById('name').value.trim();
    if (name === '') {
        alert('请输入分类名称');
        return false;
    }
    return true;
}

// 商品表单校验
function validateProductForm() {
    var name = document.getElementById('name').value.trim();
    var code = document.getElementById('code').value.trim();
    var categoryId = document.getElementById('categoryId').value;
    var price = document.getElementById('price').value;
    var stock = document.getElementById('stock').value;
    var unit = document.getElementById('unit').value.trim();

    if (name === '') {
        alert('请输入商品名称');
        return false;
    }
    if (code === '') {
        alert('请输入商品编码');
        return false;
    }
    if (categoryId === '') {
        alert('请选择商品分类');
        return false;
    }
    if (price === '' || Number(price) < 0) {
        alert('请输入正确的商品单价');
        return false;
    }
    if (stock === '' || Number(stock) < 0) {
        alert('请输入正确的库存数量');
        return false;
    }
    if (unit === '') {
        alert('请输入商品单位');
        return false;
    }
    return true;
}

// 入库/出库表单校验
function validateStockForm() {
    var productId = document.getElementById('productId').value;
    var quantity = document.getElementById('quantity').value;

    if (productId === '') {
        alert('请选择商品');
        return false;
    }
    if (quantity === '' || Number(quantity) <= 0) {
        alert('请输入大于0的数量');
        return false;
    }
    return true;
}
