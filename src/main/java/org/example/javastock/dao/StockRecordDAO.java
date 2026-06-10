package org.example.javastock.dao;

import org.example.javastock.model.StockRecord;

import java.util.List;

/**
 * 库存记录DAO接口
 */
public interface StockRecordDAO {
    /**
     * 查询所有库存记录
     */
    List<StockRecord> findAll();

    /**
     * 添加库存记录
     */
    boolean add(StockRecord record);

    /**
     * 统计库存操作记录数量
     */
    int countAll();
}
