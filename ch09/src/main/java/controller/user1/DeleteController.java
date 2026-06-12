package controller.user1;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import com.google.gson.Gson;
import com.google.gson.JsonObject;

import dto.User1DTO;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.User1Service;

@WebServlet("/user1/delete.do")
public class DeleteController extends HttpServlet {

	private static final long serialVersionUID = 1L;
	
	// Service 가져오기
	private User1Service service = User1Service.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		resp.setHeader("Access-Control-Allow-Origin", "*");
		resp.setHeader("Access-Control-Allow-Methods", "GET, POST, OPTIONS");
		resp.setHeader("Access-Control-Allow-Headers", "Content-Type");
		
		// 전송 데이터 수신
		String userid = req.getParameter("userid");
		String mode = req.getParameter("mode");
		System.out.println(userid);
		
		// 삭제 요청 서비스 메서드 호출
		service.remove(userid);
		
		if(mode == null) {
			// 목록 리다이렉트
			resp.sendRedirect("/ch09/user1/list.do?delete=success");
		} else if("json".equals(mode)) { // 👈 안전하게 "json".equals(mode)로 비교 권장
			
			// JSON 생성
			JsonObject json = new JsonObject();
			json.addProperty("userid", userid);
			
			// 사용자에게 JSON 응답 설정 (getWriter 호출 전에 세팅 필수)
			resp.setContentType("application/json;charset=UTF-8");
			
			// 2. [보완] 안정적인 스트림 출력을 위해 PrintWriter 객체 사용
			PrintWriter out = resp.getWriter();
			out.print(json.toString());
			out.flush();
			out.close();
		}
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
	}
}