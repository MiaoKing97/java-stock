package org.example.javastock.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 商品实体类
 */
public class Product {
    private Integer id;          // 商品ID
    private String name;         // 商品名称
    private String code;         // 商品编码
    private Integer categoryId;  // 分类ID
    private String categoryName; // 分类名称（用于显示）
    private BigDecimal price;    // 单价
    private Integer stock;       // 当前库存
    private String unit;         // 单位
    private String description;  // 商品描述
    private Date createTime;     // 创建时间
    private Date updateTime;     // 更新时间

    // 无参构造
    public Product() {}

    // 全参构造
    public Product(Integer id, String name, String code, Integer categoryId,
                   BigDecimal price, Integer stock, String unit, String description,
                   Date createTime, Date updateTime) {
        this.id = id;
        this.name = name;
        this.code = code;
        this.categoryId = categoryId;
        this.price = price;
        this.stock = stock;
        this.unit = unit;
        this.description = description;
        this.createTime = createTime;
        this.updateTime = updateTime;
    }

    // Getter和Setter方法
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public Integer getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(Integer categoryId) {
        this.categoryId = categoryId;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public Integer getStock() {
        return stock;
    }

    public void setStock(Integer stock) {
        this.stock = stock;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    @Override
    public String toString() {
        return "Product{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", code='" + code + '\'' +
                ", stock=" + stock +
                '}';
    }
}
