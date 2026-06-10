package org.example.javastock.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.example.javastock.dao.*;
import org.example.javastock.model.Product;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

/**
 * 商品管理控制器
 */
@WebServlet("/product")
public class ProductServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAOImpl();
    private final CategoryDAO categoryDAO = new CategoryDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if (action == null || "list".equals(action)) {
            list(request, response);
        } else if ("add".equals(action)) {
            request.setAttribute("categoryList", categoryDAO.findAll());
            request.getRequestDispatcher("/WEB-INF/jsp/product/form.jsp").forward(request, response);
        } else if ("edit".equals(action)) {
            Integer id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("product", productDAO.findById(id));
            request.setAttribute("categoryList", categoryDAO.findAll());
            request.getRequestDispatcher("/WEB-INF/jsp/product/form.jsp").forward(request, response);
        } else if ("delete".equals(action)) {
            Integer id = Integer.parseInt(request.getParameter("id"));
            productDAO.delete(id);
            response.sendRedirect(request.getContextPath() + "/product?action=list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        request.setCharacterEncoding("UTF-8");
        String id = request.getParameter("id");

        Product product = new Product();
        product.setName(request.getParameter("name"));
        product.setCode(request.getParameter("code"));
        product.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
        product.setPrice(new BigDecimal(request.getParameter("price")));
        product.setStock(Integer.parseInt(request.getParameter("stock")));
        product.setUnit(request.getParameter("unit"));
        product.setDescription(request.getParameter("description"));

        if (id == null || id.trim().isEmpty()) {
            productDAO.add(product);
        } else {
            product.setId(Integer.parseInt(id));
            productDAO.update(product);
        }
        response.sendRedirect(request.getContextPath() + "/product?action=list");
    }

    private void list(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        List<Product> products;
        if (keyword != null && !keyword.trim().isEmpty()) {
            products = productDAO.findByKeyword(keyword.trim());
        } else {
            products = productDAO.findAll();
        }
        request.setAttribute("keyword", keyword);
        request.setAttribute("productList", products);
        request.getRequestDispatcher("/WEB-INF/jsp/product/list.jsp").forward(request, response);
    }
}
