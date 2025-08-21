<%@ page import="java.sql.*" %>
<%
    if (session.getAttribute("id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String projectId = request.getParameter("id");
    if (projectId == null || projectId.isEmpty()) {
        response.sendRedirect("profile.jsp");
        return;
    }

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolio", "root", "admin");
        
        // First delete the project images
        PreparedStatement deleteImages = con.prepareStatement("DELETE FROM project_images WHERE project_id = ?");
        deleteImages.setInt(1, Integer.parseInt(projectId));
        deleteImages.executeUpdate();
        
        // Then delete the project
        PreparedStatement deleteProject = con.prepareStatement("DELETE FROM projects WHERE id = ? AND user_id = ?");
        deleteProject.setInt(1, Integer.parseInt(projectId));
        deleteProject.setInt(2, (int)session.getAttribute("id"));
        int rowsAffected = deleteProject.executeUpdate();
        
        con.close();
        
        if (rowsAffected > 0) {
            session.setAttribute("message", "Project deleted successfully");
        } else {
            session.setAttribute("error", "Failed to delete project or project not found");
        }
    } catch (Exception e) {
        e.printStackTrace();
        session.setAttribute("error", "Error deleting project: " + e.getMessage());
    }
    
    response.sendRedirect("profile.jsp");
%>