package org.example.javastock.dao;

import org.example.javastock.model.Product;

import java.util.List;

/**
 * 商品DAO接口
 */
public interface ProductDAO {
    /**
     * 查询所有商品（关联分类名称）
     * @return 商品列表
     */
    List<Product> findAll();

    /**
     * 根据ID查询商品
     * @param id 商品ID
     * @return 商品对象
     */
    Product findById(Integer id);

    /**
     * 根据分类ID查询商品
     * @param categoryId 分类ID
     * @return 商品列表
     */
    List<Product> findByCategoryId(Integer categoryId);

    /**
     * 模糊查询商品（按名称或编码）
     * @param keyword 关键词
     * @return 商品列表
     */
    List<Product> findByKeyword(String keyword);

    /**
     * 添加商品
     * @param product 商品对象
     * @return 是否成功
     */
    boolean add(Product product);

    /**
     * 更新商品
     * @param product 商品对象
     * @return 是否成功
     */
    boolean update(Product product);

    /**
     * 删除商品
     * @param id 商品ID
     * @return 是否成功
     */
    boolean delete(Integer id);

    /**
     * 更新商品库存
     * @param productId 商品ID
     * @param quantity 变动数量（正数增加，负数减少）
     * @return 是否成功
     */
    boolean updateStock(Integer productId, int quantity);

    /**
     * 统计商品总数
     * @return 商品数量
     */
    int countAll();

    /**
     * 统计所有商品库存总量
     * @return 库存总量
     */
    int sumStock();

    /**
     * 查询低库存商品
     * @param limitStock 低库存阈值
     * @return 低库存商品列表
     */
    List<Product> findLowStock(int limitStock);
}
