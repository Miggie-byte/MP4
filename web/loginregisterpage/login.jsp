<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>LOGIN PAGE</title>
        <style>
            /* Reset + base */
            * { margin: 0; padding: 0; box-sizing: border-box; }
            body {
                font-family: "Segoe UI", Arial, sans-serif;
                background-color: #f5f7fa;
                color: #333;
                display: flex;
                flex-direction: column;
                min-height: 100vh;
            }

            /* Header & Footer */
            header, footer {
                background-color: #2c3e50;
                color: #fff;
                padding: 1em;
                text-align: center;
                font-weight: bold;
            }

            /* Main content wrapper */
            .login-container {
                flex: 1;
                display: flex;
                justify-content: center;
                align-items: center;
            }

            .login-box {
                background-color: #fff;
                padding: 3em 2.5em;
                border-radius: 12px;
                box-shadow: 0 6px 15px rgba(0,0,0,0.1);
                width: 100%;
                max-width: 400px;
                text-align: center;
            }

            .login-box h1 {
                color: #2c3e50;
                font-size: 2.5em;
                margin-bottom: 0.5em;
            }

            .login-box h2 {
                color: #34495e;
                font-size: 1.2em;
                margin-bottom: 2em;
            }

            .form-inputs {
                display: flex;
                flex-direction: column;
                gap: 15px;
                margin-bottom: 1.5em;
            }

            .form-inputs label {
                text-align: left;
                font-weight: bold;
                color: #2c3e50;
            }

            .form-inputs input {
                padding: 10px 12px;
                border-radius: 6px;
                border: 1px solid #ccc;
                font-size: 1em;
            }

            .btn {
                padding: 12px;
                width: 100%;
                background-color: #1abc9c;
                color: #fff;
                font-size: 1em;
                font-weight: bold;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                transition: background 0.2s ease, transform 0.2s ease;
            }

            .btn:hover {
                background-color: #16a085;
                transform: translateY(-3px);
            }

            .guest-link {
                margin-top: 15px;
                font-size: 0.95em;
            }

            .guest-link a {
                color: #1abc9c;
                text-decoration: none;
            }

            .guest-link a:hover {
                text-decoration: underline;
                color: #16a085;
            }
        </style>
    </head>
    <body>

        <header><%= application.getAttribute("header")%></header>

        <div class="login-container">
            <form action="<%= request.getContextPath()%>/LoginServlet" method="POST" class="login-box">
                <h1>MP4 Library</h1>
                <h2>Login Form</h2>

                <div class="form-inputs">
                    <label for="username">Enter your Username</label>
                    <input type="text" name="username" required>

                    <label for="password">Enter your Password</label>
                    <input type="password" name="password" required>
                </div>

                <input type="submit" value="LOGIN" class="btn">

                <div class="guest-link">
                    <p>Don't Have An Account? <a href="<%= request.getContextPath()%>/welcomepages/welcome_guest.jsp">Enter as Guest</a></p>
                </div>
            </form>
        </div>

        <footer><%= application.getAttribute("footer")%></footer>

    </body>
</html>
