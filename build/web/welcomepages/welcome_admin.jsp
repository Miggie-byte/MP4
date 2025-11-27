<%-- 
    Document   : welcome_admin.jsp
    Created on : 11 24, 25, 7:11:20 AM
    Author     : jayceedelarosa
--%>


<%@page import="java.util.HashMap"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="classes.Library" %>
<%@ page import="classes.Book" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>ADMIN PAGE</title>
        <link rel="stylesheet" href="<%= request.getContextPath()%>/welcomepages/styles/welcome_admin.css">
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
            <aside class="sidebar">
                <h3>Navigation</h3>
                <ul>
                    <li><a href="#">Discover</a></li>
                    <li><a href="#">Category</a></li>
                    <li><a href="#">Favorite</a></li>
                    <li><a href="#">Borrow History</a></li>
                    <li><a href="<%= request.getContextPath()%>/LogoutServlet">Logout</a></li>
                </ul>
            </aside>

            <main class="content">
                <h2>Admin Dashboard</h2>
                <section class="dashboard">
                    <div class="cards">
                        <div class="card">
                            <div class="card-title">Total Books</div>
                            <div class="card-value">
                                <%

                                    // Display total book count dynamically
                                    Library sessionLibrary = (Library) application.getAttribute("library");
                                    int bookCount = (sessionLibrary != null && sessionLibrary.getBooks() != null) ? sessionLibrary.getBooksCount() : 0;
                                %>
                                <%= bookCount%>
                            </div>
                        </div>
                        <div class="card">
                            <div class="card-title">Members</div>
                            <div class="card-value">1,210</div>
                        </div>
                        <div class="card">
                            <div class="card-title">Borrowed</div>
                            <div class="card-value">342</div>
                        </div>
                        <div class="card">
                            <div class="card-title">Overdue</div>
                            <div class="card-value">28</div>
                        </div>
                    </div>

                    <section class="panel">
                        <div class="panel-header">
                            <h2>Books</h2>
                            <div class="panel-actions">
                                <label class="small-input">
                                    Show
                                    <select>
                                        <option>10</option>
                                        <option>25</option>
                                        <option>50</option>
                                    </select>
                                </label>
                                <button onclick="showForm()">ADD</button>
                            </div>
                        </div>
                        <div id="bookFormContainer" style="display: none;">
                            <h3>Enter Book Details</h3>
                            <form action="${pageContext.request.contextPath}/AddBookServlet" method="POST">
                                <label for="bookID">Book ID:</label><br>
                                <input type="number" id="bookID" name="bookID" required><br><br>

                                <label for="isbn">ISBN:</label><br>
                                <input type="text" id="isbn" name="isbn"><br><br>

                                <label for="title">Title:</label><br>
                                <input type="text" id="title" name="title" required><br><br>

                                <label for="author">Author:</label><br>
                                <input type="text" id="author" name="author" required><br><br>

                                <label for="category">Category:</label><br>
                                <input type="text" id="category" name="category"><br><br>

                                <label for="stringpath">String Path</label><br>
                                <input type="text" id="stringpath" name="stringpath"><br><br> 
                                <input type="submit" value="Submit Book Data">
                                <button type="button" onclick="hideForm()">Cancel</button>

                            </form>
                        </div>
                        <div class="table-wrap">
                            <table class="book-table">
                                <thead>
                                    <tr>
                                        <th>Book ID</th>
                                        <th>ISBN</th>
                                        <th>Title</th>
                                        <th>Author</th>
                                        <th>Category</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody><%
                                    // 1. Get the Library object from application scope
                                    Library library = (Library) application.getAttribute("library");
                                    ArrayList<Book> books = null; // Initialize books to null

                                    // 2. CHECK: Is the Library object available? (It should be, thanks to the listener!)
                                    if (library != null) {
                                        books = library.getBooks(); // Safely retrieve the list
                                    }
                                    %>

                                    <%
                                        if (books != null && !books.isEmpty()) {

                                            // Start loop here
                                            for (Book book : books) {

                                    %>
                                    <tr>
                                        <td><%= book.getBookId()%></td>
                                        <td><%= book.getBookISBN()%></td>
                                        <td><%= book.getBookTitle()%></td>
                                        <td><%= book.getBookAuthor()%></td>
                                        <td><%= book.getBookCategory()%></td>

                                        <td class="actions">
                                            <form action="${pageContext.request.contextPath}/DeleteBookServlet" method="POST" style="display:inline;">
                                                <input type="hidden" name="isbn" value="<%= book.getBookISBN()%>">
                                                <button class="btn-danger">Delete</button>
                                            </form>
                                        </td>           
                                    </tr>
                                    <%
                                        } // End loop
                                    } else {
                                    %>
                                    <tr>
                                        <td colspan="7" style="text-align: center;">No books found. Please add a book.</td>
                                    </tr>
                                    <%
                                        }%>

                                </tbody>
                            </table>
                        </div>
                    </section>
                </section>
            </main>
        </div>

        <footer><%= application.getAttribute("footer")%></footer>

        <script>
            function showForm() {
                document.getElementById("bookFormContainer").style.display = "block";
            }

            function hideForm() {
                document.getElementById("bookFormContainer").style.display = "none";
            }

        </script>

    </body>
</html>