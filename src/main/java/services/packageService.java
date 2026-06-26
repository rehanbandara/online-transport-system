package services;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import controller.DBConnect;
import model.packageDelivery;
public class packageService {

	public int regPackage(packageDelivery pack) {
	    int newId = 0;
	    try {
	        Connection conn = DBConnect.getConnection();
	        String query = "INSERT INTO packagedelinfo(type, description, receiverName, receiverAddress, receiverPhone, nic, senderName, senderAddress, senderPhone) " 
	            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
	        
	        PreparedStatement stmt = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);
	        stmt.setString(1, pack.getType());
	        stmt.setString(2, pack.getDescription());
	        stmt.setString(3, pack.getReceiverName());
	        stmt.setString(4, pack.getReceiverAddress());
	        stmt.setString(5, pack.getReceiverPhone());
	        stmt.setString(6, pack.getNic());
	        stmt.setString(7, pack.getSenderName());
	        stmt.setString(8, pack.getSenderAddress());
	        stmt.setString(9, pack.getSenderPhone());
	        
	        stmt.executeUpdate();
	        
	        // Get the generated ID
	        ResultSet rs = stmt.getGeneratedKeys();
	        if (rs.next()) {
	            newId = rs.getInt(1);
	        }
	        
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return newId;
	}

	

	
	//read
	
	public packageDelivery getOne(packageDelivery pack)
	{
		try {
			
			String query = "SELECT * FROM packagedelinfo WHERE id=" + pack.getId();

			
			Statement statement=DBConnect.getConnection().createStatement();
			
			ResultSet rs=statement.executeQuery(query);
			if(rs.next())
			{
				pack.setId(rs.getInt("id"));
				pack.setType(rs.getString("type"));
				pack.setDescription(rs.getString("description"));
				pack.setReceiverName(rs.getString("receiverName"));
				pack.setReceiverAddress(rs.getString("receiverAddress"));
				pack.setReceiverPhone(rs.getString("receiverPhone"));
				pack.setNic(rs.getString("nic"));
				pack.setSenderName(rs.getString("senderName"));
				pack.setSenderAddress(rs.getString("senderAddress"));
				pack.setSenderPhone(rs.getString("senderPhone"));
				return pack;
			}
			
		} catch (Exception e) 
		{
			
			e.printStackTrace();
		}
		
		return null;
	}
	
	//read
	
	public ArrayList<packageDelivery> getAllPackages(){
		try {
			ArrayList<packageDelivery> listpack=new ArrayList<packageDelivery>();
			
			String query="select*from packagedelinfo";
			
			Statement statement=DBConnect.getConnection().createStatement();
			ResultSet rs=statement.executeQuery(query);
			while(rs.next()) {
				packageDelivery pack=new packageDelivery();
				pack.setId(rs.getInt("id"));
				pack.setType(rs.getString("type"));
				pack.setDescription(rs.getString("description"));
				pack.setReceiverName(rs.getString("receiverName"));
				pack.setReceiverAddress(rs.getString("receiverAddress"));
				pack.setReceiverPhone(rs.getString("receiverPhone"));
				pack.setNic(rs.getString("nic"));
				pack.setSenderName(rs.getString("senderName"));
				pack.setSenderAddress(rs.getString("senderAddress"));
				pack.setSenderPhone(rs.getString("senderPhone"));
				
				listpack.add(pack);
				
			}
			return listpack;
			
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
		
	}
	
	public packageDelivery singleDataBtn(packageDelivery pack)
	{
		try {
			String query="select*from packagedelinfo where id='" +pack.getId()+"'";
			
			Statement statement=DBConnect.getConnection().createStatement();
			
			ResultSet rs=statement.executeQuery(query);
			if(rs.next())
			{
				pack.setId(rs.getInt("id"));
				pack.setType(rs.getString("type"));
				pack.setDescription(rs.getString("description"));
				pack.setReceiverName(rs.getString("receiverName"));
				pack.setReceiverAddress(rs.getString("receiverAddress"));
				pack.setReceiverPhone(rs.getString("receiverPhone"));
				pack.setNic(rs.getString("nic"));
				pack.setSenderName(rs.getString("senderName"));
				pack.setSenderAddress(rs.getString("senderAddress"));
				pack.setSenderPhone(rs.getString("senderPhone"));
				return pack;
			}
			
		} catch (Exception e) 
		{
			
			e.printStackTrace();
		}
		
		return null;
	}
	
	
	
	//update
	
	public void updatePackage(packageDelivery packageDelivery) {
	    try {
	        String query = "UPDATE packagedelinfo SET "
	                + "type = '" + packageDelivery.getType() + "', "
	                + "description = '" + packageDelivery.getDescription() + "', "
	                + "receiverName = '" + packageDelivery.getReceiverName() + "', "
	                + "receiverAddress = '" + packageDelivery.getReceiverAddress() + "', "
	                + "receiverPhone = '" + packageDelivery.getReceiverPhone() + "', "
	                + "nic = '" + packageDelivery.getNic() + "', "
	                + "senderName = '" + packageDelivery.getSenderName() + "', "
	                + "senderAddress = '" + packageDelivery.getSenderAddress() + "', "
	                + "senderPhone = '" + packageDelivery.getSenderPhone() + "' "
	                + "WHERE id = " + packageDelivery.getId(); // No quotes for int

	        System.out.println("Executing SQL: " + query); // For debugging

	        Statement statement = DBConnect.getConnection().createStatement();
	        int rowsUpdated = statement.executeUpdate(query);

	        System.out.println("Rows updated: " + rowsUpdated);

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}
	
	public void updateCustomer(packageDelivery packageDelivery) {
	    try {
	        String query = "UPDATE packagedelinfo SET "
	                + "type = '" + packageDelivery.getType() + "', "
	                + "description = '" + packageDelivery.getDescription() + "', "
	                + "receiverName = '" + packageDelivery.getReceiverName() + "', "
	                + "receiverAddress = '" + packageDelivery.getReceiverAddress() + "', "
	                + "receiverPhone = '" + packageDelivery.getReceiverPhone() + "', "
	                + "nic = '" + packageDelivery.getNic() + "', "
	                + "senderName = '" + packageDelivery.getSenderName() + "', "
	                + "senderAddress = '" + packageDelivery.getSenderAddress() + "', "
	                + "senderPhone = '" + packageDelivery.getSenderPhone() + "' "
	                + "WHERE id = " + packageDelivery.getId();

	        //System.out.println("Executing SQL: " + query); // For debugging

	        Statement statement = DBConnect.getConnection().createStatement();
	         statement.executeUpdate(query);

	        

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}

	//delete admin
	
	public void deletePackage(packageDelivery pack)
	{
		try {
			
			String query="delete from packagedelinfo where id='"+pack.getId()+"'";
			Statement statement=DBConnect.getConnection().createStatement();
			statement.executeUpdate(query);
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}




// Delete customer
	public void CusDelete(int id) {
	    String query = "DELETE FROM packagedelinfo WHERE id = ?";
	    try (Connection conn = DBConnect.getConnection();
	         PreparedStatement stmt = conn.prepareStatement(query)) {

	        stmt.setInt(1, id);
	        int rowsDeleted = stmt.executeUpdate();

	        if (rowsDeleted > 0) {
	            System.out.println("Successfully deleted package with ID: " + id);
	        } else {
	            System.out.println("No package found with ID: " + id);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}
	
}



