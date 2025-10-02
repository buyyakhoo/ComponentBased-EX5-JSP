<%-- 
    Document   : result
    Created on : Oct 10, 2015, 10:13:17 PM
    Author     : sarun
--%>
<%@page import="java.util.List"%>
<%@page import="Ex5_2.StudentTable"%>

<%@page import="model.Student"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
            
            StudentTable studentTable = StudentTable.getInstance();
            
            Student student = new Student();
            
            Integer studentID = Integer.parseInt(request.getParameter("id"));
            String studentName = request.getParameter("name");
            Double gpa = Double.parseDouble(request.getParameter("gpa"));

            Student found = studentTable.checkExistStudent(Student.class, studentID);
            if (found != null) {
                out.println("<h2>There is an existing student with this ID</h2>");
            } else {                          
                student.setStudentid(studentID);
                student.setStudentname(studentName);
                student.setGpa(gpa);
                studentTable.insertStudent(student);

                out.print("ID: " + student.getStudentid() + "<br/>");
                out.print("Name: " + student.getStudentname()+ "<br/>");
                out.print("GPA: " + student.getGpa()+ "<br/>");
                out.print("is added");
            }
            
            List<Student> students = studentTable.queryAllStudents();
        %>

        <h3>Student List</h3>
        <table border="1">
            <tr>
                <th> ID </th>
                <th> Name </th>
                <th> GPA </th>
            </tr>
            <% for(Student st : students){ %>
            <tr>
                <td>
                    <%=st.getStudentid()%></td><td><%=st.getStudentname()%></td><td><%=st.getGpa()%>
                </td>
            </tr>
            <% } %>
        </table>

        <a href="index.html">Back to Add Student</a>
    </body>
</html>
