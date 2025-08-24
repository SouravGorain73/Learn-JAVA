package master.dao;

import java.sql.*;

import master.dto.OrderDto;
import master.utilities.ConnectionFactory;

public class OrderDao {
	
	private Connection cn  = null;
	private Statement st = null;
	private PreparedStatement ps = null;
	private ResultSet rs = null;
	private String select_sql = "select * from orderdtls";
	private String insert_sql = "insert into orderdtls(fid, qty, uname) values(?, ?, ?)";
	private String billing_sql = "select * from billing where uname=?";
	
	public void insertData(OrderDto odto) {
		try {
//			Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//			cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
//			ConnectionFactory con = new ConnectionFactory();
//			cn = con.getConn();
			master.utilities.ConnectionFactory con = new ConnectionFactory();
			cn = con.getConn();
			ps=cn.prepareStatement(insert_sql);
			ps.setString(1, odto.getFid());
			ps.setInt(2, odto.getQty());
			ps.setString(3, odto.getUname());
			ps.executeUpdate();
			}
//			catch(ClassNotFoundException ce) {
//				ce.printStackTrace();
//			}
			catch(SQLException se) {
				se.printStackTrace();
			}
	}
	
	public ResultSet getData() {
		try {
//			Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//			cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
//			ConnectionFactory con = new ConnectionFactory();
//			cn = con.getConn();
			master.utilities.ConnectionFactory con = new ConnectionFactory();
			cn = con.getConn();
			st=cn.createStatement();
			rs=st.executeQuery(select_sql);
			}
//			catch(ClassNotFoundException ce) {
//				ce.printStackTrace();
//			}
			catch(SQLException se) {
				se.printStackTrace();
			}
		return rs;
	}
	
	public ResultSet billing(String uname) {
		try {
//			Class.forName("com.mysql.cj.jdbc.Driver");	//Register and Load JDBC Driver
//			cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/JEEDBS","root","sourav");	//(MACHINE_NAME PORT_NUMBER DATABASE_NAME, USERNAME, PASSWORD)
//			ConnectionFactory con = new ConnectionFactory();
//			cn = con.getConn();
			master.utilities.ConnectionFactory con = new ConnectionFactory();
			cn = con.getConn();
			ps=cn.prepareStatement(billing_sql);
			ps.setString(1, uname);
			rs=ps.executeQuery();
			}
//			catch(ClassNotFoundException ce) {
//				ce.printStackTrace();
//			}
			catch(SQLException se) {
				se.printStackTrace();
			}
		return rs;
	}
}
