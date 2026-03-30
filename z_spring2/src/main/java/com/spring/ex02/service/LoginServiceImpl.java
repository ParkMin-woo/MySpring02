package com.spring.ex02.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.spring.ex02.dao.LoginDAO;
import com.spring.ex02.dto.LoginDTO;

@Service
public class LoginServiceImpl implements LoginService {

	// ****************************************************
	// 속성변수 loginDAO 선언하고, loginDAO라는 인터페이스를 구현한 클래스를 객체화하여 저장
	// ****************************************************
		// @Autowired이 붙은 속성변수에는 인터페이스 자료형을 쓰고,
		// 이 인터페이스를 구현한 클래스를 객체화하여 저장한다.
		// loginDAO라는 인터페이스를 구현한 클래스의 이름은 몰라도 관계없다.
		// 1개 존재하기만 하면 된다.
	// ***********************************************************
	@Autowired
	private LoginDAO loginDAO;

	@Override
	public int getLoginIdCnt(LoginDTO loginDTO) {
		return this.loginDAO.getLoginIdCnt(loginDTO);
	}

}
