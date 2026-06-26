package servlet;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Driver;
import services.DriverServices;


@WebServlet("/Readedriver")
public class Readedriver extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public Readedriver() {
        super();
        
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	
		DriverServices service = new DriverServices();
		
		ArrayList<Driver> driver = service.getallDrivers();
		
		request.setAttribute("driv", driver);
	
		
		RequestDispatcher dispacher = request.getRequestDispatcher("display_driver.jsp");
		dispacher.forward(request, response);
	
        
}


}

