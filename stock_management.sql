-- =========================================
-- 仓库管理系统数据库脚本
-- 创建日期: 2026-06-10
-- =========================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS stock_management DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE stock_management;

-- 按外键依赖顺序删除旧表，方便重复执行脚本
DROP TABLE IF EXISTS stock_record;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS category;
DROP TABLE IF EXISTS user;

-- =========================================
-- 1. 用户表
-- =========================================
CREATE TABLE user (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    real_name VARCHAR(50) COMMENT '真实姓名',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 插入默认管理员账号 (密码: admin123)
INSERT INTO user (username, password, real_name) VALUES
('admin', 'admin123', '系统管理员'),
('manager', 'manager123', '仓库经理');

-- =========================================
-- 2. 商品分类表
-- =========================================
CREATE TABLE category (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '分类ID',
    name VARCHAR(100) NOT NULL COMMENT '分类名称',
    description VARCHAR(255) COMMENT '分类描述',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品分类表';

-- 插入示例分类
INSERT INTO category (name, description) VALUES
('电子产品', '手机、电脑、配件、打印设备等'),
('办公用品', '文具、纸张、办公耗材等'),
('生活用品', '日常用品、清洁用品、家具等'),
('食品饮料', '饮用水、方便食品、茶歇物资等'),
('五金工具', '维修工具、劳保工具、仓储耗材等'),
('劳保用品', '手套、口罩、安全帽、防护服等');

-- =========================================
-- 3. 商品表
-- =========================================
CREATE TABLE product (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '商品ID',
    name VARCHAR(100) NOT NULL COMMENT '商品名称',
    code VARCHAR(50) UNIQUE COMMENT '商品编码',
    category_id INT NOT NULL COMMENT '分类ID',
    price DECIMAL(10,2) DEFAULT 0.00 COMMENT '单价',
    stock INT DEFAULT 0 COMMENT '当前库存',
    unit VARCHAR(20) COMMENT '单位',
    description TEXT COMMENT '商品描述',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (category_id) REFERENCES category(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品表';

-- 插入示例商品
INSERT INTO product (name, code, category_id, price, stock, unit, description) VALUES
('联想笔记本电脑', 'PC-001', 1, 5999.00, 50, '台', '联想ThinkPad系列笔记本'),
('无线鼠标', 'PC-002', 1, 99.00, 200, '个', '罗技无线鼠标'),
('机械键盘', 'PC-003', 1, 299.00, 28, '把', '青轴有线机械键盘，低库存示例'),
('24寸显示器', 'PC-004', 1, 899.00, 35, '台', '办公显示器'),
('激光打印机', 'PC-005', 1, 1299.00, 16, '台', '黑白激光打印机，低库存示例'),
('A4打印纸', 'OFF-001', 2, 25.00, 500, '包', 'A4复印纸，500张/包'),
('签字笔', 'OFF-002', 2, 2.00, 1000, '支', '黑色签字笔'),
('文件夹', 'OFF-003', 2, 6.50, 300, '个', '蓝色文件夹'),
('订书机', 'OFF-004', 2, 18.00, 80, '个', '标准办公订书机'),
('硒鼓', 'OFF-005', 2, 158.00, 24, '个', '打印机通用硒鼓，低库存示例'),
('保温杯', 'HOME-001', 3, 89.00, 150, '个', '500ml不锈钢保温杯'),
('抽纸', 'HOME-002', 3, 18.00, 260, '提', '三层抽纸'),
('洗手液', 'HOME-003', 3, 15.00, 90, '瓶', '500ml洗手液'),
('矿泉水', 'FOOD-001', 4, 36.00, 120, '箱', '24瓶/箱'),
('速溶咖啡', 'FOOD-002', 4, 55.00, 22, '盒', '办公室茶歇咖啡，低库存示例'),
('螺丝刀套装', 'TOOL-001', 5, 45.00, 40, '套', '多功能螺丝刀'),
('胶带', 'TOOL-002', 5, 8.00, 180, '卷', '透明封箱胶带'),
('工作手套', 'SAFE-001', 6, 5.00, 260, '副', '仓库搬运防滑手套'),
('一次性口罩', 'SAFE-002', 6, 30.00, 25, '盒', '50只/盒，低库存示例'),
('安全帽', 'SAFE-003', 6, 38.00, 18, '顶', '仓库作业安全帽，低库存示例');

-- =========================================
-- 4. 库存出入库记录表
-- =========================================
CREATE TABLE stock_record (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录ID',
    product_id INT NOT NULL COMMENT '商品ID',
    type TINYINT NOT NULL COMMENT '类型: 1-入库, 2-出库',
    quantity INT NOT NULL COMMENT '数量',
    before_stock INT COMMENT '操作前库存',
    after_stock INT COMMENT '操作后库存',
    operator VARCHAR(50) COMMENT '操作人',
    remark VARCHAR(255) COMMENT '备注',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
    FOREIGN KEY (product_id) REFERENCES product(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='库存出入库记录表';

-- 插入示例库存记录
INSERT INTO stock_record (product_id, type, quantity, before_stock, after_stock, operator, remark, create_time) VALUES
(1, 1, 50, 0, 50, '系统管理员', '期初入库', DATE_SUB(NOW(), INTERVAL 9 DAY)),
(2, 1, 220, 0, 220, '系统管理员', '期初入库', DATE_SUB(NOW(), INTERVAL 9 DAY)),
(2, 2, 20, 220, 200, '仓库经理', '办公领用', DATE_SUB(NOW(), INTERVAL 7 DAY)),
(3, 1, 35, 0, 35, '系统管理员', '期初入库', DATE_SUB(NOW(), INTERVAL 8 DAY)),
(3, 2, 7, 35, 28, '仓库经理', '研发部门领用', DATE_SUB(NOW(), INTERVAL 2 DAY)),
(5, 1, 20, 0, 20, '系统管理员', '期初入库', DATE_SUB(NOW(), INTERVAL 6 DAY)),
(5, 2, 4, 20, 16, '仓库经理', '行政部门领用', DATE_SUB(NOW(), INTERVAL 1 DAY)),
(6, 1, 500, 0, 500, '系统管理员', '纸张补货', DATE_SUB(NOW(), INTERVAL 5 DAY)),
(10, 1, 30, 0, 30, '系统管理员', '耗材入库', DATE_SUB(NOW(), INTERVAL 4 DAY)),
(10, 2, 6, 30, 24, '仓库经理', '打印耗材领用', DATE_SUB(NOW(), INTERVAL 1 DAY)),
(15, 1, 30, 0, 30, '系统管理员', '茶歇物资入库', DATE_SUB(NOW(), INTERVAL 3 DAY)),
(15, 2, 8, 30, 22, '仓库经理', '会议领用', DATE_SUB(NOW(), INTERVAL 1 DAY)),
(19, 1, 40, 0, 40, '系统管理员', '防疫物资入库', DATE_SUB(NOW(), INTERVAL 4 DAY)),
(19, 2, 15, 40, 25, '仓库经理', '前台领用', DATE_SUB(NOW(), INTERVAL 2 DAY)),
(20, 1, 25, 0, 25, '系统管理员', '安全物资入库', DATE_SUB(NOW(), INTERVAL 3 DAY)),
(20, 2, 7, 25, 18, '仓库经理', '仓库人员领用', DATE_SUB(NOW(), INTERVAL 1 DAY));

-- =========================================
-- 初始化完成
-- =========================================
SELECT '数据库初始化完成！' AS message;
SELECT '默认账号: admin / admin123' AS login_info;
