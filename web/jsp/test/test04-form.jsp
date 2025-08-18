<%--
  Created by IntelliJ IDEA.
  User: upright_help
  Date: 2025. 8. 14.
  Time: 오후 6:47
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>사칙연산 폼</title>
</head>
<body>
<div class="container">
    <header>
        <h2>사칙연산</h2>
    </header>
    <section>
        <form method="post" action="/jsp/test/test04.jsp">
            <div>
                <input type="text" name="number1">
                <select name="operator">
                    <option value="+">+</option>
                    <option value="-">-</option>
                    <option value="X">X</option>
                    <option value="÷">÷</option>
                </select>
                <input type="text" name="number2">
                <button type="submit">계산</button>
            </div>
        </form>
    </section>
</div>
</body>
</html>
