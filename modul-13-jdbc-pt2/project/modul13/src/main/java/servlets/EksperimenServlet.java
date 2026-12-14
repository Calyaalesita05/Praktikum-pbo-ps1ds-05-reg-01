
package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EksperimenServlet", urlPatterns = {"/EksperimenServlet"})
public class EksperimenServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String menu = request.getParameter("m");
        String id = request.getParameter("id");
        String namaModel = request.getParameter("nama_model");
        String algoritma = request.getParameter("algoritma");
        String akurasiInput = request.getParameter("akurasi");

        // Validasi input akurasi
        double akurasi;

        try {
            if (akurasiInput == null || akurasiInput.trim().isEmpty()) {
                throw new NumberFormatException();
            }

            akurasi = Double.parseDouble(akurasiInput);

            if (akurasi < 0 || akurasi > 100) {
                response.sendRedirect(
                        "upd".equals(menu)
                        ? "editeksperimen.jsp?id=" + id + "&error=invalid"
                        : "tambaheksperimen.jsp?error=invalid"
                );
                return;
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                    "upd".equals(menu)
                    ? "editeksperimen.jsp?id=" + id + "&error=invalid"
                    : "tambaheksperimen.jsp?error=invalid"
            );
            return;
        }

        JDBC db = new JDBC();

        if (db.isConnected) {

            if ("upd".equals(menu)) {
                db.runQuery("UPDATE eksperimen SET nama_model = '"
                        + namaModel + "', algoritma = '" + algoritma
                        + "', akurasi = " + akurasi
                        + " WHERE id = '" + id + "'");

            } else {
                db.runQuery("INSERT INTO eksperimen "
                        + "(nama_model, algoritma, akurasi) VALUES ('"
                        + namaModel + "', '" + algoritma + "', "
                        + akurasi + ")");
            }

            db.disconnect();

            response.sendRedirect("daftareksperimen.jsp");

        } else {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Koneksi database gagal: " + db.message);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}