package com.company.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.company.util.DBUtill;

public class UserDaoImp implements UserDao {

    @Override
    public boolean isValidUser(String username, String password) {

        String query = "SELECT * FROM employee WHERE username = ? AND password = ?";

        try (Connection connection = DBUtill .getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            preparedStatement.setString(1, username);
            preparedStatement.setString(2, password);

            ResultSet resultset= preparedStatement.executeQuery();
            
            return resultset.next();

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }

    }

	@Override
	public boolean addUser(User user) {
		String query="INSERT INTO employee (username, email, password) VALUES (?,?,?)";

        try (Connection connection = DBUtill.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {
        	preparedStatement.setString(1, user.getUsername());
            preparedStatement.setString(2, user.getEmail());
            preparedStatement.setString(3, user.getPassword());
            
           int rows = preparedStatement.executeUpdate();
           System.out.print("user add ho gya");
           return rows>0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
		// TODO Auto-generated method stub
		
	}
}
