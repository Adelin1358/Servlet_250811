<%--
  Created by IntelliJ IDEA.
  User: upright_help
  Date: 2025. 8. 13.
  Time: 오후 7:39
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>BMI 수치</title>
</head>
<body>
    <div>
        <header>
            <h1>체격 조건 입력</h1>
        </header>
        <section>
            <form method="get" action="test02.jsp">
                <label><input type="text" name="height">cm</label>
                <label><input type="text" name="weight">kg</label>
                <button type="submit">계산</button>
            </form>
        </section>
    </div>
</body>
</html>
