package org.example.javastock.servlet;

import org.example.javastock.dao.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 首页控制器
 * 负责准备系统首页所需的统计数据
 */
@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAOImpl();
    private final CategoryDAO categoryDAO = new CategoryDAOImpl();
    private final StockRecordDAO stockRecordDAO = new StockRecordDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("productCount", productDAO.countAll());
        request.setAttribute("categoryCount", categoryDAO.countAll());
        request.setAttribute("totalStock", productDAO.sumStock());
        request.setAttribute("recordCount", stockRecordDAO.countAll());
        request.setAttribute("lowStockList", productDAO.findLowStock(30));
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}
