package com.portfolio.RegisterService;

import java.io.InputStream;

import com.portfolio.RegisterBo.RegisterBo;

public interface RegisterService{
	
	int loginBO(String email, String password);
	int register(RegisterBo bo);
	boolean add(RegisterBo obj, InputStream photo);
	
}
