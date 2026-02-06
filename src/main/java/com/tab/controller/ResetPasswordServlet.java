package com.tab.controller;

import com.tab.dao.UserDao;
import com.tab.daoImpl.UserDaoImpl;
import com.tab.model.User;
import com.tab.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/resetPassword")
public class ResetPasswordServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String newPassword = req.getParameter("newPassword");

        UserDao dao = new UserDaoImpl();
        User user = dao.getUserByUsername(username);

        if (user == null) {
            req.setAttribute("error", "User not found!");
            req.getRequestDispatcher("forgotPassword.jsp").forward(req, resp);
            return;
        }

        String hashedPassword = PasswordUtil.hashPassword(newPassword);

        int result = dao.updatePassword(username, hashedPassword);

        if (result > 0) {
            req.setAttribute("success", "Password reset successful! Please login.");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", "Password reset failed!");
            req.getRequestDispatcher("forgotPassword.jsp").forward(req, resp);
        }
    }
}
