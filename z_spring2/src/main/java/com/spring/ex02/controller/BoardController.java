package com.spring.ex02.controller;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class BoardController {

	private static final Logger logger = LoggerFactory.getLogger(LoginController.class);
	
	@RequestMapping(value="/boardListForm.do" , method={RequestMethod.GET, RequestMethod.POST})
	public ModelAndView boardListForm(HttpServletRequest request, HttpSession session) {
		
		ModelAndView mav = new ModelAndView();
		
		try {
			mav.setViewName("board/boardListForm");
		} catch(Exception ex) {
			System.out.println("BoardController.boardListForm(~)에서 에러 발생");
		}
		// ModelAndView 객체 리턴
		return mav;
		
	}
	
}
