<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>result1</title>
	</head>
	<body>
		<h3>result1 결과 페이지</h3>
		
		<%
			// 전송 데이터 수신
			String params = request.getQueryString(); //주소창의 ? 뒤에 붙어 있는 쿼리스트링 전체를 문자열로 통째로 가져옴
			String userid = request.getParameter("userid"); // 쿼리스트링에서 userid 의 값만 가져옴
		%>
		
		<p>
			파라미터 : <%= params %><br>
			전송값 : <%= userid %><br>
		</p>
		
		<a href="../1_request.jsp">1_request</a>
	</body>
</html>