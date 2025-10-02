<%-- 
    Document   : display_all_data
    Created on : Oct 2, 2025, 9:24:10 PM
    Author     : User
--%>

<%@page import="model.Student"%>
<%@page import="java.util.List"%>
<%@page import="Ex5_2.StudentTable"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>All Data</title>
    </head>
    <body>
        <h1>Display All Data</h1>
        <%
            StudentTable studentTable = StudentTable.getInstance();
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
