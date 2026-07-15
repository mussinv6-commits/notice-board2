<%@page import="com.mbc.project.dto.MemberDto"%>
<%@page import="com.mbc.project.dao.MemberDao"%>
<%@page import="com.mbc.project.dto.BbsDto"%>
<%@page import="com.mbc.project.dao.BbsDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
BbsDto dto = (BbsDto)request.getAttribute("dto");

%>    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">
table {
	border-collapse: collapse;
}
th, td {
	padding: 8px;
}
input[type="text"], textarea {
	width: 100%;
	box-sizing: border-box;
}
</style>
</head>
<body>

<div align="center">

<h1>기본글</h1>

<table border="1" style="width: 600px;">
<colgroup>
	<col width="200px"/>
	<col width="400px"/>
</colgroup>

<tr>
	<th>작성자</th>
	<td><%=dto.getId() %></td>
</tr>

<tr>	
	<th>작성일</th>
	<td><%=dto.getWdate() %></td>
</tr>

<tr>
	<th>조회수</th>
	<td><%=dto.getReadcount() %></td>
</tr>

<tr>
	<th>제목</th>
	<td><%=dto.getTitle() %></td>
</tr>
<tr>
	<th>내용</th>
	<td>
		<textarea rows="15" style="resize: none;" readonly="readonly"><%=dto.getContent() %></textarea>
	</td>
</tr>

</table>

<h1>답글</h1>

<%
MemberDto login = (MemberDto)session.getAttribute("login");
%>

<form action="bbs"  method="post">
 <input type="hidden" name="param" value="bbsanswer"/>

<!-- 기본글의 sequence를 전송 -->
<input type="hidden" name="seq" value="${dto.seq}"/>

<table border="1" class="table mytable" style="width: 600px;">
<colgroup>
	<col width="120px"/>
	<col width="480px"/>
</colgroup>

<!-- id, title, content -->
<tr>
	<th>ID</th>
	<td>
		<input type="text" name="id" class="form-control" value="<%=login.getId() %>" readonly="readonly"/>
	</td>
</tr>
<tr>
	<th>제목</th>
	<td>
		<input type="text" name="title" class="form-control"/>
	</td>
</tr>
<tr>	
	<td colspan="2">
		<textarea rows="16" name="content" class="form-control" placeholder="내용을 기입"></textarea>
	</td>
</tr>

</table>
<br/>

<input type="submit" class="btn btn-primary" value="답글작성완료"/>&nbsp;&nbsp;&nbsp;
<button type="button" class="btn btn-secondary" onclick="location.href='./bbs?param=bbslist'">작성 취소</button>

</form>

</div>



</body>
</html>
