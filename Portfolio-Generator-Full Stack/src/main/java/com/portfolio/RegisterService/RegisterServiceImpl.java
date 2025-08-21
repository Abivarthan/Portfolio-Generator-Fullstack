package com.portfolio.RegisterService;

import java.io.InputStream;

import com.portfolio.RegisterBo.RegisterBo;

import com.portfolio.RegisterDao.RegisterDao;
import com.portfolio.RegisterDao.RegisterDaoImpl;

public class RegisterServiceImpl implements RegisterService {
    RegisterDao dao = new RegisterDaoImpl();

  
  

	@Override
	public int loginBO(String email, String password) {
		return dao.loginBO(email,password);

		
	}
	
	public int register (RegisterBo bo) {
		int status=dao.register(bo);
		return status;
		
	}

	@Override
	public boolean add(RegisterBo obj, InputStream photo) {
		boolean status=dao.add(obj,photo);
		// TODO Auto-generated method stub
		return status;
	}
	
}
