package servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Driver;
import services.DriverServices;


@WebServlet("/Update_driverProfile")
public class Update_driverProfile extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public Update_driverProfile() {
        super();
        
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		Driver dr = new Driver();
		
		

		dr.setFullname(request.getParameter("fullname"));
		dr.setLicense(request.getParameter("license"));
		dr.setDob(request.getParameter("dob"));
		dr.setPhone(request.getParameter("phone"));
		dr.setEmail(request.getParameter("email"));
		dr.setVehicle(request.getParameter("vehicle"));
		dr.setVehicleNumber(request.getParameter("vehicleNumber"));
		
		
		DriverServices service = new DriverServices();
		
		service.updateProfileDriver(dr);
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("Single_DataButton");
		
		dispatcher.forward(request, response);
	}

}
