<%-- 
    Document   : librarypage
    Created on : Nov 23, 2025, 1:04:07 PM
    Author     : Norie
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>LIBRARY PAGE</title>
    </head>
    <body>
        <header><%= application.getAttribute("header")%></header>

        <div class="container">
            <!-- Left Sidebar -->
            <aside class="sidebar">
                <h3>Navigation</h3>
                <ul>
                    <li><a href="#">Discover</a></li>
                    <li><a href="#">Category</a></li>
                    <li><a href="#">Favorite</a></li>
                    <li><a href="#">Logout</a></li>
                </ul>
            </aside>

            <!-- Main Body -->
            <main class="content">
                <h2>Main Content Area</h2>
                <p>This is where your JSP form, book list, or other content will appear.</p>
            </main>
        </div>


        <footer><%= application.getAttribute("footer")%></footer>

    </body>
</html>
