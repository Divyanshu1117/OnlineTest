<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Administrator Home</title>
        <style>
            .banner img {
                width: 100%;
                height: 150px;
                display: block;
            }
            .welcome-bar {
                background-color: yellow;
                color: #CC3300;
                font-weight: bold;
                padding: 5px 0;
                text-align: center;
            }
            .welcome-text {
                display: inline-block;
                animation: scrollText 8s linear infinite;
                white-space: nowrap;
                font-size: 1.8rem;
            }
            @keyframes scrollText {
                from {
                    transform: translateX(100%);
                }
                to {
                    transform: translateX(-100%);
                }
            }
            .menu-bar {
                background-color: #333;
                padding: 5px 0;
            }
            .menu {
                margin: 0;
                padding: 0;
                list-style: none;
                display: flex;
                justify-content: flex-end;
            }
            .menu li {
                margin: 0;
            }
            .menu a {
                display: block;
                padding: 10px 15px;
                color: white;
                text-decoration: none;
            }
            .menu a:hover {
                background-color: #555;
            }
        </style>
    </head>
    <body>

        <div class="banner">
            <img src="Images/banner1.png" alt="Banner">
        </div>

        <div class="welcome-bar">
            <span class="welcome-text">WELCOME TO THE ADMINISTRATOR</span>
        </div>

        <div class="menu-bar">
            <ul class="menu">
                <li><a href="#">HOME</a></li>
                <li><a href="StudForm.jsp">STUDENT INFORMATION</a></li>
                <li><a href="question.jsp">QUESTION ADDITION</a></li>
                <li><a href="QuesEdit.jsp">EDITING</a></li>
                <li><a href="Viewfeed.jsp">VIEW FEEDBACK</a></li>
                <li><a href="Viewstu.jsp">VIEW STUDENT INFORMATION</a></li>
                <li><a href="ViewResult.jsp">VIEW RESULT</a></li>
                <li><a href="Logout.jsp">LOGOUT</a></li>
            </ul>
        </div>
    </body>
</html>