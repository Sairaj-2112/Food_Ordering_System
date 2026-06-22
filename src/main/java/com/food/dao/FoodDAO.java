package com.food.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.food.model.Food;


//add food
public class FoodDAO {
	Connection con=DBConnection.getConnection();
	public int addFood(Food f) {
		int result=0;
		try {
			PreparedStatement pstmt = con.prepareStatement("insert into food(name,price) values(?,?)");
			
			pstmt.setString(1, f.getName());
			pstmt.setDouble(2, f.getPrice());

			result = pstmt.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}
		return result;
	}
	
	//to view food
	public ResultSet getAllFood()
	{
		ResultSet rs = null;

		try {

			PreparedStatement pstmt = con.prepareStatement("select * from food");

			rs = pstmt.executeQuery();

		} catch (Exception e) {
			System.out.println(e);
		}

		return rs;
	}

}
