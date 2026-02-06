package com.tab.controller;

import com.tab.dao.UserDao;
import com.tab.daoImpl.UserDaoImpl;
import com.tab.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("fullname");   // ✅ FIXED
        String username = req.getParameter("username");
        String email = req.getParameter("email");
        String phoneNo = req.getParameter("phone");
        String password = req.getParameter("password");

        // optional address (you don't have input field now)
        String address = "Not Provided";

        UserDao dao = new UserDaoImpl();

        // check duplicates
        if (dao.checkUserExists(username, email, phoneNo)) {
            req.setAttribute("error", "User already exists! Try different details.");
            req.getRequestDispatcher("signup.jsp").forward(req, resp);
            return;
        }

        User user = new User();
        user.setName(name);
        user.setUsername(username);
        user.setEmail(email);
        user.setPhoneNo(phoneNo);
        user.setPassword(password);
        user.setAddress(address);
        user.setRole("USER");

        int result = dao.addUser(user);

        if (result > 0) {
            req.setAttribute("success", "Account created successfully! Please login.");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", "Signup failed! Try again.");
            req.getRequestDispatcher("signup.jsp").forward(req, resp);
        }
    }
}
