<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<html lang="ko">
<head>
    <meta charset="uft-8">
    <title>Title</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
</head>
<body>
    <div class="container">
        <header><h2>메뉴 검색</h2></header>
        <section>
            <form method="post" action="/jsp/test/test07.jsp">
            <div>
                <input type="text" name="searchingMenu"><label><input type="checkbox" name="point4condition">4점 이하 제외</label><br>
                <button type="submit">검색</button>
            </div>
            </form>
        </section>
    </div>
</body>
</html>
