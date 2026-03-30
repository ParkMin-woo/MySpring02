package com.spring.ex02.dto;

// import com.fasterxml.jackson.databind.PropertyNamingStrategies;
// import com.fasterxml.jackson.databind.annotation.JsonNaming;

import lombok.Data;
import lombok.NoArgsConstructor;

@Data	// Getter, Setter, RequiredArgsConstructor, ToString, EqualsAndHashCode 한 번에 해결
@NoArgsConstructor	// Jackson 이 객체를 생설할 때 필요한 default constructor를 생성해줌.
//snakeCase 적용은 차후 개발하면서 적용여부를 생각해봅니다. 굳이 F.E에서 snakeCase로 B.E에 데이터를 보내준다면 <굳이?>라는 생각이 드네요.
//@JsonNaming(PropertyNamingStrategies.SnakeCaseStrategy.class)	// 클래스 단위로 스네이크케이스 적용
public class LoginDTO {
	
	private String loginId;
	private String pwd;
	private String isLogin;

}
