package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Passenger;
import services.PassengerServices;

@WebServlet("/Updateride")
public class Updateride extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public Updateride() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int rideid = Integer.parseInt(request.getParameter("rideid"));
        PassengerServices service = new PassengerServices();
        Passenger p = service.getPassengerById(rideid);
        request.setAttribute("p", p);
        request.getRequestDispatcher("/Edit_Ride.jsp").forward(request, response);
    }

    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Passenger p = new Passenger();
        p.setRideid(Integer.parseInt(request.getParameter("rideid")));
        p.setStartdestination(request.getParameter("startdestination"));
        p.setEnddestination(request.getParameter("enddestination"));
        p.setRide_date(request.getParameter("date"));
        p.setRide_time(request.getParameter("time"));
        p.setPhonenumber(request.getParameter("phonenumber"));

        new PassengerServices().updatePassenger(p);
        response.sendRedirect("Readride");
    }


}