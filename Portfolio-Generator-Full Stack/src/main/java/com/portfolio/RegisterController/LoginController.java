package com.portfolio.RegisterController;

import java.io.IOException;

import com.portfolio.RegisterService.RegisterService;
import com.portfolio.RegisterService.RegisterServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;



@WebServlet("/login")
public class LoginController extends HttpServlet {

	/* private static final long serialVersionUID = 1L; */
	RegisterService service = new RegisterServiceImpl();

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
            req.setAttribute("error", "Email and password are required.");
            req.getRequestDispatcher("login.jsp").forward(req, res);
            return;
        }


        int result = service.loginBO(email,password);
        if (result > 0) {
        	HttpSession session=req.getSession();
        	session.setAttribute("id",result);
            req.getSession().setAttribute("user", result);
        	res.sendRedirect("home.jsp");
        } else {
            req.setAttribute("error", "Invalid credentials.");
            req.getRequestDispatcher("login.jsp").forward(req, res);
        }
       

    }
}
