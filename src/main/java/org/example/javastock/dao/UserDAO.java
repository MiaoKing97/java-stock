package org.example.javastock.dao;

import org.example.javastock.model.User;

/**
 * 用户DAO接口
 */
public interface UserDAO {
    /**
     * 根据用户名和密码查询用户（登录）
     * @param username 用户名
     * @param password 密码
     * @return 用户对象，不存在返回null
     */
    User findByUsernameAndPassword(String username, String password);

    /**
     * 根据用户名查询用户
     * @param username 用户名
     * @return 用户对象
     */
    User findByUsername(String username);
}
