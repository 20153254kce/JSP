package controller.user5;

import java.io.IOException;

import dto.User5DTO;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.User5Service;

@WebServlet("/user5/modify.do")
public class ModifyController extends HttpServlet {

	private static final long serialVersionUID = 1L;
	
	// 서비스 가져오기
	private User5Service service = User5Service.getInstance();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		// 전송 데이터 수신, 항상 수신데이터 출력해서 확인하는 습관!!!
		String seq = req.getParameter("seq");
		System.out.println(seq);
		
		int seqInt = Integer.parseInt(seq);
		// 수정 데이터 조회
		User5DTO dto = service.findbyId(seqInt);
		
		// View 데이터 참조
		req.setAttribute("user5DTO", dto);
		
		
		// View forward
		RequestDispatcher dispatcher = req.getRequestDispatcher("/WEB-INF/views/user5/modify.jsp");
		dispatcher.forward(req, resp);
	}
	
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		// 1. 전송 데이터 수신 (전부 String으로 받기)
		String seq = req.getParameter("seq");
		String name = req.getParameter("name");
		String gender = req.getParameter("gender");
		String age = req.getParameter("age");
		String addr = req.getParameter("addr");
		
		// 2. 서비스 전송 객체 생성
		User5DTO dto = new User5DTO();
		
		// 우리가 DTO에 만들어둔 String 전용 오버로딩 메서드가 여기서 빛을 발합니다!
		dto.setSeq(seq); 
		dto.setName(name);
		dto.setGender(gender);
		dto.setAge(age);
		dto.setAddr(addr);		
		
		// 3. 수정 서비스 메서드 호출
		service.modify(dto);
		
		// 4. 목록 리다이렉트
		resp.sendRedirect("/ch09/user5/list.do?modify=success");
	}
	

}