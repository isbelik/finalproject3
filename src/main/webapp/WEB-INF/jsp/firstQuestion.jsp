<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>Крок 1</title></head>
<body>
<h1>Ви втрачаєте пам'ять. <br>Прийняти виклик НЛО?</h1>
<form action="${pageContext.request.contextPath}/game" method="post">
    <input type="hidden" name="action" value="answer">
    <input type="hidden" name="node" value="start">
    <button type="submit" name="choice" value="accept">Прийняти</button>
    <button type="submit" name="choice" value="decline">Відхилити</button>
</form>
</body>
</html>