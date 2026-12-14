
package classes;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import java.sql.ResultSet;

public class JDBC {

    Connection con;
    Statement stmt;
    public boolean isConnected;
    public String message;

    // Konstruktor untuk menghubungkan database
    public JDBC() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            String url = "jdbc:mysql://localhost:3306/test?useSSL=false&serverTimezone=Asia/Jakarta";
            String password = System.getenv("DB_PASSWORD");

            if (password == null) {
                throw new Exception("Environment variable DB_PASSWORD belum diatur");
            }

            con = DriverManager.getConnection(
                url,
                "root",
                password
            );

            stmt = con.createStatement();

            isConnected = true;
            message = "DB connected";

        } catch (Exception e) {
            isConnected = false;
            message = e.getMessage();
        }
    }

    // Menjalankan query INSERT, UPDATE, dan DELETE
    public void runQuery(String query) {
        try {
            if (stmt == null) {
                message = "Statement belum siap (koneksi gagal)";
                return;
            }

            int result = stmt.executeUpdate(query);
            message = "info: " + result + " rows affected";

        } catch (Exception e) {
            message = e.getMessage();
        }
    }

    // Mengambil data dari database
    public ResultSet getData(String query) {
        ResultSet rs = null;

        try {
            if (stmt == null) {
                message = "Statement belum siap (koneksi gagal)";
                return null;
            }

            rs = stmt.executeQuery(query);

        } catch (Exception e) {
            message = e.getMessage();
        }

        return rs;
    }

    // Menutup koneksi database
    public void disconnect() {
        try {
            if (stmt != null) {
                stmt.close();
            }

            if (con != null) {
                con.close();
            }

            message = "DB disconnected";

        } catch (Exception e) {
            message = e.getMessage();
        }
    }
}