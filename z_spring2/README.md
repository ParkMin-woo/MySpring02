# Spring Legacy 기반 답변형 게시판 (z_spring2)
스프링 레거시 환경에서 구현한 기본 게시판 프로젝트입니다.

## 🛠 Tech Stack
- Java 1.8 / Spring Framework 4.3.4.RELEASE
- MariaDB / MyBatis / HikariCP 3.4.2 Version
- JSP / JSTL / Ajax
- Eclipse 2018-09

## 📂 DB Setup
DB 설정과 관련된 SQL 파일은 추후 프로젝트가 어느정도 완성된 뒤로 알려드리겠습니다.

> **주의**: `root-context.xml`의 DB 접속 정보(${YOUR_SCHEMA}, ${YOUR_DB_ID}, ${YOUR_DB_PASSWORD})를 본인 환경에 맞게 수정해야 합니다.

## 📝 주요 구현 기능
### ✅ 기본 게시판 (CRUD)
- [x] 게시물 작성, 상세 조회, 수정, 삭제
- [x] **답글(Reply) 로직:** `group_no`, `print_no`, `print_level`을 활용한 계층형 구조
- [x] 조회수 증가 및 중복 방지 처리
- [x] 게시판 비밀번호 확인 및 권한 Control (본인 게시물만 수정/삭제)

### 🌟 z_spring1 대비 추가/개선 사항
- [x] **회원 관리 시스템:** 회원가입 및 회원탈퇴 로직 구현
- [x] **관리자 모드:** 관리자 계정 로그인 시 전체 계정 제어 권한 부여
- [x] **닉네임 기반 조회:** 작성자 노출 시 ID/이름이 아닌 **닉네임**으로 조회되도록 DB JOIN 로직 개선
- [x] **성능 최적화:** DBCP2에서 `HikariCP`로 커넥션 풀 교체