<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection" %>
<%@ page import="util.DBHelper" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>DB 연결 테스트</title>
</head>
<body>
    <h2>톰캣 DBCP 연결 테스트</h2>
    <hr>
    <%
        DBHelper dbHelper = new DBHelper();
        Connection conn = null;
        
        try {
            // DBHelper의 getConnection() 메서드 호출
            conn = dbHelper.getConnection();
            
            if (conn != null) {
                out.println("<h3 style='color: blue;'>🎉 DB 연결 성공! (Connection 객체 생성됨)</h3>");
                out.println("<p>Connection : " + conn.toString() + "</p>");
            }
            
        } catch (Exception e) {
            out.println("<h3 style='color: red;'>❌ DB 연결 실패...</h3>");
            out.println("<p>에러 메시지: " + e.getMessage() + "</p>");
            // 콘솔창에 상세 에러 로그 출력
            e.printStackTrace();
        } finally {
            // 테스트가 끝나면 반드시 자원을 반납
            dbHelper.closeAll();
        }
    %>
</body>
</html>