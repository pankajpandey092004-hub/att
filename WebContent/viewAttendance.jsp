<%@ page import="java.sal.com.portal.dao.DBConnection"%>

<%
 Integer sid (Integer) session.getAttribute("studentId");
if (sid null) {
out.println("<h3>Session expired. Please login again.</h3>");
 return;
}
%>

 <h2>Attendance Report</h2>
<table border="1" cellpadding="8" cellspacing="6">
<tr style="background-color:#f2f2f2;">
 <th>Student ID</th>
<th>Date</th> 
<th>Status</th> 
</tr>

-%
 Connection con DBConnection.getConnection();
 PreparedStatement ps=
 con.prepareStatement("SELECT FROM attendancemst WHERE student_id=?");
ps.setInt(1, sid);

 ResultSet rs ps.executeQuery();
 
  boolean found false;