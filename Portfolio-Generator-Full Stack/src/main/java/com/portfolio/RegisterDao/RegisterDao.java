package com.portfolio.RegisterDao;

import java.io.InputStream;

import com.portfolio.RegisterBo.RegisterBo;


public interface RegisterDao {
   
    int loginBO(String email, String password);

	int register(RegisterBo bo);

	boolean add(RegisterBo obj, InputStream photo);
	
}
