package com.portfolio.RegisterDao;

import com.portfolio.RegisterBo.ProjectBo;

import java.io.InputStream;
import java.sql.*;

public class ProjectDaoImpl implements ProjectDao {

	@Override
	public boolean saveProjectWithImage(ProjectBo project, InputStream imageStream) {
	    boolean status = false;

	    try {
	        Class.forName("com.mysql.jdbc.Driver");
	        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolio", "root", "admin");

	        // Step 1: Insert into projects table
	        String insertProject = "INSERT INTO projects(user_id, title, description, link) VALUES (?, ?, ?, ?)";
	        PreparedStatement ps = con.prepareStatement(insertProject, Statement.RETURN_GENERATED_KEYS);
	        ps.setInt(1, project.getUserId());
	        ps.setString(2, project.getTitle());
	        ps.setString(3, project.getDescription());
	        ps.setString(4, project.getLink());

	        int affectedRows = ps.executeUpdate();
	        int projectId = -1;

	        if (affectedRows > 0) {
	            ResultSet generatedKeys = ps.getGeneratedKeys();
	            if (generatedKeys.next()) {
	                projectId = generatedKeys.getInt(1);
	            }

	            // Step 2: Insert image into project_images table
	            if (imageStream != null && projectId != -1) {
	                String insertImage = "INSERT INTO project_images(project_id, image) VALUES (?, ?)";
	                PreparedStatement imgPs = con.prepareStatement(insertImage);
	                imgPs.setInt(1, projectId);
	                imgPs.setBinaryStream(2, imageStream);
	                imgPs.executeUpdate();
	                imgPs.close();
	            }

	            status = true;
	        }

	        ps.close();
	        con.close();

	    } catch (Exception e) {
	        e.printStackTrace();  // Important: Log the full error
	    }

	    return status;
	}

}
