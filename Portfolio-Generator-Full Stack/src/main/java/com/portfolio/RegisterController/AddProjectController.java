package com.portfolio.RegisterController;

import java.io.IOException;
import java.io.InputStream;

import com.portfolio.RegisterBo.ProjectBo;
import com.portfolio.RegisterDao.ProjectDaoImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/addProject")
@MultipartConfig(maxFileSize = 16177215)
public class AddProjectController extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("id") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("id");
        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String link = req.getParameter("link");

        Part imagePart = req.getPart("image");
        InputStream imageStream = null;

        if (imagePart != null && imagePart.getSize() > 0) {
            imageStream = imagePart.getInputStream();
        }

        ProjectBo project = new ProjectBo();
        project.setUserId(userId);
        project.setTitle(title);
        project.setDescription(description);
        project.setLink(link);

        boolean status = new ProjectDaoImpl().saveProjectWithImage(project, imageStream);

        res.setContentType("application/json");
        res.getWriter().write("{\"status\":\"" + (status ? "success" : "fail") + "\"}");
        if(!status) {
        	res.sendRedirect("home.jsp");
        }
        else {
        	res.sendRedirect("profile.jsp");
        }
    }
}
