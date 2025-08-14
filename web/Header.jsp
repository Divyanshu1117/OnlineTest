<%@page pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Header</title>
        <style>
            header {
                width: 100%;
            }
            .banner img {
                width: 100%;
                height: 150px;
                display: block;
            }
            .scrolling-text {
                background-color: #007BFF;
                color: #ffffff;
                font-weight: bold;
                overflow: hidden;
                white-space: nowrap;
                box-sizing: border-box;
            }
            .scrolling-text span {
                display: inline-block;
                padding-left: 100%;
                animation: scroll-left 10s linear infinite;
            }
            @keyframes scroll-left {
                0% {
                    transform: translateX(0);
                }
                100% {
                    transform: translateX(-100%);
                }
            }
            nav {
                background-color: #222222;
                text-align: right;
                padding: 10px 0;
            }
            nav a {
                color: #ffffff;
                text-decoration: none;
                padding: 12px 20px;
                font-weight: bold;
                display: inline-block;
                transition: background-color 0.3s ease, color 0.3s ease;
            }
            nav a:hover {
                background-color: #444444;
                color: #ffdd57;
            }
        </style>

    </head>
    <body>
        <header>
            <div class="banner">
                <img src="Images/banner1.png" alt="Banner Image" />
            </div>

            <div class="scrolling-text">
                <span>ONLINE TEST</span>
            </div>

            <nav>
                <a href="home.jsp">HOME</a>
                <a href="LoginForm.jsp">LOGIN</a>
                <a href="FeedbackForm.jsp">FEEDBACK</a>
                <a href="Devloperdetails.jsp">DEVELOPER DETAILS</a>
            </nav>
        </header>
    </body>
</html>