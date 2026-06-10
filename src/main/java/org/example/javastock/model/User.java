package org.example.javastock.model;

import java.util.Date;

/**
 * 用户实体类
 */
public class User {
    private Integer id;          // 用户ID
    private String username;     // 用户名
    private String password;     // 密码
    private String realName;     // 真实姓名
    private Date createTime;     // 创建时间

    // 无参构造
    public User() {}

    // 全参构造
    public User(Integer id, String username, String password, String realName, Date createTime) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.realName = realName;
        this.createTime = createTime;
    }

    // Getter和Setter方法
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRealName() {
        return realName;
    }

    public void setRealName(String realName) {
        this.realName = realName;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    @Override
    public String toString() {
        return "User{" +
                "id=" + id +
                ", username='" + username + '\'' +
                ", realName='" + realName + '\'' +
                ", createTime=" + createTime +
                '}';
    }
}
