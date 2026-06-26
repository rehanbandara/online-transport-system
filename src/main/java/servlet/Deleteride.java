package servlet;


import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import services.PassengerServices;

@WebServlet("/Deleteride")
public class Deleteride extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public Deleteride() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	int rideid = Integer.parseInt(request.getParameter("rideid"));

        PassengerServices service = new PassengerServices();
        service.Deleteride(rideid);

        response.sendRedirect(request.getContextPath() + "/Readride");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}