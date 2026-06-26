package servlet;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.packageDelivery;
import services.packageService;

@WebServlet("/addPackage")
public class addPackage extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    public addPackage() {
        super();
    }
  
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        packageDelivery pack = new packageDelivery();
        
        pack.setType(request.getParameter("type"));
        pack.setDescription(request.getParameter("description"));
        pack.setReceiverName(request.getParameter("receiverName"));
        pack.setReceiverAddress(request.getParameter("receiverAddress"));
        pack.setReceiverPhone(request.getParameter("receiverPhone"));
        pack.setNic(request.getParameter("nic"));
        pack.setSenderName(request.getParameter("senderName"));
        pack.setSenderAddress(request.getParameter("senderAddress"));
        pack.setSenderPhone(request.getParameter("senderPhone"));
        
        packageService service = new packageService();
        int newId = service.regPackage(pack); // Modified to return the new ID
        
        // Redirect to view the newly created package
        response.sendRedirect("customerPackage?id=" + newId);
    }
}
