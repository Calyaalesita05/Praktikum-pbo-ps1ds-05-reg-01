
<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Daftar Eksperimen</title>
    </head>
    <body>
        <h2>Daftar Eksperimen Model Machine Learning</h2>

        <%
            JDBC db = new JDBC();

            if (db.isConnected) {

                // Mengambil ringkasan statistik menggunakan SQL
                ResultSet statistik = db.getData(
                    "SELECT COUNT(*) AS total, "
                    + "AVG(akurasi) AS rata_rata, "
                    + "MAX(akurasi) AS tertinggi "
                    + "FROM eksperimen"
                );

                if (statistik != null && statistik.next()) {
                    out.print("<h3>Ringkasan Statistik</h3>");
                    out.print("<p>Jumlah Total Eksperimen: "
                            + statistik.getInt("total") + "</p>");

                    double rataRata = statistik.getDouble("rata_rata");
                    if (statistik.wasNull()) {
                        out.print("<p>Rata-rata Akurasi: 0%</p>");
                    } else {
                        out.print("<p>Rata-rata Akurasi: "
                                + String.format("%.2f", rataRata) + "%</p>");
                    }

                    double tertinggi = statistik.getDouble("tertinggi");
                    if (statistik.wasNull()) {
                        out.print("<p>Akurasi Tertinggi: 0%</p>");
                    } else {
                        out.print("<p>Akurasi Tertinggi: "
                                + tertinggi + "%</p>");
                    }
                }

                out.print("<p><a href='tambaheksperimen.jsp'>+ Tambah Eksperimen</a></p>");

                out.print("<table border='1' cellpadding='6' cellspacing='0'>");
                out.print("<tr>");
                out.print("<th>ID</th>");
                out.print("<th>Nama Model</th>");
                out.print("<th>Algoritma</th>");
                out.print("<th>Akurasi (%)</th>");
                out.print("<th>Status</th>");
                out.print("<th>Aksi</th>");
                out.print("</tr>");

                ResultSet rs = db.getData("SELECT * FROM eksperimen");

                while (rs != null && rs.next()) {
                    int id = rs.getInt("id");
                    String namaModel = rs.getString("nama_model");
                    String algoritma = rs.getString("algoritma");
                    double akurasi = rs.getDouble("akurasi");

                    String status;
                    if (akurasi >= 80) {
                        status = "Baik";
                    } else {
                        status = "Perlu Ditingkatkan";
                    }

                    out.print("<tr>");
                    out.print("<td>" + id + "</td>");
                    out.print("<td>" + namaModel + "</td>");
                    out.print("<td>" + algoritma + "</td>");
                    out.print("<td>" + akurasi + "</td>");
                    out.print("<td>" + status + "</td>");
                    out.print("<td><a href='editeksperimen.jsp?id="
                            + id + "'>Update</a></td>");
                    out.print("</tr>");
                }

                out.print("</table>");

                db.disconnect();

            } else {
                out.print("<p>Koneksi database gagal: " + db.message + "</p>");
            }
        %>
    </body>
</html>