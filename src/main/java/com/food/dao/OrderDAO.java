package com.food.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.food.model.Order;

public class OrderDAO {

	Connection con = DBConnection.getConnection();

	public int placeOrder(Order o) {

		int result = 0;

		try {

			PreparedStatement pstmt = con.prepareStatement(
				"insert into orders(food_name,quantity,total) values(?,?,?)");

			pstmt.setString(1, o.getFoodname());
			pstmt.setInt(2, o.getQuantity());
			pstmt.setDouble(3, o.getTotal());

			result = pstmt.executeUpdate();
			
		} catch (Exception e) {
			System.out.println(e);
			
			
		}
		
		

		return result;
	}
	
	
	//View Order
	public ResultSet getAllOrders() {

		ResultSet rs = null;

		try {

			PreparedStatement pstmt = con.prepareStatement(
					"select * from orders");

			rs = pstmt.executeQuery();

		} catch (Exception e) {
			System.out.println(e);
		}

		return rs;
	}
}