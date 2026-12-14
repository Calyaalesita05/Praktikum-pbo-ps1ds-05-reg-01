
<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Edit Eksperimen</title>
    </head>
    <body>
        <h2>Form Edit Eksperimen</h2>

        <%
            String id = request.getParameter("id");
            String namaModel = "";
            String algoritma = "";
            String akurasi = "";

            JDBC db = new JDBC();

            if (db.isConnected && id != null) {
                ResultSet rs = db.getData(
                    "SELECT * FROM eksperimen WHERE id = '" + id + "'"
                );

                if (rs != null && rs.next()) {
                    namaModel = rs.getString("nama_model");
                    algoritma = rs.getString("algoritma");
                    akurasi = rs.getString("akurasi");
                } else {
                    out.print("<p>Data eksperimen tidak ditemukan.</p>");
                }

                db.disconnect();
            } else {
                out.print("<p>Koneksi database gagal atau ID tidak tersedia.</p>");
            }

            String error = request.getParameter("error");

            if ("invalid".equals(error)) {
                out.print("<p style='color:red;'>Akurasi harus berupa angka antara 0 sampai 100!</p>");
            }
        %>

        <form action="EksperimenServlet" method="POST">
            <input type="hidden" name="m" value="upd">
            <input type="hidden" name="id" value="<%= id %>">

            <p>
                Nama Model:
                <input type="text" name="nama_model"
                       value="<%= namaModel %>" required>
            </p>

            <p>
                Algoritma:
                <input type="text" name="algoritma"
                       value="<%= algoritma %>" required>
            </p>

            <p>
                Akurasi (%):
                <input type="number" name="akurasi"
                       value="<%= akurasi %>"
                       min="0" max="100" step="any" required>
            </p>

            <button type="submit">Update</button>
        </form>

        <p>
            <a href="daftareksperimen.jsp">Kembali ke Daftar Eksperimen</a>
        </p>
    </body>
</html>