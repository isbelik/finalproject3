<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Quest — Result</title>
    <style>
        :root{
            --bg1:#0b1026; --bg2:#141a3a;
            --accent:#7df9ff; --accent-2:#ff6ad5;
            --success:#4ade80; --fail:#f87171;
        }
        *{box-sizing:border-box}
        html,body{height:100%}
        body{
            margin:0; font-family:system-ui,-apple-system,Segoe UI,Roboto,Ubuntu,Cantarell,Noto Sans,Arial;
            background:linear-gradient(160deg,var(--bg1),var(--bg2)); color:#e9f6ff;
            display:grid; place-items:center; padding:2rem;
        }
        .card{
            width:min(720px,92vw); background:#141a3ad9;
            border:1px solid #7df9ff40; border-radius:20px;
            padding:40px; text-align:center;
            box-shadow:0 20px 50px #0008;
        }
        h1{
            font-size:2.4rem; font-weight:800;
            margin:0 0 1rem;
            text-shadow:0 0 20px #7df9ff80;
        }
        p{
            font-size:1.1rem; line-height:1.6;
            margin:0 auto 1.8rem; max-width:50ch;
            color:#c8daf5; opacity:.95;
        }
        .btn{
            display:inline-block; padding:.9rem 1.8rem;
            font-size:1.1rem; font-weight:700;
            color:#e9f6ff; background:linear-gradient(180deg,#162a4f,#0f1d3b);
            border:1px solid #7df9ff99; border-radius:14px;
            text-decoration:none; transition:.25s;
        }
        .btn:hover{
            border-color:#7df9ffaa;
            box-shadow:0 0 20px #7df9ff55;
            transform:translateY(-2px);
        }

        /* динамический стиль для успеха/поражения */
        .result-success h1{ color:var(--success); text-shadow:0 0 20px #4ade8080 }
        .result-fail h1{ color:var(--fail); text-shadow:0 0 20px #f8717180 }
    </style>
</head>
<body>
<!-- динамически можно добавить класс result-success или result-fail в зависимости от исхода -->
<section class="card ${resultTitle eq 'Victory' ? 'result-success' : 'result-fail'}">
    <h1>${resultTitle}</h1>
    <p>${resultText}</p>
    <a href="${pageContext.request.contextPath}/game?node=start" class="btn">🔄 Try Again</a>
</section>
</body>
</html>