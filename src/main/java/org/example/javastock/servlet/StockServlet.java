package org.example.javastock.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.example.javastock.dao.*;
import org.example.javastock.model.Product;
import org.example.javastock.model.StockRecord;
import org.example.javastock.model.User;

import java.io.IOException;

/**
 * 库存管理控制器
 */
@WebServlet("/stock")
public class StockServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAOImpl();
    private final StockRecordDAO stockRecordDAO = new StockRecordDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if (action == null || "list".equals(action)) {
            request.setAttribute("recordList", stockRecordDAO.findAll());
            request.getRequestDispatcher("/WEB-INF/jsp/stock/list.jsp").forward(request, response);
        } else if ("in".equals(action)) {
            request.setAttribute("productList", productDAO.findAll());
            request.getRequestDispatcher("/WEB-INF/jsp/stock/in.jsp").forward(request, response);
        } else if ("out".equals(action)) {
            request.setAttribute("productList", productDAO.findAll());
            request.getRequestDispatcher("/WEB-INF/jsp/stock/out.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        request.setCharacterEncoding("UTF-8");
        Integer productId = Integer.parseInt(request.getParameter("productId"));
        Integer type = Integer.parseInt(request.getParameter("type"));
        Integer quantity = Integer.parseInt(request.getParameter("quantity"));
        String remark = request.getParameter("remark");

        Product product = productDAO.findById(productId);
        if (product == null) {
            response.sendRedirect(request.getContextPath() + "/stock?action=list");
            return;
        }

        int beforeStock = product.getStock();
        int changeQuantity = type == 1 ? quantity : -quantity;
        int afterStock = beforeStock + changeQuantity;

        // 出库数量不能超过当前库存
        if (afterStock < 0) {
            response.sendRedirect(request.getContextPath() + "/stock?action=out&error=库存不足");
            return;
        }

        boolean updated = productDAO.updateStock(productId, changeQuantity);
        if (updated) {
            User loginUser = (User) request.getSession().getAttribute("loginUser");
            StockRecord record = new StockRecord();
            record.setProductId(productId);
            record.setType(type);
            record.setQuantity(quantity);
            record.setBeforeStock(beforeStock);
            record.setAfterStock(afterStock);
            record.setOperator(loginUser == null ? "未知用户" : loginUser.getRealName());
            record.setRemark(remark);
            stockRecordDAO.add(record);
        }

        response.sendRedirect(request.getContextPath() + "/stock?action=list");
    }
}
