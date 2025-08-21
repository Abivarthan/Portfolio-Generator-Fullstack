package com.portfolio.RegisterDao;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Base64;
import java.io.ByteArrayOutputStream;
import java.sql.Blob;
import com.portfolio.RegisterBo.RegisterBo;

public class RegisterDaoImpl implements RegisterDao {
  
	
	@Override
	public int loginBO(String email, String password) {
		int result=0;
	    try {
	    		
	    	Class.forName("com.mysql.jdbc.Driver");
	    	Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolio","root","admin");
	        String query = "SELECT id FROM register WHERE email = ? AND password = ?";
	        PreparedStatement ps = con.prepareStatement(query);
	        ps.setString(1, email);
	        ps.setString(2, password);

	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	          result=rs.getInt("id");
	        }
	    
	        con.close();
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return result;  // login failed
	}

	
//	public RegisterBo getUserByEmail(String email) {
//	    RegisterBo user = null;
//	    try {
//		Class.forName("com.mysql.jdbc.Driver");
//		Connection con=DriverManager.getConnection("jdbc:mysql:localhost:3306/portfolio","root","admin");
//	         PreparedStatement ps = con.prepareStatement("SELECT * FROM register WHERE email = ?");
//	        ps.setString(1, email);
//	        ResultSet rs = ps.executeQuery();
//	        if (rs.next()) {
//	            user = new RegisterBo();
//	            user.setUsername(rs.getString("username"));
//	            user.setEmail(rs.getString("email"));
//	            user.setPassword(rs.getString("password"));
//	            user.setContactNo(rs.getString("contactno"));
//	            user.setProfessional(rs.getString("professional"));
//	            user.setBio(rs.getString("bio"));
//	            user.setSkill(rs.getString("skill"));
//	            user.setAbout(rs.getString("about"));
//	            user.setLinkedin(rs.getString("linkedin"));
//	            user.setGithub(rs.getString("github"));
//	          //  user.setPhoto(rs.getString("photo"));
//	        }
//	    }
//	    catch (Exception e) {
//	        e.printStackTrace();
//	    }
//	    return user;
//	}


	@Override
	public int register(RegisterBo bo) {
		int status=0;
		
		 try {
	        	Class.forName("com.mysql.jdbc.Driver");
	    		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolio","root","admin");
	            String sql = "INSERT INTO register(username, contactno, email, password) VALUES (?, ?, ?, ?)";
	            PreparedStatement ps = con.prepareStatement(sql);
	            ps.setString(1, bo.getUsername());
	            ps.setString(2, bo.getContactNo());
	            ps.setString(3, bo.getEmail());
	            ps.setString(4, bo.getPassword());
	            status = ps.executeUpdate();
	            
	            con.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	       
		return status;
	}
	
		
		private String getBase64Image(Blob blob) throws SQLException, IOException {
	        InputStream inputStream = blob.getBinaryStream();
	        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
	        byte[] buffer = new byte[4096];
	        int bytesRead = -1;

	        while ((bytesRead = inputStream.read(buffer)) != -1) {
	            byteArrayOutputStream.write(buffer, 0, bytesRead);
	        }
	        byte[] imageBytes = byteArrayOutputStream.toByteArray();

	        return Base64.getEncoder().encodeToString(imageBytes);
		}


	@Override
	public boolean add(RegisterBo obj, InputStream photo) {
		PreparedStatement ps=null;
		boolean status=false;
		
		try {
    		
	    	Class.forName("com.mysql.jdbc.Driver");
	    	Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolio","root","admin");
	    	String update ="UPDATE register set username=?,email=?,professional=?,bio=?,skill=?,about=?,linkedin=?,github=?,photo=? where id=?";
		    ps=con.prepareStatement(update);
		    ps.setString(1, obj.getUsername());
		    
		    ps.setString(2, obj.getEmail());
		   
		    ps.setString(3, obj.getProfessional());
		    ps.setString(4, obj.getBio());
		    ps.setString(5,obj.getSkill());
		    ps.setString(6,obj.getAbout());
		    ps.setString(7,obj.getLinkedin());
		    ps.setString(8,obj.getGithub());
		    ps.setBinaryStream(9,photo);
		    ps.setInt(10, obj.getId());
		      int rows=ps.executeUpdate();
		      if(rows>0) {
		    	  status=true;
		      }
		      ps.close();
		      con.close();
		}
		      catch(Exception e) {
		    	  e.printStackTrace();
		      }
		
		return status;
	}

}
