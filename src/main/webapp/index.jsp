<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Quest — Welcome</title>
    <style>
        :root{
            --bg1:#0b1026; --bg2:#141a3a;
            --accent:#7df9ff; --accent-2:#ff6ad5;
        }
        *{box-sizing:border-box}
        html,body{height:100%}
        body{
            margin:0; font-family:system-ui,-apple-system,Segoe UI,Roboto,Ubuntu,Cantarell,Noto Sans,Arial;
            background:linear-gradient(160deg,var(--bg1),var(--bg2));
            color:#e9f6ff; display:grid; place-items:center; padding:2rem;
        }
        .card{
            width:min(860px,92vw); background:#141a3ad9; border:1px solid #7df9ff40;
            border-radius:20px; padding:40px; text-align:center;
            box-shadow:0 20px 50px #0008;
        }
        h1{
            font-size:clamp(2rem,2.8vw+1rem,3.5rem);
            margin:0 0 1rem; font-weight:800;
            color:var(--accent);
            text-shadow:0 0 20px #7df9ff80, 0 0 40px #ff6ad544;
        }
        p{
            font-size:1.1rem; line-height:1.5; max-width:50ch;
            margin:0 auto 2rem; color:#c8daf5; opacity:.9;
        }
        .btn{
            display:inline-block; padding:1rem 2rem;
            font-size:1.2rem; font-weight:700;
            color:#e9f6ff; background:linear-gradient(180deg,#162a4f,#0f1d3b);
            border:1px solid #7df9ff99; border-radius:14px;
            text-decoration:none; transition:.25s;
        }
        .btn:hover{
            border-color:#7df9ffaa;
            box-shadow:0 0 20px #7df9ff55;
            transform:translateY(-2px);
        }
        .ufo{
            margin-bottom:1.2rem;
            width:90px; filter:drop-shadow(0 0 12px #7df9ff88);
            animation:floaty 5s ease-in-out infinite;
        }
        @keyframes floaty{0%,100%{transform:translateY(0)}50%{transform:translateY(-10px)}}
    </style>
</head>
<body>
<section class="card">
    <!-- UFO illustration -->
    <svg class="ufo" viewBox="0 0 200 120" aria-hidden="true">
        <defs>
            <linearGradient id="g" x1="0" x2="1">
                <stop offset="0" stop-color="#7df9ff"/>
                <stop offset="1" stop-color="#ff6ad5"/>
            </linearGradient>
        </defs>
        <ellipse cx="100" cy="65" rx="90" ry="28" fill="url(#g)" opacity=".35"/>
        <ellipse cx="100" cy="60" rx="78" ry="22" fill="#7df9ff" opacity=".25"/>
        <ellipse cx="100" cy="46" rx="60" ry="18" fill="#ffffff" opacity=".9"/>
        <circle cx="70" cy="44" r="6" fill="#7df9ff"/>
        <circle cx="100" cy="42" r="7" fill="#a2ffea"/>
        <circle cx="130" cy="44" r="6" fill="#ffb3f0"/>
    </svg>

    <h1>New Game Begins!</h1>
    <p>
        Welcome to the interstellar adventure.
        The fate of your memories — and perhaps the entire galaxy — depends on your choices.
        Are you ready to begin the journey?
    </p>

    <a href="game?node=start" class="btn">🚀 Start the Quest</a>
</section>
</body>
</html>