package master.dto;

import java.util.Date;

public class OrderDto {
	private String fid;
	private String oid;
	private String uname;
	private int qty;
	private Date odt;
	
	
	public String getFid() {
		return fid;
	}
	public void setFid(String fid) {
		this.fid = fid;
	}
	public String getOid() {
		return oid;
	}
	public void setOid(String oid) {
		this.oid = oid;
	}
	public String getUname() {
		return uname;
	}
	public void setUname(String uname) {
		this.uname = uname;
	}
	public int getQty() {
		return qty;
	}
	public void setQty(int qty) {
		this.qty = qty;
	}
	public Date getOdt() {
		return odt;
	}
	public void setOdt(Date odt) {
		this.odt = odt;
	}
	
}
