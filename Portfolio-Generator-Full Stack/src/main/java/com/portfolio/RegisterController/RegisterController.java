package com.portfolio.RegisterController;

import java.io.IOException;

import com.portfolio.RegisterBo.RegisterBo;
import com.portfolio.RegisterService.RegisterService;
import com.portfolio.RegisterService.RegisterServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;



@WebServlet("/register")
public class RegisterController extends HttpServlet {

    RegisterService service = new RegisterServiceImpl();

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

        RegisterBo register = new RegisterBo();

        register.setUsername(req.getParameter("username"));
        register.setContactNo(req.getParameter("contactno"));
        register.setEmail(req.getParameter("email"));
        register.setPassword(req.getParameter("password"));

        int status = service.register(register);

        if (status > 0) {
            req.getSession().setAttribute("success", "Registered successfully. Please log in.");
            res.sendRedirect("login.jsp");
        }
        else {
            req.setAttribute("error", "Registration failed. Please try again.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
        }
    }
}
