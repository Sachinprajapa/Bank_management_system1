

package com.DAO;

import com.entity.BookDtls;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class BookDAOImpl implements BookDAO {
    
    private Connection conn;
    
    public BookDAOImpl(Connection conn){
        this.conn = conn;
    }
    
    // ================= ADD BOOK =================
    public boolean addBooks(BookDtls b) {
        boolean f = false;
        try {
            String sql = "INSERT INTO book_dtls(bookname, author, price, bookCategory, status, photo, email) VALUES(?,?,?,?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, b.getBookName());
            ps.setString(2, b.getAuthor());
            ps.setString(3, b.getPrice());
            ps.setString(4, b.getBookCategory());
            ps.setString(5, b.getStatus());
            ps.setString(6, b.getPhotoName());
            ps.setString(7, b.getEmail());

            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    // ================= GET ALL BOOKS =================
    public List<BookDtls> getAllBooks() {
        List<BookDtls> list = new ArrayList<>();
        try {
            String sql = "SELECT * FROM book_dtls";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                BookDtls b = new BookDtls();
                b.setBookId(rs.getInt("bookId"));
                b.setBookName(rs.getString("bookname"));
                b.setAuthor(rs.getString("author"));
                b.setPrice(rs.getString("price"));
                b.setBookCategory(rs.getString("bookCategory"));
                b.setStatus(rs.getString("status"));
                b.setPhotoName(rs.getString("photo"));
                b.setEmail(rs.getString("email"));
                list.add(b);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ================= GET BOOK BY ID =================
    public BookDtls getBookById(int id) {
        BookDtls b = null;
        try {
            String sql = "SELECT * FROM book_dtls WHERE bookId=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                b = new BookDtls();
                b.setBookId(rs.getInt("bookId"));
                b.setBookName(rs.getString("bookname"));
                b.setAuthor(rs.getString("author"));
                b.setPrice(rs.getString("price"));
                b.setBookCategory(rs.getString("bookCategory"));
                b.setStatus(rs.getString("status"));
                b.setPhotoName(rs.getString("photo"));
                b.setEmail(rs.getString("email"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return b;
    }
    
    // ================= UPDATE BOOK =================
    public boolean updateEditBooks(BookDtls b) {
        boolean f = false;
        try {
            String sql = "UPDATE book_dtls SET bookname=?, author=?, price=?, status=? WHERE bookId=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, b.getBookName());
            ps.setString(2, b.getAuthor());
            ps.setString(3, b.getPrice());
            ps.setString(4, b.getStatus());
            ps.setInt(5, b.getBookId());
            
            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    // ================= DELETE BOOK =================
    public boolean deleteBooks(int id) {
        boolean f = false;
        try {
            String sql = "DELETE FROM book_dtls WHERE bookId=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }
    
    public List<BookDtls> getNewBook() {
    List<BookDtls> list = new ArrayList<>();
    BookDtls b = null;

    try {
        String sql = "select * from book_dtls  where bookCategory=? and status=? order by bookId DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, "New");
        ps.setString(2, "New");
        ResultSet rs = ps.executeQuery();

        int i = 1;
        while (rs.next() && i <= 4) {
            b = new BookDtls();
            b.setBookId(rs.getInt(1));
            b.setBookName(rs.getString(2));
            b.setAuthor(rs.getString(3));
            b.setPrice(rs.getString(4));
            b.setBookCategory(rs.getString(5));
            b.setStatus(rs.getString(6));
            b.setPhotoName(rs.getString(7));
            b.setEmail(rs.getString(8));

            //System.out.println("👉 Found Book: " + b.getBookName());  // Debug log

            list.add(b);
            i++;
        }
       // System.out.println("👉 Total Books Fetched: " + list.size()); // Debug log
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}

    public List<BookDtls> getRecentBooks(){
        
        List<BookDtls> list = new ArrayList<>();
    BookDtls b = null;

    try {
        String sql = "select * from book_dtls  where status=? order by bookId DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, "New");
      
        ResultSet rs = ps.executeQuery();

        int i = 1;
        while (rs.next() && i <= 4) {
            b = new BookDtls();
            b.setBookId(rs.getInt(1));
            b.setBookName(rs.getString(2));
            b.setAuthor(rs.getString(3));
            b.setPrice(rs.getString(4));
            b.setBookCategory(rs.getString(5));
            b.setStatus(rs.getString(6));
            b.setPhotoName(rs.getString(7));
            b.setEmail(rs.getString(8));

            //System.out.println("👉 Found Book: " + b.getBookName());  // Debug log

            list.add(b);
            i++;
        }
       // System.out.println("👉 Total Books Fetched: " + list.size()); // Debug log
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
        
    }
    
    public List<BookDtls> getOldBooks(){
        
        List<BookDtls> list = new ArrayList<>();
    BookDtls b = null;

    try {
        String sql = "select * from book_dtls  where bookCategory=? and status=? order by bookId DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, "Old");
        ps.setString(2, "Active");
        ResultSet rs = ps.executeQuery();

        int i = 1;
        while (rs.next() && i <= 4) {
            b = new BookDtls();
            b.setBookId(rs.getInt(1));
            b.setBookName(rs.getString(2));
            b.setAuthor(rs.getString(3));
            b.setPrice(rs.getString(4));
            b.setBookCategory(rs.getString(5));
            b.setStatus(rs.getString(6));
            b.setPhotoName(rs.getString(7));
            b.setEmail(rs.getString(8));

            //System.out.println("👉 Found Book: " + b.getBookName());  // Debug log

            list.add(b);
            i++;
        }
       // System.out.println("👉 Total Books Fetched: " + list.size()); // Debug log
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}
 
    public List<BookDtls> getAllRecentBook(){
        
     List<BookDtls> list = new ArrayList<>();
    BookDtls b = null;

    try {
        String sql = "select * from book_dtls  where status=? order by bookId DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, "New");
      
        ResultSet rs = ps.executeQuery();

      
        while (rs.next()) {
            b = new BookDtls();
            b.setBookId(rs.getInt(1));
            b.setBookName(rs.getString(2));
            b.setAuthor(rs.getString(3));
            b.setPrice(rs.getString(4));
            b.setBookCategory(rs.getString(5));
            b.setStatus(rs.getString(6));
            b.setPhotoName(rs.getString(7));
            b.setEmail(rs.getString(8));

            //System.out.println("👉 Found Book: " + b.getBookName());  // Debug log

            list.add(b);
          
        }
       // System.out.println("👉 Total Books Fetched: " + list.size()); // Debug log
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
        
    }
    
    public List<BookDtls> getAllNewBook(){
       
     List<BookDtls> list = new ArrayList<>();
    BookDtls b = null;

    try {
        String sql = "select * from book_dtls  where bookCategory=? and status=? order by bookId DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, "New");
        ps.setString(2, "New");
        ResultSet rs = ps.executeQuery();

               while (rs.next()) {
            b = new BookDtls();
            b.setBookId(rs.getInt(1));
            b.setBookName(rs.getString(2));
            b.setAuthor(rs.getString(3));
            b.setPrice(rs.getString(4));
            b.setBookCategory(rs.getString(5));
            b.setStatus(rs.getString(6));
            b.setPhotoName(rs.getString(7));
            b.setEmail(rs.getString(8));

            //System.out.println("👉 Found Book: " + b.getBookName());  // Debug log

            list.add(b);
            
        }
       // System.out.println("👉 Total Books Fetched: " + list.size()); // Debug log
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}
    
    public List<BookDtls> getAllOldBook(){
        
       List<BookDtls> list = new ArrayList<>();
    BookDtls b = null;

    try {
        String sql = "select * from book_dtls  where bookCategory=? and status=? order by bookId DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, "Old");
        ps.setString(2, "Active");
        ResultSet rs = ps.executeQuery();

       
        while (rs.next()) {
            b = new BookDtls();
            b.setBookId(rs.getInt(1));
            b.setBookName(rs.getString(2));
            b.setAuthor(rs.getString(3));
            b.setPrice(rs.getString(4));
            b.setBookCategory(rs.getString(5));
            b.setStatus(rs.getString(6));
            b.setPhotoName(rs.getString(7));
            b.setEmail(rs.getString(8));

            //System.out.println("👉 Found Book: " + b.getBookName());  // Debug log

            list.add(b);
           
        }
       // System.out.println("👉 Total Books Fetched: " + list.size()); // Debug log
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}
    
    public List<BookDtls> getBookByOld(String email, String cate){
        
         List<BookDtls> list=new ArrayList<BookDtls>();
         BookDtls b=null;
         
            try {
                String sql="select * from book_dtls where bookCategory=? and email=?";
                PreparedStatement ps=conn.prepareStatement(sql);
                ps.setString(1, cate);
                ps.setString(2, email);
                
                ResultSet rs=ps.executeQuery();
                while (rs.next()) {                    
                    b=new BookDtls();
                     b.setBookId(rs.getInt(1));
            b.setBookName(rs.getString(2));
            b.setAuthor(rs.getString(3));
            b.setPrice(rs.getString(4));
            b.setBookCategory(rs.getString(5));
            b.setStatus(rs.getString(6));
            b.setPhotoName(rs.getString(7));
            b.setEmail(rs.getString(8));
            
            list.add(b);
                }
            } catch (Exception e) {
               e.printStackTrace();
            }
 
      
         return list;
      
        }
        
        public boolean oldBookDelete(String email, String cat,int id){
            
            boolean f=false;
            try{
                String sql="delete from book_dtls where bookCategory=? and email=? and bookId=?";
                PreparedStatement ps=conn.prepareStatement(sql);
                ps.setString(1, cat);
                ps.setString(2, email);
                ps.setInt(3, id);
                
                int i=ps.executeUpdate();
                if(i==1){
                    f=true;
                }
            }catch(Exception e){
                e.printStackTrace();
            }
            return f;
        }
        
        public List<BookDtls> getBookBySerch(String ch){
            
           List<BookDtls> list=new ArrayList<BookDtls>();
         BookDtls b=null;
         
            try {
                String sql="select * from book_dtls where bookName like ? or author like ? or bookCategory like ? and status=?";
                PreparedStatement ps=conn.prepareStatement(sql);
                ps.setString(1, "%"+ch+"%");
                ps.setString(2, "%"+ch+"%");
                ps.setString(3, "%"+ch+"%");
                ps.setString(4, "Active");
                
                ResultSet rs=ps.executeQuery();
                while (rs.next()) {                    
                    b=new BookDtls();
                     b.setBookId(rs.getInt(1));
            b.setBookName(rs.getString(2));
            b.setAuthor(rs.getString(3));
            b.setPrice(rs.getString(4));
            b.setBookCategory(rs.getString(5));
            b.setStatus(rs.getString(6));
            b.setPhotoName(rs.getString(7));
            b.setEmail(rs.getString(8));
            
            list.add(b);
                }
            } catch (Exception e) {
               e.printStackTrace();
            }
 
      
         return list;
        }
        
       }




