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
 * Servlet implementation class displayuserafterupdate
 */
@WebServlet("/displayuserafterupdate")
public class displayuserafterupdate extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public displayuserafterupdate() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		User user1=new User();
		//user1.setId(request.getParameter("id"));
		user1.setId(Integer.parseInt(request.getParameter("id")));
		userservice service=new userservice();
		User user2=service.singledatabuttonuser(user1);
		RequestDispatcher dispatcher=request.getRequestDispatcher("userdetails.jsp");
		
		request.setAttribute("Userlg", user2);
		dispatcher.forward(request, response);
	}

}
