package com.tab.controller;

import com.tab.dao.UserDao;
import com.tab.daoImpl.UserDaoImpl;
import com.tab.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        UserDao dao = new UserDaoImpl();
        User user = dao.getUserByUsernameAndPassword(username, password);

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("loggedUser", user);

            resp.sendRedirect("restaurants");
        } else {
            req.setAttribute("error", "Invalid Username or Password!");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        }
    }
}
