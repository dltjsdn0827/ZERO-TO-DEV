package Controller;

import member.MemberDAO;
import member.MemberDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/MemberServlet")
public class MemberServlet extends HttpServlet {
    
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void requestPro(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        MemberDAO dao = new MemberDAO();
        HttpSession session = request.getSession();

        if ("signup".equals(action)) {
            MemberDTO member = new MemberDTO(
                request.getParameter("id"), request.getParameter("password"),
                request.getParameter("name"), request.getParameter("email")
            );
            if (dao.signup(member)) {
                response.sendRedirect("member/login.jsp");
            } else {
                response.sendRedirect("member/signup.jsp?error=1");
            }
            
        } else if ("login".equals(action)) {
            String id = request.getParameter("id");
            String pw = request.getParameter("password");
            
            // 관리자 로그인 검증
            if ("admin".equals(id) && "1234".equals(pw)) {
                session.setAttribute("userId", id);
                response.sendRedirect("member/main.jsp"); // main.jsp로 이동 (우측 상단 관리자 버튼 노출)
                return;
            }
            
            // 일반 사용자 로그인
            if (dao.login(id, pw)) {
                session.setAttribute("userId", id);
                response.sendRedirect("member/main.jsp");
            } else {
                response.sendRedirect("member/login.jsp?error=1");
            }
            
        } else if ("update".equals(action)) {
            String id = (String) session.getAttribute("userId");
            if (id != null) {
                MemberDTO member = new MemberDTO(id, request.getParameter("password"), request.getParameter("name"), request.getParameter("email"));
                dao.update(member);
            }
            response.sendRedirect("member/main.jsp");
            
        } else if ("delete".equals(action)) {
            String id = (String) session.getAttribute("userId");
            if (id != null && dao.delete(id)) {
                session.invalidate();
                response.sendRedirect("member/main.jsp");
            }
            
        } else if ("logout".equals(action)) {
            session.invalidate();
            response.sendRedirect("member/main.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException { 
        requestPro(request, response); 
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException { 
        requestPro(request, response); 
    }
}