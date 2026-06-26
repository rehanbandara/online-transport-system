package servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Passenger;
import services.PassengerServices;



@WebServlet("/Readride")
public class Readride extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public Readride() {
        super();
    }

    // GET method (fixed)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            PassengerServices service = new PassengerServices();
            List<Passenger> passengers = service.getAllRides();

            request.setAttribute("passengers", passengers);
            request.getRequestDispatcher("/DASHBOARD/RideDashboard.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Unable to load ride data.");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

}