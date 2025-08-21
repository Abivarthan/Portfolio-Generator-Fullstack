package com.portfolio.RegisterController;

import java.io.IOException;
import java.io.InputStream;

import com.portfolio.RegisterBo.RegisterBo;
import com.portfolio.RegisterService.RegisterService;
import com.portfolio.RegisterService.RegisterServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@MultipartConfig
@WebServlet("/profile")
public class ProfileController extends HttpServlet {

    
    RegisterService ps = new RegisterServiceImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        res.setContentType("text/html");

        String username = req.getParameter("username");
        String professional = req.getParameter("professional");
        String bio = req.getParameter("bio");
        String skill = req.getParameter("skill");
        String about = req.getParameter("about");
        String email = req.getParameter("email");
        String contactno = req.getParameter("contactno");
        String linkedin = req.getParameter("linkedin");
        String github = req.getParameter("github");

        InputStream photo = null;
        Part part = req.getPart("photo");

        if (part != null && part.getSize() > 0) {
            photo = part.getInputStream();
        } else {
            System.out.println("Photo part is null or empty!");
        }
        
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("id") == null) {
            return;
        }
        int id = (int) session.getAttribute("id");
        // Set data to object (assuming RegisterBo has setters)
        RegisterBo obj = new RegisterBo();
        obj.setUsername(username);
        obj.setProfessional(professional);
        obj.setBio(bio);
        obj.setSkill(skill);
        obj.setAbout(about);
        obj.setEmail(email);
        obj.setContactNo(contactno);
        obj.setLinkedin(linkedin);
        obj.setGithub(github);
        obj.setId(id);
        // Save or update the user using service layer
        
        boolean status = ps.add(obj,photo);

        if (status) {
            
            req.getRequestDispatcher("profile.jsp").forward(req, res);
        } else {
            res.getWriter().println("Failed to update profile.");
        }
    }
}
