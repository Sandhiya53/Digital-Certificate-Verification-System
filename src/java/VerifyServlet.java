import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class VerifyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // STEP 1: GET INPUT FROM FORM
        String certId = request.getParameter("certId");

        out.println("<html><body>");
        out.println("<h1>Certificate Verification Result</h1>");

        try {
            // STEP 2: DATABASE CONNECTION
            Connection con = DBConnection.getConnection();

            // STEP 3: CHECK CONNECTION
            if (con == null) {
                out.println("<h3 style='color:red;'>Database Not Connected ❌</h3>");
                return;
            }

            // STEP 4: QUERY (YOUR TABLE NAME = certificate)
            String sql = "SELECT * FROM certificate WHERE cert_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, certId);

            ResultSet rs = ps.executeQuery();

            // STEP 5: CHECK RESULT
            if (rs.next()) {

                out.println("<h2 style='color:green;'>VALID CERTIFICATE ✅</h2>");
                out.println("Certificate ID: " + rs.getString("cert_id") + "<br>");
                out.println("Name: " + rs.getString("student_name") + "<br>");
                out.println("Course: " + rs.getString("course") + "<br>");
                out.println("Status: " + rs.getString("status") + "<br>");

            } else {

                out.println("<h3 style='color:red;'>INVALID CERTIFICATE ❌</h3>");
                out.println("No record found for ID: " + certId);
            }

        } catch (Exception e) {
            out.println("<pre>");
            e.printStackTrace(out);
            out.println("</pre>");
        }

        out.println("</body></html>");
    }
}