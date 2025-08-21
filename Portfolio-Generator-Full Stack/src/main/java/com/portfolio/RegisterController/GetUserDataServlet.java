package com.portfolio.RegisterController;


import com.portfolio.RegisterBo.ProjectBo;
import com.portfolio.RegisterBo.RegisterBo;
import com.portfolio.RegisterDao.UserDaoImpl;
import com.portfolio.RegisterDao.user;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/api/user")
public class GetUserDataServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String email = request.getParameter("email");

        UserDaoImpl dao = new UserDaoImpl();
        user user = dao.getUserByEmail(email);
        List<ProjectBo> projects = dao.getProjectsByUserEmail(email);
        
        
        System.out.println();
        
        HttpSession session=request.getSession();
        
        RegisterBo register=(RegisterBo) session.getAttribute("profile");
        
        System.out.println(register.getUsername());

        // Create response object
        Map<String, Object> responseData = new HashMap<>();
        responseData.put("user", user);
        responseData.put("projects", register);

        // Return JSON
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        //Gson gson = new Gson();
        // String json = gson.toJson(responseData);

        //response.getWriter().write(json);
    }
}
