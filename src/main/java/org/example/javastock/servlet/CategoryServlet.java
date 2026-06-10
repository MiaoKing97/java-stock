package org.example.javastock.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.example.javastock.dao.CategoryDAO;
import org.example.javastock.dao.CategoryDAOImpl;
import org.example.javastock.model.Category;

import java.io.IOException;

/**
 * 分类管理控制器
 */
@WebServlet("/category")
public class CategoryServlet extends HttpServlet {
    private final CategoryDAO categoryDAO = new CategoryDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if (action == null || "list".equals(action)) {
            list(request, response);
        } else if ("add".equals(action)) {
            request.getRequestDispatcher("/WEB-INF/jsp/category/form.jsp").forward(request, response);
        } else if ("edit".equals(action)) {
            Integer id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("category", categoryDAO.findById(id));
            request.getRequestDispatcher("/WEB-INF/jsp/category/form.jsp").forward(request, response);
        } else if ("delete".equals(action)) {
            Integer id = Integer.parseInt(request.getParameter("id"));
            categoryDAO.delete(id);
            response.sendRedirect(request.getContextPath() + "/category?action=list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        request.setCharacterEncoding("UTF-8");
        String id = request.getParameter("id");
        Category category = new Category();
        category.setName(request.getParameter("name"));
        category.setDescription(request.getParameter("description"));

        if (id == null || id.trim().isEmpty()) {
            categoryDAO.add(category);
        } else {
            category.setId(Integer.parseInt(id));
            categoryDAO.update(category);
        }
        response.sendRedirect(request.getContextPath() + "/category?action=list");
    }

    private void list(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("categoryList", categoryDAO.findAll());
        request.getRequestDispatcher("/WEB-INF/jsp/category/list.jsp").forward(request, response);
    }
}
