package com.portfolio.RegisterDao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;

import com.portfolio.RegisterBo.ProjectBo;
import com.portfolio.util.DBConnection;

public class UserDaoImpl {
	public user getUserByEmail(String email) {
	    user u = new user();
	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement("SELECT * FROM register WHERE email = ?")) {
	        ps.setString(1, email);
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            u = new user();
	            u.setName(rs.getString("name"));
	            u.setEmail(rs.getString("email"));
	            u.setPhone(rs.getString("phone"));
	            u.setAbout(rs.getString("about"));
	            
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return u;
	}

	public List<ProjectBo> getProjectsByUserEmail(String email) {
		// TODO Auto-generated method stub
		return null;
	}

	public user getId(Object id) {
		// TODO Auto-generated method stub
		return null;
	}


}
