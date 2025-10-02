<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Quest — Step 2</title>
    <style>
        :root{
            --bg1:#0b1026; --bg2:#141a3a;
            --accent:#7df9ff; --accent-2:#ff6ad5;
        }
        *{box-sizing:border-box}
        html,body{height:100%}
        body{
            margin:0; font-family:system-ui,-apple-system,Segoe UI,Roboto,Ubuntu,Cantarell,Noto Sans,Arial;
            background:linear-gradient(160deg,var(--bg1),var(--bg2)); color:#e9f6ff;
            display:grid; place-items:center; padding:2rem;
        }
        .card{
            width:min(860px,92vw); background:#141a3ad9; border:1px solid #7df9ff40;
            border-radius:20px; padding:28px 28px 16px; box-shadow:0 20px 50px #0008;
        }
        h1{margin:0 0 16px; font-weight:800; line-height:1.15; font-size:clamp(1.6rem,2.8vw+1rem,3rem)}
        .form{display:flex; gap:12px; flex-wrap:wrap}
        .btn{
            padding:.85rem 1.4rem; border-radius:12px; border:1px solid transparent;
            font-weight:700; cursor:pointer; transition:.25s;
        }
        .btn--primary{background:linear-gradient(180deg,#162a4f,#0f1d3b); border-color:#7df9ff99; color:#e9f6ff}
        .btn--primary:hover{border-color:#7df9ffaa; box-shadow:0 0 15px #7df9ff55}
        .btn--danger{background:linear-gradient(180deg,#3b0f28,#210a18); border-color:#ff6ad599; color:#ffe9f9}
        .btn--danger:hover{border-color:#ff6ad5cc; box-shadow:0 0 15px #ff6ad555}
        .hint{margin:.9rem 0 1.2rem; color:#b7c7e6; opacity:.85; font-size:.92rem}

        /* Progress bar like on the screenshot */
        .progress{
            margin-top:10px; padding:12px 16px; border:1px solid #7df9ff1f; border-radius:14px;
            background:#0f1530cc; display:flex; align-items:center; gap:16px;
        }
        .meter{ --p:66; position:relative; height:12px; flex:1; border-radius:12px;
            background:#ffffff14; overflow:hidden }
        .meter::before{ /* fill */
            content:""; position:absolute; inset:0; transform-origin:left;
            transform:scaleX(calc(var(--p)/100));
            background:linear-gradient(90deg,var(--accent),var(--accent-2));
            filter:drop-shadow(0 0 6px rgba(125,249,255,.5));
        }
        .stage{white-space:nowrap; color:#9fb0d8; font-size:.9rem}
    </style>
</head>
<body>
<section class="card" role="region" aria-labelledby="title">
    <h1 id="title">You have accepted the challenge.<br>Will you go up to the captain’s bridge?</h1>

    <form class="form" action="${pageContext.request.contextPath}/game" method="post">
        <input type="hidden" name="action" value="answer" />
        <input type="hidden" name="node" value="bridge" />
        <button class="btn btn--primary" type="submit" name="choice" value="bridge-up">🚀 Go up to the bridge</button>
        <button class="btn btn--danger" type="submit" name="choice" value="bridge-decline">✖ Refuse to go up</button>
    </form>

    <p class="hint">Your decision determines whether you face the unknown or stay behind in safety.</p>

    <!-- Progress -->
    <div class="progress" aria-label="Progress">
        <div class="meter" style="--p:66"></div>
        <div class="stage">Stage 2 of 3</div>
    </div>
</section>
</body>
</html>