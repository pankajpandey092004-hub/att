<%
 Integer studentId = (Integer) session.getAttribute("studentId");
 if (studentId == null) {
     response.sendRedirect("index.jsp");
}
%>
 
 <h2>Welcome Student</h2>
 
 <ul>
<li><a href="viewAttendanceStudent.jsp">View Attendance</a></li>
<li><a "downloadReport.jsp">Download Report</a></li>
</ul>

 <a href="Logout.jsp">Logout</a>