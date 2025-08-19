<%@ page import="java.util.Map" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.HashMap" %><%--
  Created by IntelliJ IDEA.
  User: upright_help
  Date: 2025. 8. 18.
  Time: 오후 8:29
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>책 목록 화면</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
</head>
<body>
<%
    List<Map<String, Object>> bookList = new ArrayList<>();
    Map<String, Object> map = new HashMap<String, Object>() {
        {
            put("id", 1000);
            put("title", "아몬드");
            put("author", "손원평");
            put("publisher", "창비");
            put("image", "https://contents.kyobobook.co.kr/sih/fit-in/458x0/pdt/9791198363503.jpg");
        }
    };
    bookList.add(map);

    map = new HashMap<String, Object>() {
        {
            put("id", 1001);
            put("title", "사피엔스");
            put("author", "유발 하라리");
            put("publisher", "김영사");
            put("image", "https://contents.kyobobook.co.kr/sih/fit-in/458x0/pdt/9788934972464.jpg");
        }
    };
    bookList.add(map);

    map = new HashMap<String, Object>() {
        {
            put("id", 1002);
            put("title", "코스모스");
            put("author", "칼 세이건");
            put("publisher", "사이언스북");
            put("image", "https://contents.kyobobook.co.kr/sih/fit-in/458x0/pdt/9788983711892.jpg");
        }
    };
    bookList.add(map);

    map = new HashMap<String, Object>() {
        {
            put("id", 1003);
            put("title", "나미야 잡화점의 기적");
            put("author", "히가시노 게이고");
            put("publisher", "현대문학");
            put("image", "https://contents.kyobobook.co.kr/sih/fit-in/458x0/pdt/4808972756194.jpg");
        }
    };
    bookList.add(map);
%>
    <div class="container text-center">
        <header><h2>책 목록</h2></header>
        <section>
            <table class="table text-center">
                <thead>
                    <tr>
                        <td>id</td>
                        <td>표지</td>
                        <td>제목</td>
                    </tr>
                </thead>
                <tbody>
                <% for(int i = 0; i<bookList.size();i++){%>
                <tr>
                    <td><%= bookList.get(i).get("id")%></td>
                    <td><img src=" <%=bookList.get(i).get("image")%> " width = "200"></td>
                    <td><label><a href="/jsp/test/test08.jsp?title=<%=bookList.get(i).get("title")%>&author=<%=bookList.get(i).get("author")%>&publisher=<%=bookList.get(i).get("publisher")%>&image=<%=bookList.get(i).get("image")%>"/><%=bookList.get(i).get("title")%></label></td>
                    <td><label><a href="/jsp/test/test08.jsp?id=<%=bookList.get(i).get("id")%>"/><%=bookList.get(i).get("title")%></label></td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </section>

    </div>
</body>
</html>
