package com.food.model;

public class Order {
	private int id;
	private String foodname;
	private int quantity;
	private double total;
	
	public Order() {

	}

	public Order(int id, String foodname, int quantity, double total) {
		super();
		this.id = id;
		this.foodname = foodname;
		this.quantity = quantity;
		this.total = total;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getFoodname() {
		return foodname;
	}

	public void setFoodname(String foodname) {
		this.foodname = foodname;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public double getTotal() {
		return total;
	}

	public void setTotal(double total) {
		this.total = total;
	}
	

}
