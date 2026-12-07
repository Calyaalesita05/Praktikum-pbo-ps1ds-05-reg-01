
package servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/PrakServlet")
public class PrakServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Menentukan tipe konten respons ke browser berupa HTML dengan encoding UTF-8
        response.setContentType("text/html;charset=UTF-8");

        // Mengambil data yang dikirim dari input form berdasarkan atribut 'name'
        String nim = request.getParameter("nim");
        String nama = request.getParameter("nama");

        // Memformat teks sebelum dikirim kembali ke tampilan
        nim = "NIM Anda adalah: " + nim;
        nama = "Nama Anda adalah: " + nama;

        // Menyimpan data ke dalam scope request agar bisa dibaca oleh index.jsp
        request.setAttribute("nim", nim);
        request.setAttribute("nama", nama);

        // Meneruskan request beserta atributnya ke halaman index.jsp
        request.getRequestDispatcher("index.jsp").forward(request, response);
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