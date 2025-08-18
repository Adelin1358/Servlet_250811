<%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %><%--
  Created by IntelliJ IDEA.
  User: upright_help
  Date: 2025. 8. 13.
  Time: 오후 8:29
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<%
    Date now = new Date();
    // what - date, time
    String what = request.getParameter("what");

    //날짤르 보여줄 지, 시간을 보여줄지 구분하는 값
    String result = null;
    if(what.equals("date")){
        SimpleDateFormat fomatter = new SimpleDateFormat("오늘 날짜 yyyy년 M월 d일");
        result = fomatter.format(now);
    }else{
        SimpleDateFormat fomatter = new SimpleDateFormat("현재 시간 HH시 mm분 ss초");
        result = fomatter.format(now);

    }
%>

    <div class="container">

    </div>
</body>
</html>
