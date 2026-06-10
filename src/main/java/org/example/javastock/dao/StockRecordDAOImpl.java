package org.example.javastock.dao;

import org.example.javastock.model.StockRecord;
import org.example.javastock.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

/**
 * 库存记录DAO实现类
 */
public class StockRecordDAOImpl implements StockRecordDAO {

    @Override
    public List<StockRecord> findAll() {
        List<StockRecord> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT sr.*, p.name AS product_name FROM stock_record sr " +
                    "LEFT JOIN product p ON sr.product_id = p.id ORDER BY sr.id DESC";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                StockRecord record = new StockRecord();
                record.setId(rs.getInt("id"));
                record.setProductId(rs.getInt("product_id"));
                record.setProductName(rs.getString("product_name"));
                record.setType(rs.getInt("type"));
                record.setQuantity(rs.getInt("quantity"));
                record.setBeforeStock(rs.getInt("before_stock"));
                record.setAfterStock(rs.getInt("after_stock"));
                record.setOperator(rs.getString("operator"));
                record.setRemark(rs.getString("remark"));
                record.setCreateTime(rs.getTimestamp("create_time"));
                list.add(record);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return list;
    }

    @Override
    public boolean add(StockRecord record) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO stock_record (product_id, type, quantity, before_stock, after_stock, operator, remark) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, record.getProductId());
            pstmt.setInt(2, record.getType());
            pstmt.setInt(3, record.getQuantity());
            pstmt.setInt(4, record.getBeforeStock());
            pstmt.setInt(5, record.getAfterStock());
            pstmt.setString(6, record.getOperator());
            pstmt.setString(7, record.getRemark());
            return pstmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        } finally {
            DBUtil.close(conn, pstmt);
        }
    }

    @Override
    public int countAll() {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM stock_record";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return 0;
    }
}
