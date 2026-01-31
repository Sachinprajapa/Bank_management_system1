//package com.DB;
//
//import java.sql.Connection;
//import java.sql.DriverManager;
//
//public class DBConnect {
//    private static Connection conn;
//
//    public static Connection getConn() {
//        try {
//            if (conn == null || conn.isClosed()) {
//                Class.forName("com.mysql.cj.jdbc.Driver");
//                conn = DriverManager.getConnection(
//                        "jdbc:mysql://localhost:3306/ebook-app",
//                        "root",
//                        "system"
//                );
//                System.out.println("✅ Database Connected Successfully");
//            }
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//        return conn;
//    }
//}


package com.DB;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {
    private static Connection conn;

    public static Connection getConn() {
        try {
            if (conn == null || conn.isClosed()) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/ebook-app",
                        "root",
                        "system"
                );
                System.out.println("✅ Database Connected Successfully");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }
}
