package com.spring.ex02.service;

import com.spring.ex02.dto.LoginDTO;

public interface LoginService {

	// ******************************************************
	// [로그인 아이디, 암호 존재 개수] 검색 메소드 선언
	// ******************************************************
	public int getLoginIdCnt(LoginDTO loginDTO);

}
