package pms;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/finduser")
public class FindUser extends HttpServlet {

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet res = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pms", "root", "root");

            try {
                ps = con.prepareStatement("select username from users where phone=? or email=?");
                ps.setLong(1, Long.parseLong(req.getParameter("find")));
                ps.setString(2, req.getParameter("find"));
                res = ps.executeQuery();
            } catch (NumberFormatException e) {
                
            }

            if (res != null && res.next()) {
                req.setAttribute("res", res);
                req.getRequestDispatcher("username.jsp").forward(req, resp);
            } else {
                req.getRequestDispatcher("invalidPhone.jsp").forward(req, resp);
            }

            res.close();
            ps.close();
            con.close();

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }
}
