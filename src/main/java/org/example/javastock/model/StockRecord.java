package org.example.javastock.model;

import java.util.Date;

/**
 * 库存出入库记录实体类
 */
public class StockRecord {
    private Integer id;          // 记录ID
    private Integer productId;   // 商品ID
    private String productName;  // 商品名称（用于显示）
    private Integer type;        // 类型: 1-入库, 2-出库
    private String typeName;     // 类型名称（用于显示）
    private Integer quantity;    // 数量
    private Integer beforeStock; // 操作前库存
    private Integer afterStock;  // 操作后库存
    private String operator;     // 操作人
    private String remark;       // 备注
    private Date createTime;     // 操作时间

    // 无参构造
    public StockRecord() {}

    // 全参构造
    public StockRecord(Integer id, Integer productId, Integer type, Integer quantity,
                       Integer beforeStock, Integer afterStock, String operator,
                       String remark, Date createTime) {
        this.id = id;
        this.productId = productId;
        this.type = type;
        this.quantity = quantity;
        this.beforeStock = beforeStock;
        this.afterStock = afterStock;
        this.operator = operator;
        this.remark = remark;
        this.createTime = createTime;
    }

    // Getter和Setter方法
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getProductId() {
        return productId;
    }

    public void setProductId(Integer productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public Integer getType() {
        return type;
    }

    public void setType(Integer type) {
        this.type = type;
    }

    public String getTypeName() {
        if (type != null) {
            return type == 1 ? "入库" : "出库";
        }
        return typeName;
    }

    public void setTypeName(String typeName) {
        this.typeName = typeName;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public Integer getBeforeStock() {
        return beforeStock;
    }

    public void setBeforeStock(Integer beforeStock) {
        this.beforeStock = beforeStock;
    }

    public Integer getAfterStock() {
        return afterStock;
    }

    public void setAfterStock(Integer afterStock) {
        this.afterStock = afterStock;
    }

    public String getOperator() {
        return operator;
    }

    public void setOperator(String operator) {
        this.operator = operator;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    @Override
    public String toString() {
        return "StockRecord{" +
                "id=" + id +
                ", productId=" + productId +
                ", type=" + type +
                ", quantity=" + quantity +
                '}';
    }
}
