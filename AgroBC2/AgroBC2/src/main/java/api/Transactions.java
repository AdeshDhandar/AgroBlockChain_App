package api;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
 

public class Transactions {
private String userid,transids,sellerUserid,sellerName,prodName,dt,tm,trhash,prevhash;
private int prodId,trid;
private double price;
private List<Transactions> lsttrans;
Connection con;
CallableStatement csmt;
PreparedStatement smt;
ResultSet rs;
public String getUserid() {
	return userid;
}

public void setUserid(String userid) {
	this.userid = userid;
}
public String getTransids() {
	return transids;
}
public void setTransids(String transids) {
	this.transids = transids;
}
public String getSellerUserid() {
	return sellerUserid;
}
public void setSellerUserid(String sellerUserid) {
	this.sellerUserid = sellerUserid;
}
public String getSellerName() {
	return sellerName;
}
public void setSellerName(String sellerName) {
	this.sellerName = sellerName;
}
public String getProdName() {
	return prodName;
}
public void setProdName(String prodName) {
	this.prodName = prodName;
}
public String getDt() {
	return dt;
}
public void setDt(String dt) {
	this.dt = dt;
}
public String getTm() {
	return tm;
}
public void setTm(String tm) {
	this.tm = tm;
}
public String getTrhash() {
	return trhash;
}
public void setTrhash(String trhash) {
	this.trhash = trhash;
}
public String getPrevhash() {
	return prevhash;
}
public void setPrevhash(String prevhash) {
	this.prevhash = prevhash;
}
public int getProdId() {
	return prodId;
}
public void setProdId(int prodId) {
	this.prodId = prodId;
}
public int getTrid() {
	return trid;
}
public void setTrid(int trid) {
	this.trid = trid;
}
public double getPrice() {
	return price;
}
public void setPrice(double price) {
	this.price = price;
}
public List<Transactions> getLsttrans() {
	return lsttrans;
}
public void setLsttrans(List<Transactions> lsttrans) {
	this.lsttrans = lsttrans;
}
public String InsertTrans()
{
	String output="0";
    try
    {
    	Date d=new Date();
    	String dt=d.getDate()+"/"+(d.getMonth()+1)+"/"+(d.getYear()+1900);
    	String tm=d.getHours()+":"+d.getMinutes();
         DBConnector obj=new  DBConnector();
        con=obj.connect();
        System.out.println("data="+userid+" "+prodId+" "+prodName+" "+price+" "+sellerUserid+" "+sellerName);
        csmt=con.prepareCall("{call insertTrans(?,?,?,?,?,?,?,?)}");
         
        csmt.setString(1, userid);
        csmt.setInt(2, prodId);
        csmt.setString(3, prodName);
        csmt.setDouble(4, price);
        csmt.setString(5, sellerUserid);
        csmt.setString(6, sellerName);
        csmt.setString(7, dt);
        csmt.setString(8, tm); 
        ResultSet rs= csmt.executeQuery();
         
           System.out.println("false");
        while(rs.next())
        {   System.out.println("true");
        	transids=rs.getString("transid").trim();
        }
    }
       
     
    catch(Exception ex)
    {
        System.out.println("err in api="+ex.getMessage());
         
    }
    return output;
}
public void getTransactions(String ids)
{
	boolean flag=false;
	lsttrans=new ArrayList<Transactions>();
    try
    { 
         DBConnector obj=new  DBConnector();
        con=obj.connect();
        System.out.println("data="+ids);
        smt=con.prepareStatement("select * from getTrasactions where transid in ("+ids+")");
         
        smt.execute();
       ResultSet rs=smt.getResultSet();  
            
           
        while(rs.next())
        {    
        	Transactions msg1=new Transactions();
        	msg1.setTrid(rs.getInt("transid"));
        	msg1.setTrhash(rs.getString("thash").toString().trim());
        	msg1.setPrevhash(rs.getString("prevHash").toString().trim());
        	msg1.setUserid(rs.getString("userid").toString().trim());
        	msg1.setDt(rs.getString("dt").toString().trim());
        	msg1.setTm(rs.getString("tm").toString().trim());
        	msg1.setProdId(rs.getInt("prodId"));
        	msg1.setProdName(rs.getString("prodName").toString().trim());
        	msg1.setPrice(rs.getDouble("price"));
        	msg1.setSellerUserid(rs.getString("sellerUserid").trim());
        	msg1.setSellerName(rs.getString("sellerName").trim());
        	lsttrans.add(msg1);
        	 
        }
    }
       
     
    catch(Exception ex)
    {
        System.out.println("err in api="+ex.getMessage());
         
    }
    
}
}
