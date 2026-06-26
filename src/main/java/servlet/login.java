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
 * Servlet implementation class login
 */
@WebServlet("/login")
public class login extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
    public login() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		User user1=new User();
		//user1.setName(request.getParameter("name"));
		user1.setEmail(request.getParameter("email"));
		user1.setPassword(request.getParameter("password"));
	userservice service =new userservice();
		boolean status =service.validate(user1);
		if(status) {
			User loginuser1 =service.getoneuser(user1);
			RequestDispatcher dispatcher =request.getRequestDispatcher("userdetails.jsp");	
			request.setAttribute("Userlg", loginuser1);
			dispatcher.forward(request, response);
		}
		else {
		
		RequestDispatcher dispatcher =request.getRequestDispatcher("Login.jsp");
		dispatcher.forward(request, response);
		}
		//dispatcher.forward(request, response);
		//doGet(request, response);
	}

}
