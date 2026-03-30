<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!-- JSP 실행 후 생성되는 문서는 HTML이고, UTF-8 방식으로 인코딩 한다라고 설정함 -->
<!-- JSP 페이지는 UTF-8 방식으로 인코딩한다. -->
<!-- UTF-8 인코딩 방식은 한글을 포함 전 세계 모든 문자열을 부호화 할 수 있는 방법이다. -->
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">

<!-- 현재 페이지에 /WEB-INF/views/common.jsp 파일 내의 소스 삽입 // directive -->
<!-- /, http로 시작하면 절대경로 -->
<!-- 그 외는 모두 상대경로 -->
<%@ include file="/WEB-INF/views/common/common.jsp"%>

<html>
<head>
<meta charset="UTF-8">
<title>로그인</title>
</head>

<script>

//body 태그 안의 소스를 모두 실행한 후에 실행할 자스 코드 설정
$(document).ready(function() {
	// alert("alert checking");
	// class="login" 을 가진 태그에 click 이벤트 발생 시 실행할 코드 설정하기
	$("[name=loginForm] .login").click(function() {
		// alert("[로그인] 버튼 클릭");
		checkLoginForm();
	});
	
	console.log("loginIdCookie 값 => ", "${loginIdCookie}");
	console.log("pwdCookie 값 => ", "${pwdCookie}");
	
	$('[name=loginId]').val('${cookie.loginId.value}');
	$('[name=password]').val('${cookie.pwd.value}');
	<c:if test="${!empty cookie.loginId.value}">
		$('[name=isLogin]').prop( "checked", true);
	</c:if>
	
	// 로그인 정보 유효성을 체크하고,
	// 비동기(Async) 방식으로 서버와 통신하여
	// 로그인 아이디와 비밀번호가 맞으면 게시판 목록 화면으로 이동하기.
	function checkLoginForm() {
		// 웹브라우저에서 입력한 [아이디]를 가져와 변수에 저장
		var loginId = $("[name=loginId]").val();
		// 웹브라우저에서 입력한 [비밀번호]를 가져와 변수에 저장
		var pwd = $("[name=password]").val();
		// var isLogin = $("[name=isLogin]").val();
		// Ajax 요청을 보내기 직전의 checkbox value 부분
		var isLoginChecked = $("input[name='isLogin']").is(":checked") ? "Y" : "N";
		
		// [아이디]를 입력하지 않았으면 경고하고 멈추기
		if(loginId.split(" ").join() == "") {
			alert("[아이디]를 입력해 주세요.");
			$("[name=loginId]").val("");
			return;
		}
		
		// [비밀번호]를 입력하지 않았으면 경고하고 멈추기
		if(pwd.split(" ").join() == "") {
			alert("[비밀번호]를 입력해 주세요.");
			$("[name=password]").val("");
			return;
		}
		
		var data = {
			"loginId" : loginId
			, "pwd" : pwd
			, "isLogin" : isLoginChecked
		};
		
		// 현재 화면에서 페이지 이동이 없이(= 비동기 방식으로) 서버쪽 "/ex01/loginProc.do"를 호출하여
		// [아이디의 존재 개수] 문자열을 응답 받아 존재 개수가 1이면 [게시판 목록 화면(boardListForm.jsp)]으로 이동한다.
		$.ajax({	// 비동기 방식을 사용
			// 서버의 호출 URL setting
			url : "${path1}/loginProc.do"
			
			// form Tag 안의 데이터를 보내는 방법 지정
			, type : "post"
			, data : JSON.stringify(data)
			
			, contentType : "application/json;charset=utf-8"
			// -----------------------------------------------------------------------------
			// 서버가 응답한 html 소스 문자열을 현재 페이지의
			// body 태그 마지막에 html로 삽입하고, 실행하기.
			// -----------------------------------------------------------------------------
			, success : function(ressult) {
				if(ressult == 1) {
					alert("로그인에 성공했습니다.\n답변형 게시판 화면으로 이동합니다.");
					location.replace("${path1}/boardListForm.do");
				}
				else {
					alert("로그인에 실패했습니다.");
				}
			}
			// 서버의 응답을 못받았을 경우 실행할 익명함수 설정.
			, error : function() {
				alert( "서버 접속 실패!" );
			}
		});
	}
});

</script>

	<body class="bg-light">
	<!-- <h3>로그인 화면 개발 진행중입니다.</h3> -->
	
	<!-- <center><br /><br /><br />
		<form name="loginForm" method="post">
			<table class="tbcss1" border=1 cellpadding=20 cellspacing=20 bordercolor="gray">
				<tr>
					<th>
						<b>[로그인]</b>
					</th>
					<div style="height:6"></div>
				</tr>
				<table border=1 cellpadding=5 cellspacing=0 bordercolor="gray">
					<tr>
						<th bgcolor="#E1E1E1" align=center>
							아이디
						</th>
						<td>
							<input type="text" name="loginId" class="loginId" size="20" />
						</td>
					</tr>
					<tr>
						<th bgcolor="#E1E1E1" align=center>
							비밀번호
						</th>
						<td>
							<input type="password" name="password" class="password" size="22" />
						</td>
					</tr>
				</table>
				<div style="height:6"></div>
				<input type="button" value="로그인" class="login" />
				<input type="checkbox" name="isLogin" />아이디, 비밀번호 기억 
				<div style="height:6"></div>
			</table>
		</form> -->
	    <div class="container d-flex justify-content-center align-items-center min-vh-100">
	        <div class="card p-4 shadow" style="width: 25rem;">
	            <h3 class="text-center mb-4">로그인</h3>
	            <form name="loginForm" method="post">
	                <div class="mb-3">
	                    <label for=loginId class="form-label">아이디</label>
	                    <input type="text" class="form-control" name="loginId" id="loginId" placeholder="YOUR_ID">
	                </div>
	                <div class="mb-3">
	                    <label for="password" class="form-label">비밀번호</label>
	                    <input type="password" class="form-control" name="password" id="password" placeholder="YOUR_PASSWORD">
	                </div>
	                <input type="button" class="btn btn-primary w-100 login" value="로그인" />
					<div class="form-check">
					  <input class="form-check-input" type="checkbox" name="isLogin" id="isLogin">
					  <label class="form-check-label" for="isLogin">
					    	아이디, 비밀번호 기억 
					  </label>
					</div>
	            </form>
	        </div>
	    </div>
	</body>
	
</html>