package sub1;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.ServletSecurityElement;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * 1) web.xml 설정
 * 2) 어노테이션 (서블릿 클래스)
 */

@WebServlet("/welcome.do")
public class welcomeServlet extends HttpServlet{
	
	private static final long serialVersionUID = 1L;
	
	@Override
	public void init() throws ServletException {
		// 서블릿이 최초 요청될 때 한번만 실행
		System.out.println("WelcomeServlet init...");

	}
	
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
	        throws ServletException, IOException {
	    System.out.println("WelcomeServlet doGet");
	    
	    // 1. 응답 콘텐츠 타입 및 인코딩 설정 (오타 수정 및 대입 제거)
	    response.setContentType("text/html;charset=UTF-8");
	    
	    // 2. 출력 스트림 얻기 (변수명 수정)
	    PrintWriter writer = response.getWriter();
	    
	    // 3. HTML 생성 (따옴표 이스케이프 및 닫는 태그 오타 수정)
	    writer.println("<html>");
	    writer.println("<head>");
	    writer.println("<meta charset=\"utf-8\"/>");
	    writer.println("<title>Welcome Servlet</title>");
	    writer.println("</head>");
	    writer.println("<body>");
	    writer.println("<h3>Welcome Servlet</h3>");
	    writer.println("<a href=\"/ch08/1_ServletTest.jsp\">메인페이지</a>");
	    writer.println("</body>");
	    writer.println("</html>");
	    writer.close();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
	        throws ServletException, IOException {
	    // POST 요청 처리
		
		String userId = request.getParameter("userId");
		String name = request.getParameter("pass");

	}
	
	@Override
	public void destroy() {
		// TODO Auto-generated method stub
		System.out.println("HelloServlet destroy");
	}
}
