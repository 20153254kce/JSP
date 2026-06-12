<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>1_ServletTest</title>
	</head>
	<body>
		<h3>서블릿 실습</h3>
		
		<a href="/ch08/hello.do">HelloServlet</a>
		<a href="/ch08/welcome.do">HelloServlet</a>
		<a href="/ch08/Greeting.do">GreetingServlet</a>
		
		<form action="./hello.do" method="post">
			<input type="text" value="userId"><br>
			<input type="password" name="pass"><br>
			<input type="submit">
		</form>
	</body>
</html>