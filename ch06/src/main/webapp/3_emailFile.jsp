<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>이메일 작성하기</title>
</head>
<body>
    <form action="./proc/sendEmail.jsp" method="post">
        <table border="1">
            <tr>
                <th>보내는 사람</th>
                <td><input type="text" name="sender"></td>
            </tr>
            <tr>
                <th>받는 사람</th>
                <td><input type="text" name="receiver"></td>
            </tr>
            <tr>
                <th>제목</th>
                <td><input type="text" name="title"></td> </tr>
            <tr>
                <th>내용</th>
                <td><textarea name="content" rows="20" cols="50"></textarea></td> 
            </tr>
            <tr>
                <td colspan="2" align="center">
                    <input type="submit" value="전송">
                </td>
            </tr>
        </table>
    </form>
</body>
</html>