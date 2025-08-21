<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.io.*, java.util.Base64,com.portfolio.RegisterBo.RegisterBo" %>

<%
    String name = "", role = "", email = "", contact = "", bio = "", about = "", linkedin = "", github = "", photoBase64 = "";
    String[] skills = {};

    if (session != null && session.getAttribute("id") != null) {
        int userId = (int) session.getAttribute("id");

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolio", "root", "admin");

            // Load user details
            PreparedStatement ps = con.prepareStatement("SELECT * FROM register WHERE id = ?");
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            RegisterBo obj=new RegisterBo();
            if (rs.next()) {
            	
                obj.setUsername(rs.getString("username"));
                name = rs.getString("username");
                role = rs.getString("professional");
                bio = rs.getString("bio");
                about = rs.getString("about");
                email = rs.getString("email");
                contact = rs.getString("contactno");
                linkedin = rs.getString("linkedin");
                github = rs.getString("github");

                if (rs.getString("skill") != null)
                    skills = rs.getString("skill").split(",");

                Blob photoBlob = rs.getBlob("photo");
                try {
                    if (photoBlob != null && photoBlob.length() > 0) {
                        InputStream is = photoBlob.getBinaryStream();
                        ByteArrayOutputStream baos = new ByteArrayOutputStream();
                        byte[] buffer = new byte[4096];
                        int bytesRead;
                        while ((bytesRead = is.read(buffer)) != -1) {
                            baos.write(buffer, 0, bytesRead);
                        }
                        byte[] imageBytes = baos.toByteArray();
                        if (imageBytes.length > 0) {
                            photoBase64 = Base64.getEncoder().encodeToString(imageBytes);
                        }
                    }
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
            
            session.setAttribute("profile", obj);

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    } else {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile | Portfolio Generator</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #1A1C29;
            color: #F5F5F7;
            margin: 0;
        }
        .nav-bar {
            padding: 20px;
            background-color: #ccc;
            display:flex;
            justify-content: space-between;
            align-items:center;
        }
        .nav-bar h1 {
            font-size: 32px;
            color: #1A1C29;
        }
        .profile-container {
            max-width: 1000px;
            margin: auto;
            padding: 40px 20px;
        }
        .profile-header {
            text-align: center;
        }
        .profile-avatar {
            width: 200px;
            height: 200px;
            object-fit: cover;
            border-radius: 50%;
            border: 5px solid #4a90e2;
            margin-bottom: 20px;
        }
        .profile-name {
            font-size: 28px;
            font-weight: bold;
        }
        .profile-title {
            color: #aaa;
            font-size: 18px;
            margin-bottom: 20px;
        }
        .profile-contact {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-bottom: 30px;
        }
        .section {
            background-color: #2A2D3E;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .section-title {
            font-size: 22px;
            margin-bottom: 10px;
            color: #4a90e2;
            border-bottom: 1px solid #555;
            padding-bottom: 5px;
        }
        .skill-tag {
            background: #36394A;
            padding: 8px 15px;
            border-radius: 20px;
            margin: 5px;
            display: inline-block;
        }
        .project-card {
            background: #36394A;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 15px;
            position: relative;
        }
        .project-card img {
            max-width: 200px;
            border-radius: 6px;
            margin-top: 10px;
        }
        .footer {
            text-align: center;
            padding: 20px;
            background: #111;
            color: #aaa;
        }
        .edit-btn, .home-btn, .delete-btn {
            display: inline-block;
            padding: 10px 20px;
            color: white;
            border-radius: 5px;
            text-decoration: none;
            margin-left: 10px;
            border: none;
            cursor: pointer;
        }
        .edit-btn ,  .home-btn{
            background-color: #4a90e2;
        }
       
        .delete-btn {
            background-color: #e74c3c;
        }
        .project-head {
            display:flex;
            justify-content: space-between;
            align-items:center;
        }
        .project-actions {
            position: absolute;
            top: 15px;
            right: 15px;
        }
        .project-content {
            margin-right: 120px;
        }
    </style>
    <script>
        function confirmDelete(projectId) {
            if (confirm('Are you sure you want to delete this project? This action cannot be undone.')) {
                window.location.href = 'deleteProject.jsp?id=' + projectId;
            }
        }
    </script>
</head>
<body>
<nav class="nav-bar">
    <h1>Portfolio Generator</h1>
    <div>
        <a href="home.jsp" class="home-btn">Home</a>
        <a href="logout.jsp" class="home-btn">Logout</a>
    </div>
</nav>

<div class="profile-container">
    <div class="profile-header">
        <img src="data:image/*;base64,<%= photoBase64 %>" class="profile-avatar" />
        <h1 class="profile-name"><%= name %></h1>
        <p class="profile-title"><%= role %></p>
        <div class="profile-contact">
            <span><i class="fas fa-envelope"></i> <%= email %></span>
            <span><i class="fas fa-phone"></i> <%= contact %></span>
        </div>
        <a href="detail.html" class="edit-btn">Edit Profile</a>
    </div>
    <br>
    <div class="section">
        <h2 class="section-title">About Me</h2>
        <p><%= about %></p>
        <p><%= bio %></p>
    </div>

    <div class="section">
        <h2 class="section-title">Skills</h2>
        <% for(String skill : skills) { %>
            <span class="skill-tag"><%= skill.trim() %></span>
        <% } %>
    </div>

    <div class="section">
        <div class="project-head">
            <h2 class="section-title">Projects</h2>
            <a href="add_project.jsp" class="edit-btn">Add Project</a>
        </div>
        <% 
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolio", "root", "admin");
                PreparedStatement pps = con.prepareStatement("SELECT * FROM projects WHERE user_id = ?");
                pps.setInt(1, (int)session.getAttribute("id"));
                ResultSet prs = pps.executeQuery();
                while (prs.next()) {
                    int pid = prs.getInt("id");
                    PreparedStatement imgStmt = con.prepareStatement("SELECT image FROM project_images WHERE project_id = ?");
                    imgStmt.setInt(1, pid);
                    ResultSet imgRs = imgStmt.executeQuery();
                    String imageBase64 = "";
                    if (imgRs.next()) {
                        Blob blob = imgRs.getBlob("image");
                        byte[] bytes = blob.getBytes(1, (int) blob.length());
                        imageBase64 = Base64.getEncoder().encodeToString(bytes);
                    }
                    imgRs.close();
                    imgStmt.close();
        %>
        <div class="project-card">
            <div class="project-actions">
                <a href="edit_project.jsp?id=<%= pid %>" class="edit-btn">Edit</a>
                <button onclick="confirmDelete(<%= pid %>)" class="delete-btn">Delete</button>
            </div>
            <div class="project-content">
                <h3><%= prs.getString("title") %></h3>
                <p><%= prs.getString("description") %></p>
                <% if (prs.getString("link") != null && !prs.getString("link").isEmpty()) { %>
                    <p><a href="<%= prs.getString("link") %>" style="color:#4a90e2;" target="_blank">Project Link</a></p>
                <% } %>
                <% if (!imageBase64.isEmpty()) { %>
                    <img src="data:image/jpeg;base64,<%= imageBase64 %>" />
                <% } %>
            </div>
        </div>
        <% 
                }
                prs.close();
                pps.close();
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
    </div>

    <div class="section">
        <h2 class="section-title">Social Links</h2>
        <p>LinkedIn: <a href="<%= linkedin %>" style="color:#4a90e2" target="_blank"><%= linkedin %></a></p>
        <p>GitHub: <a href="<%= github %>" style="color:#4a90e2" target="_blank"><%= github %></a></p>
    </div>
</div>

<footer class="footer">
    &copy; <%= java.time.Year.now() %> Portfolio Generator. All rights reserved.
</footer>
</body>
</html>