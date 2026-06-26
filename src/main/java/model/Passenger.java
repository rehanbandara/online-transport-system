package model;

public class Passenger {
	private int rideid;
	private String startdestination;
    private String enddestination;
    private String ride_date;
    private String ride_time;
    private String phonenumber;
    
	public int getRideid() {
		return rideid;
	}
	public void setRideid(int rideid) {
		this.rideid = rideid;
	}
	public String getStartdestination() {
		return startdestination;
	}
	public void setStartdestination(String startdestination) {
		this.startdestination = startdestination;
	}
	public String getEnddestination() {
		return enddestination;
	}
	public void setEnddestination(String enddestination) {
		this.enddestination = enddestination;
	}
	public String getRide_date() {
		return ride_date;
	}
	public void setRide_date(String ride_date) {
		this.ride_date = ride_date;
	}
	public String getRide_time() {
		return ride_time;
	}
	public void setRide_time(String ride_time) {
		this.ride_time = ride_time;
	}
	public String getPhonenumber() {
		return phonenumber;
	}
	public void setPhonenumber(String phonenumber) {
		this.phonenumber = phonenumber;
	}
    
	
}
