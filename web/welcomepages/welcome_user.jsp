<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="classes.Library" %>
<%@ page import="classes.BorrowReturnManager" %>
<%@ page import="classes.Category" %>
<%@ page import="classes.Book" %>
<%@ page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>USER PAGE</title>
        <link rel="stylesheet" href="<%= request.getContextPath()%>/welcomepages/styles/welcome_user.css">

    </head>
    <body>

        <header><%= application.getAttribute("header")%></header>

        <!-- THIS PREVENTS ACCESSING THE PAGE WITHOUT LOGGING IN FIRST -->

        <%
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
            response.setHeader("Pragma", "no-cache"); // HTTP 1.0
            response.setDateHeader("Expires", 0); // Proxies
        %>

        <%
            String username = (String) session.getAttribute("username");

            if (username == null) {
                response.sendRedirect(request.getContextPath() + "/errorpages/error.jsp");
                return; // stop rendering the rest of the page
            }
        %>

        <div class="overlay" id="overlay"></div>

        <div class="container">
            <!-- Left Sidebar -->
            <aside class="sidebar">
                <h3><%=session.getAttribute("username")%></h3>
                <ul>
                    <li><a href="#">Discover</a></li>
                    <li><a href="#">Category</a></li>
                    <li><a href="#">Favorite</a></li>
                    <li><a href="#">Borrow History</a></li>
                    <li><a href="<%= request.getContextPath()%>/LogoutServlet">Logout</a>
                    </li>
                </ul>
            </aside>

            <!-- Main Body -->
            <!-- Main Body -->
            <main class="content">
                <div class="section-header">
                    <h2>Discover</h2>
                    <a href="<%= request.getContextPath()%>/mainpages/seeall.jsp"><h3 class="see-all">See All</h3></a>
                </div>

                <div class="book-grid">
                    <%
                        Library library = (Library) application.getAttribute("library");
                        ArrayList<Book> books = library.getBooks();
                        java.util.HashSet<Integer> seenIds = new java.util.HashSet<Integer>();
                        
                        int limit = 6;
                        int counter = 1;
                        
                        if (books != null && !books.isEmpty()) {
                            for (Book b : books) {
                                if (!seenIds.contains(b.getBookId())&&counter<=6) {
                                    seenIds.add(b.getBookId());
                                    counter++;
                    %>
                    <div class="book-card" onclick="openBook(this)">
                        <img src="<%= request.getContextPath() + "/" + b.getImgPath()%>" alt="<%= b.getBookTitle()%>" class="book-image">
                        <h3><%= b.getBookTitle()%></h3>
                        <p><strong>Author:</strong> <%= b.getBookAuthor()%></p>
                        <p><strong>Category:</strong> <%= b.getBookCategory()%></p>
                    </div>

                    <!-- Hidden detail capsule -->
                    <div class="book-detail">
                        <div class="detail-content">
                            <img src="<%= request.getContextPath() + "/" + b.getImgPath()%>" 
                                 alt="<%= b.getBookTitle()%>" class="detail-image">
                            <div class="detail-info">
                                <h3><%= b.getBookTitle()%></h3>
                                <p><strong>Author:</strong> <%= b.getBookAuthor()%></p>
                                <p><strong>Summary:</strong> A short summary goes here...</p>
                                <form action="<%= request.getContextPath()%>/BorrowServlet" method="post">
                                    <input type="hidden" name="userId" value="1">
                                    <input type="hidden" name="userName" value="Joshua">
                                    <input type="hidden" name="bookId" value="<%=b.getBookId()%>">
                                    <button type="submit" class="borrow-btn">Request Borrow</button>
                                </form>
                            </div>
                        </div>
                    </div>
                    <%
                            }
                        }
                    } else {
                    %>
                    <p>No books available yet.</p>
                    <%
                        }
                    %>
                </div>

                <h2>Category</h2>
                <div class="genre-container">
                    <%
                        Category category = new Category(); // auto-filled with 6 genres
                        for (String g : category.getGenres()) {
                    %>
                    <div class="genre-card">
                        <span><%= g%></span>
                    </div>
                    <%
                        }
                    %>
                </div>


                <h2>Borrow History</h2>
                <table class="borrow-history">
                    <thead>
                        <tr>
                            <th>Book Title</th>
                            <th>Status</th>
                            <th>Date Out</th>
                            <th>Due Date</th>
                            <th>Action</th>
                            <th>Remarks</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            Integer userIdObj = (Integer) session.getAttribute("userId");

                            if (userIdObj == null) {
                                response.sendRedirect(request.getContextPath() + "/errorpages/error.jsp");
                                return;
                            }

                            int userId = userIdObj;

                            ArrayList<BorrowReturnManager> history = library.getBorrowRecordsForUser(userId);

                            if (history != null && !history.isEmpty()) {
                                for (BorrowReturnManager record : history) {
                                    record.checkIfOverdue();
                        %>
                        <tr>
                            <td><%= record.getBookTitle()%></td>
                            <td class="status <%= record.getStatus().toLowerCase()%>">
                                <%= record.getStatus()%>
                            </td>
                            <td><%= record.getDateOut()%></td>
                            <td><%= record.getDateIn()%></td>
                            <td>
                                <% if (record.getStatus().equals("Active") || record.getStatus().equals("Overdue")) {%>
                                <form action="<%= request.getContextPath()%>/ReturnServlet" method="post">
                                    <input type="hidden" name="isbn" value="<%= record.getISBN()%>">
                                    <button type="submit" class="return-btn">Return</button>
                                </form>
                                <% } else { %>
                                <span>—</span>
                                <% } %>
                            </td>
                            <td>
                                <% if (record.getStatus().contains("Returned")) {%>
                                Returned before due date
                                <% } else if (record.getStatus().contains("Late")) { %>
                                Returned after due date
                                <% } else if (record.getStatus().equals("Overdue")) { %>
                                Please return immediately
                                <% } else { %>
                                —
                                <% } %>
                            </td>
                        </tr>
                        <%
                            }
                        } else {
                        %>
                        <tr><td colspan="6">No borrow history yet.</td></tr>
                        <%
                            }
                        %> 
                    </tbody>
                </table>
            </main>
        </div>


        <footer><%= application.getAttribute("footer")%></footer>

    </body>

    <script>
        function openBook(card) {
            const detail = card.nextElementSibling;
            const overlay = document.getElementById("overlay");

            // Close all other details first (optional)
            document.querySelectorAll(".book-detail").forEach(d => d.classList.remove("active"));

            // Toggle this one
            detail.classList.toggle("active");

            // Show overlay if detail is active
            if (detail.classList.contains("active")) {
                overlay.classList.add("active");
            } else {
                overlay.classList.remove("active");
            }
        }

        // Close overlay when clicked
        document.addEventListener("DOMContentLoaded", () => {
            const overlay = document.getElementById("overlay");
            overlay.addEventListener("click", () => {
                overlay.classList.remove("active");
                document.querySelectorAll(".book-detail").forEach(d => d.classList.remove("active"));
            });
        });

        // Prevent form resubmission on refresh/back
        if (window.history.replaceState) {
            window.history.replaceState(null, null, window.location.href);
        }
    </script>


</html>
