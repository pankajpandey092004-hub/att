package com.portal.dao;

import java.sql.*;
import com.portal.model.User;

public class LoginDAO{
	public user validate(String uname, String pass) {
		org.apache.catalina.User user = null;
		try {
			Connection con= DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE username=? AND password=?");
			ps.setNString(1, uname);
			ps.setNString(2, pass);
			
			ResultSet rs = ps.executeQuery();
			if(rs.next()) {
				user = new User();
				user.setUsername(rs.getNString("username"));
				user.setRole(rs.getString("role"));
				
			}catch(Exception e) {
				e.printStackTrace();
			}
		}return user;
	}
}