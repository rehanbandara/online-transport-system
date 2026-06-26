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


@WebServlet("/Deletedriver")
public class Deletedriver extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public Deletedriver() {
        super();
        
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		Driver dr = new Driver();
		
		dr.setFullname(request.getParameter("fullname"));
		
		
		
		DriverServices servise = new DriverServices();
		
		
		servise.deleteDriver(dr);
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("Readedriver");
		dispatcher.forward(request, response);
	}

}
