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

@WebServlet("/updateuser")
public class updateuser extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
    public updateuser() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		User user1= new User();
		user1.setFname(request.getParameter("name"));
		
		 user1.setId(Integer.parseInt(request.getParameter("id")));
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
		    
		    
		    userservice service = new userservice();
	        service.updateuserdetail(user1);
	        
	        RequestDispatcher dispatcher =request.getRequestDispatcher("displayuserafterupdate");
			
		    
		dispatcher.forward(request, response);
	}

}
