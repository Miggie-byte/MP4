<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="classes.Book" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>ADMIN PAGE</title>
</head>
<body>
    <header><%= application.getAttribute("header")%></header>
        
    <form action="AddBookServlet" method="POST">

        <label for="bookId">Book ID: </label>
        <input type="text" name="bookId" required>
        <br>

        <label for="bookTitle">Book Title: </label>
        <input type="text" name="bookTitle" required>
        <br>

        <label for="bookAuthor">Book Author: </label>
        <input type="text" name="bookAuthor" required>
        <br>

        <label for="bookCategory">Book Category: </label>
        <select name="bookCategory" required>
            <option value="">-- Select Category --</option>
            <option value="Fantasy">Fantasy</option>
            <option value="Dystopian">Dystopian</option>
            <option value="Science">Science</option>
            <option value="History">History</option>
            <option value="Romance">Romance</option>
            <!-- add more if needed -->
        </select>
        <br>

        <label for="bookISBN">Book ISBN: </label>
        <input type="text" name="bookISBN" required>
        <br>

        <input type="submit" value="Submit">

    </form>

    <hr>

    <h3>Book List:</h3>

    <%
        ArrayList<Book> books = (ArrayList<Book>) request.getAttribute("allBooks");
        if (books != null) {
            for (Book b : books) {
    %>
                <p><%= b.getBookTitle() %> by <%= b.getBookAuthor()%></p>
    <%
            }
        } else {
    %>
            <p>No books loaded.</p>
    <%
        }
    %>

</body>

<footer><%= application.getAttribute("footer")%></footer>
</html>
