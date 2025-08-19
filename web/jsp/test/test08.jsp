<%--
  Created by IntelliJ IDEA.
  User: upright_help
  Date: 2025. 8. 18.
  Time: 오후 8:29
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>책 세부 정보</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
</head>
<body>
<%
   String title = request.getParameter("title");
   String author = request.getParameter("author");
   String publisher = request.getParameter("publisher");
   String image = request.getParameter("image");

   //
    int id = Integer.parseInt(request.getParameter("id"));
%>
    <div class = "container d-flex">
        <div class="cols-3">
            <img src=<%=image%>>
        </div>
        <section class="cols-3 ">
            <div><%=title%></div>
            <div><%=author%></div>
            <div><%=publisher%></div>
        </section>
    </div>
</body>
</html>
