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

@WebServlet("/login_driver")
public class login_driver extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
    public login_driver() {
        super();
        
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		Driver dr = new Driver();
		
		dr.setEmail(request.getParameter("email"));
		dr.setLicense(request.getParameter("license"));
		
		DriverServices service = new DriverServices();
		
		boolean status = service.validate(dr);
		
		if(status) {
			
			Driver logindr = service.getone(dr);
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("driver_profile.jsp");
			
			request.setAttribute("driver", logindr);
			dispatcher.forward(request,response);
		}
		else {
			RequestDispatcher dispatcher = request.getRequestDispatcher("driver_login.jsp");
			
			dispatcher.forward(request,response);


		}
		
		
	}

}
