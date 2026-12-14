
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tambah Eksperimen</title>
    </head>
    <body>
        <h2>Form Tambah Eksperimen</h2>

        <%
            String error = request.getParameter("error");

            if ("invalid".equals(error)) {
                out.print("<p style='color:red;'>Akurasi harus berupa angka antara 0 sampai 100!</p>");
            }
        %>

        <form action="EksperimenServlet" method="POST">
            <p>
                Nama Model:
                <input type="text" name="nama_model" required>
            </p>

            <p>
                Algoritma:
                <input type="text" name="algoritma" required>
            </p>

            <p>
                Akurasi (%):
                <input type="number" name="akurasi" step="any" required>
            </p>

            <button type="submit">Simpan</button>
        </form>

        <p>
            <a href="daftareksperimen.jsp">Kembali ke Daftar Eksperimen</a>
        </p>
    </body>
</html>