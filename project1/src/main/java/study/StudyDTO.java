package study;

public class StudyDTO {
    private int postId;
    private String title;
    private String content;
    private String author;
    private String imagePath; // 추가된 부분

    public StudyDTO() {}

    public StudyDTO(int postId, String title, String content, String author, String imagePath) {
        this.postId = postId;
        this.title = title;
        this.content = content;
        this.author = author;
        this.imagePath = imagePath;
    }

    public int getPostId() { return postId; }
    public void setPostId(int postId) { this.postId = postId; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }
    
    // Getter & Setter 추가
    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }
}