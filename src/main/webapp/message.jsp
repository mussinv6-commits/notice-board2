<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String message = (String)request.getAttribute("message");

if(message != null && !message.trim().equals("")){
    if(message.equals("MEMBER_OK")){
%>
        <script type="text/javascript">
        alert('회원가입에 성공했습니다');
        location.href = "./member?param=login";
        </script>
<%
    } else if(message.equals("MEMBER_NG")){
%>
        <script type="text/javascript">
        alert('다시 가입해 주십시오');
        location.href = "./member?param=regi";
        </script>
<%
    } else if(message.equals("LOGIN_OK")){
%>
        <script type="text/javascript">
        alert('성공적으로 로그인되었습니다');
        location.href = "./bbs?param=bbslist"; 
        </script>
<%
    } else if(message.equals("LOGIN_NG")){
%>
        <script type="text/javascript">
        alert('아이디나 비밀번호를 다시 확인해주세요');
        location.href = "./member?param=login";
        </script>
<%
    }
}
/* // String loginMsg = (String)request.getAttribute("loginMsg");
// if(loginMsg != null && loginMsg.equals("") == false){
// if(loginMsg.equals("LOGIN_SUCCESS")){
	  
// 	 */
%>
