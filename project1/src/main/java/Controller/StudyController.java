package Controller;

import study.StudyDAO;
import study.StudyDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;

@WebServlet("/StudyController")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 50
)
public class StudyController extends HttpServlet {
    
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void requestPro(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        String userId = (String) session.getAttribute("userId");
        
        // 로그인 상태 체크
        if (userId == null) {
            response.sendRedirect("member/login.jsp");
            return;
        }

        StudyDAO dao = new StudyDAO();

        // 1. 글 작성
        if ("write".equals(action)) {
            if (!"admin".equals(userId)) {
                response.sendRedirect("Study/StudyMain.jsp");
                return;
            }
            
            Part filePart = request.getPart("image");
            String imagePath = null;
            
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = filePart.getSubmittedFileName();
                fileName = System.currentTimeMillis() + "_" + fileName;
                
                String uploadPath = request.getServletContext().getRealPath("") + File.separator + "uploads";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdir();
                }
                
                filePart.write(uploadPath + File.separator + fileName);
                imagePath = "uploads/" + fileName;
            }

            StudyDTO post = new StudyDTO(0, request.getParameter("title"), request.getParameter("content"), userId, imagePath);
            dao.insertPost(post);
            response.sendRedirect("Study/StudyMain.jsp");
            
        // 2. 글 수정 (이미지 유지 / 삭제 / 교체 처리)
        } else if ("update".equals(action)) {
            int postId = Integer.parseInt(request.getParameter("postId"));
            StudyDTO post = dao.getPostById(postId);
            
            if (post != null && ("admin".equals(userId) || userId.equals(post.getAuthor()))) {
                post.setTitle(request.getParameter("title"));
                post.setContent(request.getParameter("content"));
                
                String existingImage = request.getParameter("existingImage");
                String deleteImage = request.getParameter("deleteImage");
                
                String finalImagePath = existingImage;
                
                // 기존 사진 삭제 체크박스를 선택한 경우
                if ("true".equals(deleteImage)) {
                    finalImagePath = null;
                }
                
                // 새로운 이미지 파일이 업로드된 경우
                Part filePart = request.getPart("image");
                if (filePart != null && filePart.getSize() > 0) {
                    String fileName = filePart.getSubmittedFileName();
                    fileName = System.currentTimeMillis() + "_" + fileName;
                    
                    String uploadPath = request.getServletContext().getRealPath("") + File.separator + "uploads";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) {
                        uploadDir.mkdir();
                    }
                    
                    filePart.write(uploadPath + File.separator + fileName);
                    finalImagePath = "uploads/" + fileName;
                }
                
                post.setImagePath(finalImagePath);
                dao.updatePost(post);
            }
            response.sendRedirect("Study/detail.jsp?id=" + postId);
            
        // 3. 글 삭제
        } else if ("delete".equals(action)) {
            int postId = Integer.parseInt(request.getParameter("postId"));
            StudyDTO post = dao.getPostById(postId);
            
            if (post != null && ("admin".equals(userId) || userId.equals(post.getAuthor()))) {
                dao.deletePost(postId);
            }
            response.sendRedirect("Study/StudyMain.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException { 
        requestPro(request, response); 
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException { 
        requestPro(request, response); 
    }
}