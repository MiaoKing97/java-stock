# Java Web 仓库管理系统

一个基于Java Web的仓库管理系统，使用经典的MVC架构和JSP/Servlet技术实现。系统提供了用户认证、商品分类管理、商品管理、库存出入库记录等完整功能。

## 功能特性

- **用户认证**: 基于Session的登录验证，访问控制过滤器
- **商品分类管理**: CRUD操作，支持分类名称和描述
- **商品管理**: 商品增删改查，支持商品编码、分类、价格、库存管理
- **库存管理**: 入库和出库操作，库存实时更新，防止负库存
- **库存记录**: 完整的出入库记录查询，包含操作前/后库存
- **响应式界面**: 使用Bootstrap样式，适配不同设备

## 技术栈

- **后端**: Java 8, Servlet 4.0, JSP 2.3, JSTL 1.2
- **前端**: HTML5, CSS3, JavaScript, Bootstrap 5
- **数据库**: MySQL 8.0+, JDBC
- **构建工具**: Maven 3.6+
- **服务器**: Tomcat 9.x
- **开发工具**: IntelliJ IDEA (可选)

## 快速开始

### 环境要求

1. **Java**: JDK 8 或更高版本
2. **MySQL**: 8.0 或更高版本
3. **Maven**: 3.6 或更高版本
4. **Tomcat**: 9.x (部署时使用)

### 数据库设置

1. 创建数据库用户 (如果不存在):
   ```sql
   CREATE USER 'root'@'localhost' IDENTIFIED BY '123456';
   GRANT ALL PRIVILEGES ON *.* TO 'root'@'localhost' WITH GRANT OPTION;
   FLUSH PRIVILEGES;
   ```

2. 导入数据库架构和数据:
   ```bash
   mysql -u root -p < stock_management.sql
   ```
   或者直接在MySQL客户端中执行SQL文件。

### 配置数据库连接

编辑 `src/main/resources/db.properties` 文件，根据需要修改数据库连接信息:
```properties
# 数据库配置文件
# 数据库驱动
jdbc.driver=com.mysql.cj.jdbc.Driver
# 数据库连接URL
jdbc.url=jdbc:mysql://localhost:3306/stock_management?useUnicode=true&characterEncoding=utf-8&serverTimezone=Asia/Shanghai
# 数据库用户名
jdbc.username=root
# 数据库密码
jdbc.password=123456
```

### 构建项目

使用Maven构建WAR包:
```bash
# 使用Maven包装器 (推荐)
./mvnw clean package

# 或直接使用已安装的Maven
mvn clean package
```

### 部署到Tomcat

1. 将生成的WAR包复制到Tomcat的webapps目录:
   ```bash
   cp target/java-stock-1.0-SNAPSHOT.war /path/to/tomcat/webapps/
   ```

2. 启动Tomcat服务器:
   ```bash
   # Unix/Linux/Mac
   /path/to/tomcat/bin/startup.sh
   
   # Windows
   /path/to/tomcat/bin/startup.bat
   ```

3. 访问应用:
   ```
   http://localhost:8080/java-stock-1.0-SNAPSHOT/
   ```

### 默认登录凭据

- **管理员账号**: `admin` / `admin123`
- **经理账号**: `manager` / `manager123`

## 项目结构

```
java-stock/
├── src/main/java/org/example/javastock/
│   ├── model/              # 数据模型类
│   │   ├── User.java
│   │   ├── Category.java
│   │   ├── Product.java
│   │   └── StockRecord.java
│   ├── dao/                # 数据访问层接口和实现
│   │   ├── UserDAO.java / UserDAOImpl.java
│   │   ├── CategoryDAO.java / CategoryDAOImpl.java
│   │   ├── ProductDAO.java / ProductDAOImpl.java
│   │   └── StockRecordDAO.java / StockRecordDAOImpl.java
│   ├── servlet/            # 控制器层
│   │   ├── LoginServlet.java
│   │   ├── HomeServlet.java
│   │   ├── CategoryServlet.java
│   │   ├── ProductServlet.java
│   │   └── StockServlet.java
│   ├── filter/             # 过滤器
│   │   └── LoginFilter.java
│   └── util/               # 工具类
│       └── DBUtil.java
├── src/main/webapp/
│   ├── WEB-INF/
│   │   ├── jsp/            # JSP视图页面
│   │   │   ├── category/   # 分类相关页面
│   │   │   ├── product/    # 商品相关页面
│   │   │   ├── stock/      # 库存相关页面
│   │   │   └── common/     # 公共组件
│   │   └── web.xml         # Web应用配置文件
│   ├── css/                # 样式文件
│   │   └── style.css
│   ├── js/                 # JavaScript文件
│   │   └── validate.js
│   ├── login.jsp           # 登录页面
│   └── index.jsp           # 首页
├── src/main/resources/     # 资源文件
│   └── db.properties       # 数据库配置文件
├── stock_management.sql    # 数据库脚本
├── pom.xml                 # Maven配置文件
└── README.md               # 项目说明文档
```

## 核心功能说明

### 1. 用户认证与授权
- `LoginFilter` 过滤器拦截所有请求，检查用户是否已登录
- 允许访问的路径: `/login.jsp`, `/login`, `/css/`, `/js/`, `/images/`
- 登录成功后创建Session，保存用户信息

### 2. 商品分类管理
- **列表查询**: 显示所有分类，支持分页
- **添加分类**: 输入分类名称和描述
- **编辑分类**: 修改分类信息
- **删除分类**: 删除分类（级联删除相关商品）

### 3. 商品管理
- **列表查询**: 显示所有商品，支持搜索和分页
- **添加商品**: 输入商品信息，包括名称、编码、分类、价格、库存等
- **编辑商品**: 修改商品信息
- **删除商品**: 删除商品（级联删除相关库存记录）
- **库存预警**: 低库存商品突出显示

### 4. 库存管理
- **入库操作**: 增加商品库存数量
- **出库操作**: 减少商品库存数量
- **库存验证**: 防止负库存，事务处理
- **记录跟踪**: 每次操作记录操作人、时间、备注

### 5. 库存记录查询
- **时间范围**: 支持按时间范围查询
- **操作类型**: 按入库/出库筛选
- **商品筛选**: 按特定商品查询记录
- **详细信息**: 显示操作前后库存变化

## 数据库设计

### 表结构说明

1. **user表** - 用户信息
   - `id`: 用户ID，主键
   - `username`: 用户名，唯一
   - `password`: 密码
   - `real_name`: 真实姓名
   - `create_time`: 创建时间

2. **category表** - 商品分类
   - `id`: 分类ID，主键
   - `name`: 分类名称
   - `description`: 分类描述
   - `create_time`: 创建时间

3. **product表** - 商品信息
   - `id`: 商品ID，主键
   - `name`: 商品名称
   - `code`: 商品编码，唯一
   - `category_id`: 分类ID，外键
   - `price`: 单价
   - `stock`: 当前库存
   - `unit`: 单位
   - `description`: 商品描述
   - `create_time`: 创建时间
   - `update_time`: 更新时间

4. **stock_record表** - 库存记录
   - `id`: 记录ID，主键
   - `product_id`: 商品ID，外键
   - `type`: 类型（1-入库，2-出库）
   - `quantity`: 数量
   - `before_stock`: 操作前库存
   - `after_stock`: 操作后库存
   - `operator`: 操作人
   - `remark`: 备注
   - `create_time`: 操作时间

### 外键关系
- `product.category_id` → `category.id` (ON DELETE CASCADE)
- `stock_record.product_id` → `product.id` (ON DELETE CASCADE)

## 开发指南

### 开发环境设置

1. 克隆或下载项目
2. 使用IDE导入Maven项目
3. 配置Tomcat 9.x服务器
4. 设置数据库连接
5. 运行项目

### 运行测试

```bash
# 运行所有测试
./mvnw test

# 运行特定测试类
./mvnw -Dtest=ClassNameTest test

# 运行特定测试方法
./mvnw -Dtest=ClassNameTest#methodName test
```

### 代码规范

- 使用Java命名规范（类名大驼峰，方法名小驼峰）
- DAO接口和实现分离
- 使用Servlet作为控制器
- JSP页面使用JSTL标签库
- 数据库操作使用PreparedStatement防止SQL注入

## 常见问题

### 1. 数据库连接失败
- 检查MySQL服务是否启动
- 确认数据库连接参数正确
- 检查防火墙设置

### 2. 中文乱码
- 确保数据库使用UTF-8编码
- 检查连接字符串中的编码参数
- Servlet设置 `request.setCharacterEncoding("UTF-8")`

### 3. 页面无法访问
- 检查Tomcat日志是否有错误
- 确认应用已正确部署
- 检查URL路径是否正确

### 4. 权限不足
- 确认用户已登录
- 检查Session是否过期
- 验证过滤器配置

## 部署说明

### 生产环境建议

1. **数据库优化**:
   - 为频繁查询的字段添加索引
   - 定期备份数据库
   - 考虑读写分离

2. **应用服务器**:
   - 配置Tomcat连接池
   - 设置适当的内存参数
   - 启用GZIP压缩

3. **安全措施**:
   - 修改默认管理员密码
   - 限制数据库访问IP
   - 定期更新依赖库

### 配置调整

修改 `pom.xml` 中的版本号:
```xml
<version>1.0.0</version>
```

调整数据库连接池配置 (在 `DBUtil.java` 中实现):
```java
// 可考虑使用连接池如 HikariCP
```

## 贡献指南

1. Fork 项目
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建Pull Request

## 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 联系方式

如有问题或建议，请通过以下方式联系:

- 项目主页: [项目地址]
- 问题反馈: [Issues页面]

## 版本历史

- **v1.0.0** (2024-06-11)
  - 初始版本发布
  - 完成基础CRUD功能
  - 实现用户认证和库存管理

---

**提示**: 本系统为教学和演示目的设计，实际生产使用前请进行充分测试和安全评估。