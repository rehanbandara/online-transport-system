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


@WebServlet("/Single_DataButton")
public class Single_DataButton extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public Single_DataButton() {
        super();
        
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		Driver dr = new Driver();
		
		dr.setFullname(request.getParameter("fullname"));
		
		DriverServices service = new DriverServices();
		
		Driver driver = service.Single_DataButton(dr);
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("driver_login.jsp");
		
		request.setAttribute("driv", driver);
		
		dispatcher.forward(request, response);
	}

}
