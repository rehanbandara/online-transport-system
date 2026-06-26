package servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.User;
import services.userservice;

/**
 * Servlet implementation class adduser
 */
@WebServlet("/adduser")
public class adduser extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
    public adduser() {
        super();
        
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	/*protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		User user1=new User();
		user1.setName(request.getParameter("name"));
		user1.setEmail(request.getParameter("email"));
		user1.setPassword(request.getParameter("password"));
	userservice service =new userservice();
		service.reguser(user1);
		
		RequestDispatcher dispatcher =request.getRequestDispatcher("home.jsp");
		dispatcher.forward(request, response);
	}*/
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    // Set encoding to handle UTF-8 characters
	    request.setCharacterEncoding("UTF-8");

	    User user1 = new User();
	    user1.setFname(request.getParameter("name"));
	    user1.setEmail(request.getParameter("Email")); // case-sensitive
	    user1.setPassword(request.getParameter("Password"));
	    user1.setNic(request.getParameter("nic"));
	    user1.setDate_of_birth(request.getParameter("dob"));
	    user1.setCountry(request.getParameter("country"));
	    user1.setProvince(request.getParameter("province"));
	    user1.setDistrict(request.getParameter("district"));
	    user1.setHousenumber(request.getParameter("house"));
	    user1.setStreet(request.getParameter("street"));
	    user1.setHometown(request.getParameter("Hometown"));
	    user1.setPhonenumber(request.getParameter("phone"));
	    user1.setGender(request.getParameter("gender"));

	   System.out.println(user1.getEmail());
	        userservice service = new userservice();
	        service.reguser(user1);
	        RequestDispatcher dispatcher =request.getRequestDispatcher("Login.jsp");
			dispatcher.forward(request, response);
	       // response.sendRedirect("success.jsp"); // Or show a success message
	    
	}


}
