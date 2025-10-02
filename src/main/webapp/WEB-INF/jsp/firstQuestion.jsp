<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Quest — Step 1</title>
    <style>
        :root{
            --bg1:#0b1026;
            --bg2:#141a3a;
            --accent:#7df9ff;
            --accent-2:#ff6ad5;
            --glow: drop-shadow(0 0 10px rgba(125,249,255,.6)) drop-shadow(0 0 30px rgba(255,106,213,.35));
        }
        *{box-sizing:border-box}
        html,body{height:100%}
        body{
            margin:0; font-family: system-ui, -apple-system, Segoe UI, Roboto, Ubuntu, Cantarell, Noto Sans, "Helvetica Neue", Arial;
            color:#e9f6ff; background: radial-gradient(1200px 1200px at 80% -10%, #1d2453 0%, transparent 60%),
        radial-gradient(900px 900px at 0% 100%, #251542 0%, transparent 60%),
        linear-gradient(160deg,var(--bg1),var(--bg2));
            overflow:hidden;
        }
        .stars, .stars:before, .stars:after{
            position:absolute; inset:-50vmax; content:""; background-repeat:repeat; pointer-events:none;
            background-image: radial-gradient(2px 2px at 20px 30px, #fff8 50%, transparent 55%),
            radial-gradient(1px 1px at 60px 80px, #fff8 50%, transparent 55%),
            radial-gradient(1px 1px at 100px 120px, #fff8 50%, transparent 55%);
            animation: drift 120s linear infinite;
            opacity:.35; filter: blur(.3px);
        }
        .stars:before{ animation-duration: 200s; opacity:.25; }
        .stars:after{ animation-duration: 320s; opacity:.2; }
        @keyframes drift{to{transform: translate3d(-1000px,-600px,0)}}

        .wrap{ position:relative; z-index:2; min-height:100%; display:grid; place-items:center; padding:2rem }

        .card{
            width:min(860px,92vw); border-radius:24px; padding:28px 28px 32px; backdrop-filter: blur(12px) saturate(115%);
            background: linear-gradient(180deg, #1a1f45cc, #101533cc);
            border:1px solid #6de0ff2b; box-shadow: 0 20px 60px rgba(0,0,0,.45), 0 0 0 1px #000 inset;
        }

        .badge{
            display:inline-flex; gap:.5ch; align-items:center; font-size:.8rem; letter-spacing:.08em; text-transform:uppercase;
            padding:.35rem .7rem; border:1px solid #ffffff22; border-radius:999px; opacity:.9; background:#ffffff0b;
        }

        h1{
            margin:.6rem 0 0; line-height:1.1; font-weight:800; font-size: clamp(1.6rem, 2.8vw + 1rem, 3rem);
            text-shadow: 0 2px 16px #0008;
        }
        .headline-accent{ color: var(--accent); filter: var(--glow); }

        .sub{ color:#c8daf5; opacity:.9; margin:.8rem 0 1.4rem; max-width:60ch }

        .ufo{
            --s: 86px; width:var(--s); height:calc(var(--s)*.58); position:absolute; right: clamp(8px,6vw,40px); top: -30px;
            filter: var(--glow);
            animation: floaty 4.8s ease-in-out infinite;
        }
        @keyframes floaty{ 0%,100%{ transform: translateY(0)} 50%{ transform: translateY(-8px)} }

        .form{ margin-top:1.2rem; display:flex; flex-wrap:wrap; gap:14px; align-items:center }
        .form input[type="hidden"]{display:none}

        .btn{
            --h: 3.1rem; height:var(--h); padding:0 1.1rem; border-radius:14px; border:1px solid #7df9ff55;
            background: linear-gradient(180deg,#162a4f,#0f1d3b); color:#e9f6ff; font-weight:700; letter-spacing:.02em;
            display:inline-flex; align-items:center; gap:.6rem; cursor:pointer; position:relative; isolation:isolate;
            transition: transform .06s ease, box-shadow .25s ease, border-color .25s ease;
        }
        .btn:before{
            content:""; position:absolute; inset:-1px; border-radius:inherit; background: linear-gradient(120deg, transparent 0 45%, #7df9ff33 50%, transparent 55%);
            filter: blur(8px); opacity:.0; transition:opacity .3s ease;
        }
        .btn:hover{ transform: translateY(-1px); box-shadow: 0 8px 24px rgba(125,249,255,.18); border-color:#7df9ffaa }
        .btn:hover:before{ opacity:.9 }

        .btn--primary{ border-color:#7df9ff99; }
        .btn--danger{ border-color:#ff6ad599 }

        .hint{ font-size:.9rem; color:#b7c7e6; opacity:.85; margin-top:.6rem }

        .foot{ margin-top:1.6rem; display:flex; justify-content:space-between; gap:1rem; align-items:center; opacity:.9 }
        .meter{ --p: 18; position:relative; height:10px; flex:1; border-radius:10px; background:#ffffff12; overflow:hidden }
        .meter span{ position:absolute; inset:0; transform-origin:left; transform: scaleX(calc(var(--p)/100)); background:linear-gradient(90deg,var(--accent),var(--accent-2)); filter: var(--glow); }
        .foot small{ color:#9fb0d8 }

        @media (prefers-reduced-motion: reduce){
            .stars, .stars:before, .stars:after{ animation: none }
            .ufo{ animation:none }
            .btn{ transition:none }
        }
    </style>
</head>
<body>
<div class="stars" aria-hidden="true"></div>
<main class="wrap">
    <section class="card" role="region" aria-labelledby="title">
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

<%--        <span class="badge" aria-label="Quest step">🛸 UFO • Step 1</span>--%>
        <h1 id="title">You are losing your memories. <span class="headline-accent">Do you accept the UFO challenge?</span></h1>
        <p class="sub">A strange signal has infiltrated your mind. Aliens offer a deal: help them solve a mystery, and they will return your lost memories. Will you take the risk?</p>

        <form class="form" action="${pageContext.request.contextPath}/game" method="post">
            <input type="hidden" name="action" value="answer" />
            <input type="hidden" name="node" value="start" />

            <button class="btn btn--primary" type="submit" name="choice" value="accept" aria-label="Accept challenge">
                ✅ Accept Challenge
            </button>
            <button class="btn btn--danger" type="submit" name="choice" value="decline" aria-label="Decline challenge">
                ❌ Decline Challenge
            </button>
        </form>

        <p class="hint">Hint: Your decision will shape the path ahead. Beware—some choices are irreversible.</p>

        <div class="foot" aria-hidden="true">
            <div class="meter" style="--p:33"><span></span></div>
            <small>Stage 1 of 3</small>
        </div>
    </section>
</main>
</body>
</html>
