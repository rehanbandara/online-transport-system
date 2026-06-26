package servlet;

import model.Passenger;
import services.PassengerServices;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/Createride") //create servlet
public class Createride extends HttpServlet {
	private static final long serialVersionUID = 1L;
 
    public Createride() {
        super();
        
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	// doPost - data servlet ekt gnn method ekk
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// 1st step
		Passenger p = new Passenger(); // object hadla values set krn
		
		p.setStartdestination(request.getParameter("startdestination")); 
		p.setEnddestination(request.getParameter("enddestination"));
		p.setRide_date(request.getParameter("ride_date"));
		p.setRide_time(request.getParameter("ride_time"));
		p.setPhonenumber(request.getParameter("phonenumber"));
		
		// p.setAge(Integer.parseInt(request.getParameter("age")));  text convert to int
		
		// 2nd step - service clz ekn object hdnawa
		PassengerServices s = new PassengerServices();
		
		// step 1 gath data service ektth ywnw database ek update krnn
		s.createride(p);
		
		// 3rd step   - anthimt data yana thana
		RequestDispatcher dispatcher = request.getRequestDispatcher("/ViewPassengerProfile");
		// read table dashboard ekt redirect
		
		dispatcher.forward(request, response);
	}
	

}
