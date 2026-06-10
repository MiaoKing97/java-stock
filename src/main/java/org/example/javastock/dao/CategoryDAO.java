package org.example.javastock.dao;

import org.example.javastock.model.Category;

import java.util.List;

/**
 * 分类DAO接口
 */
public interface CategoryDAO {
    /**
     * 查询所有分类
     * @return 分类列表
     */
    List<Category> findAll();

    /**
     * 根据ID查询分类
     * @param id 分类ID
     * @return 分类对象
     */
    Category findById(Integer id);

    /**
     * 添加分类
     * @param category 分类对象
     * @return 是否成功
     */
    boolean add(Category category);

    /**
     * 更新分类
     * @param category 分类对象
     * @return 是否成功
     */
    boolean update(Category category);

    /**
     * 删除分类
     * @param id 分类ID
     * @return 是否成功
     */
    boolean delete(Integer id);

    /**
     * 统计分类总数
     * @return 分类数量
     */
    int countAll();
}
