<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Properties" %>
<%@ page import="jakarta.mail.Session" %>
<%@ page import="jakarta.mail.Authenticator" %>
<%@ page import="jakarta.mail.PasswordAuthentication" %>
<%@ page import="jakarta.mail.Message" %>
<%@ page import="jakarta.mail.MessagingException" %>
<%@ page import="jakarta.mail.Transport" %>
<%@ page import="jakarta.mail.internet.InternetAddress" %>
<%@ page import="jakarta.mail.internet.MimeMessage" %>

<%
    // 알림창에 띄울 메시지를 담을 변수
    String alertMessage = "";

    // 1. 전송 데이터 수신
    String sender = request.getParameter("sender");
    String receiver = request.getParameter("receiver");
    String title = request.getParameter("title");
    String content = request.getParameter("content");
    
    // 널 포인터 방지 (form 값이 정상적으로 넘어왔을 때만 실행)
    if (receiver != null && !receiver.isEmpty()) {
        
        // 2. Gmail SMTP 서버 설정
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");           
        props.put("mail.smtp.port", "587");                      
        props.put("mail.smtp.auth", "true");                     
        props.put("mail.smtp.starttls.enable", "true");          
        props.put("mail.smtp.ssl.protocols", "TLSv1.2");         
        
        // 3. 인증 정보 객체 생성
        final String username = "kceuni0405@gmail.com"; 
        final String password = "mbldxhwpwnbgjdgt"; 
        
        Session mailSession = Session.getInstance(props, new jakarta.mail.Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(username, password);
            }
        });
        
        // 4. 메일 메시지 작성 및 전송
        try {
            Message message = new MimeMessage(mailSession);
             
            message.setFrom(new InternetAddress(sender, "보내는 사람 이름", "UTF-8"));
            message.addRecipient(Message.RecipientType.TO, new InternetAddress(receiver));
            message.setSubject(title);
            message.setContent(content, "text/html;charset=UTF-8");
            
            // 5. 메일 전송
            Transport.send(message);
            
            // 성공 메시지 세팅
            alertMessage = "메일이 성공적으로 전송되었습니다.";
        
        } catch (MessagingException e) {
            e.printStackTrace();
            // 실패 메시지 세팅
            alertMessage = "메일 전송에 실패했습니다. 이클립스 콘솔 에러를 확인하세요.";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>메일 전송 결과</title>
    
    <script type="text/javascript">
        // 자바 변수(alertMessage)가 비어있지 않을 때만 alert을 띄웁니다.
        <% if (!alertMessage.isEmpty()) { %>
            alert("<%= alertMessage %>");
            // 알림창 확인 누른 후 메인 페이지나 이전 페이지로 이동시키는 것이 정석입니다.
            history.back(); 
        <% } %>
    </script>
</head>
<body>
    <h3>메일 전송 처리 중...</h3>
</body>
</html>