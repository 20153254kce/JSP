<%@page import="java.io.BufferedOutputStream"%>
<%@page import="java.io.FileInputStream"%>
<%@page import="java.io.BufferedInputStream"%>
<%@page import="java.awt.image.DataBufferDouble"%>
<%@page import="java.net.URLEncoder"%>
<%@page import="sub1.FileDTO"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="javax.sql.DataSource"%>
<%@page import="javax.naming.Context"%>
<%@page import="javax.naming.InitialContext"%>
<%@page import="java.util.UUID"%>
<%@page import="java.io.File"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
	/*
		파일 다운로드 처리
	*/
	
	// 전송 데이터 수신
	String no = request.getParameter("no");
	
	/*
		데이터베이스 조회 처리
	*/
	FileDTO file = null; // 선언
	
	try {
		Context ctx = (Context) new InitialContext().lookup("java:comp/env");
		DataSource ds = (DataSource) ctx.lookup("jdbc/studydb");
		
		Connection conn = ds.getConnection();
		
		String sql = "DELETE FROM FileTable WHERE no = ?";  
		PreparedStatement psmt = conn.prepareStatement(sql);
		psmt.setString(1, no);
		
		psmt.executeUpdate();
		
		psmt.close();
		conn.close();		
		
	}catch (Exception e){
		e.printStackTrace();
	}
	
	String path = application.getRealPath("/upload");
	File savedFile = new File(path = File.separator + "삭제할파일명");
	
	response.sendRedirect("../2_fileDownload.jsp?delete=sucess");
	
%>

