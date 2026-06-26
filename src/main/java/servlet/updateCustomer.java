package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.packageDelivery;
import services.packageService;

@WebServlet("/updateCustomer")
public class updateCustomer extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public updateCustomer() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        packageDelivery pack = new packageDelivery();

        
           try{pack.setId(Integer.parseInt(request.getParameter("id")));
            pack.setType(request.getParameter("type"));
            pack.setDescription(request.getParameter("description"));
            pack.setReceiverName(request.getParameter("receiverName"));
            pack.setReceiverAddress(request.getParameter("receiverAddress"));
            pack.setReceiverPhone(request.getParameter("receiverPhone"));
            pack.setNic(request.getParameter("nic"));
            pack.setSenderName(request.getParameter("senderName"));
            pack.setSenderAddress(request.getParameter("senderAddress"));
            pack.setSenderPhone(request.getParameter("senderPhone"));

            // Debugging: print the updated ID  
            System.out.println("Updating package with ID: " + pack.getId());

            // Call the service to update the package
            packageService service = new packageService();
            service.updateCustomer(pack);

            // Redirect 
            response.sendRedirect("customerPackage"); 
            //RequestDispatcher dispatcher =request.getRequestDispatcher("customerPackage");
           // dispatcher.forward(request, response);

           }catch(NumberFormatException e) {
               e.printStackTrace();
               
           }
       }
            
        
    }

