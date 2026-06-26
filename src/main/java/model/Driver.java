package model;

public class Driver {
	
	String fullname;
	String license;
	String dob;
	String phone;
	String email;
	String vehicle;
	String vehicleNumber;
	
	
	public Driver(String fullname, String license, String dob, String phone, String email, String vehicle,
			String vehicleNumber) {
		
		this.fullname = fullname;
		this.license = license;
		this.dob = dob;
		this.phone = phone;
		this.email = email;
		this.vehicle = vehicle;
		this.vehicleNumber = vehicleNumber;
	}
	
public Driver() {
		
		this.fullname = "";
		this.license = "";
		this.dob = "";
		this.phone = "";
		this.email = "";
		this.vehicle = "";
		this.vehicleNumber = "";
		
		
	}

public String getFullname() {
	return fullname;
}

public void setFullname(String fullname) {
	this.fullname = fullname;
}

public String getLicense() {
	return license;
}

public void setLicense(String license) {
	this.license = license;
}

public String getDob() {
	return dob;
}

public void setDob(String dob) {
	this.dob = dob;
}

public String getPhone() {
	return phone;
}

public void setPhone(String phone) {
	this.phone = phone;
}

public String getEmail() {
	return email;
}

public void setEmail(String email) {
	this.email = email;
}

public String getVehicle() {
	return vehicle;
}

public void setVehicle(String vehicle) {
	this.vehicle = vehicle;
}

public String getVehicleNumber() {
	return vehicleNumber;
}

public void setVehicleNumber(String vehicleNumber) {
	this.vehicleNumber = vehicleNumber;
}


	
	

}
