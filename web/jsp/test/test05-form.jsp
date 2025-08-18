<%--
  Created by IntelliJ IDEA.
  User: upright_help
  Date: 2025. 8. 14.
  Time: 오후 6:49
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>길이 변환 폼</title>
</head>
<body>
<div class="container">
    <header>
        <h2>길이변환</h2>
    </header>
    <section>
        <form method="post" action="/jsp/test/test05.jsp">
            <div>
                <div><label><input type="text" name="lengthCm">cm</label></div>
                <div>
                    <label>인치<input type="checkbox" name="unit" value="inch"></label>
                    <label>야드<input type="checkbox" name="unit" value="yard"></label>
                    <label>피트<input type="checkbox" name="unit" value="feet"></label>
                    <label>미터<input type="checkbox" name="unit" value="meter"></label>
                </div>
                <button type="submit">변환</button>
            </div>
        </form>
    </section>
</div>
</body>
</html>
