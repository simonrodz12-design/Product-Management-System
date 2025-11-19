package pms;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/deleteproduct")
public class DeleteServletApi extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pms","root","root");
			
			PreparedStatement ps = con.prepareStatement("delete from product where id=?");
			ps.setInt(1, Integer.parseInt(req.getParameter("id")));
			if(ps.executeUpdate()>=1)
				req.getRequestDispatcher("viewall").forward(req, resp);
			else
				System.out.println("Error");
			
			con.close();
			
			ps.close();
			
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
