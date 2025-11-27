/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package admin_functions;

import classes.Book;
import classes.Library;
import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletContext; // Import ServletContext
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Norie
 */
public class AddBookServlet extends HttpServlet {

    @Override
    public void init() throws ServletException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. GET THE SHARED LIBRARY FROM APPLICATION SCOPE
        ServletContext application = getServletContext();
        Library sharedLibrary = (Library) application.getAttribute("library");

        // Safety check (though a Listener should ensure it exists)
        if (sharedLibrary == null) {
            // Handle case where library hasn't been initialized (e.g., redirect to error)
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Library object not found in Application Scope.");
            return;
        }

        // Get form data
        String bookIdStr = request.getParameter("bookID");       // name="bookID"
        String isbn = request.getParameter("isbn");             // name="isbn"
        String title = request.getParameter("title");           // name="title"
        String author = request.getParameter("author");         // name="author"
        String category = request.getParameter("category");     // name="category"
        String stringpath = request.getParameter("stringpath"); // name="stringpath"

        // Handle possible null/empty string before parsing to int
        int bookId = -1;
        if (bookIdStr != null && !bookIdStr.trim().isEmpty()) {
            try {
                bookId = Integer.parseInt(bookIdStr);
            } catch (NumberFormatException e) {
                System.err.println("Error parsing book ID: " + e.getMessage());
                // You might want to set an error attribute here and forward/redirect.
            }
        }

        // 2. Create book and ADD TO THE SHARED LIBRARY
        Book newBook = new Book(bookId, title, author, category, isbn, stringpath);
        sharedLibrary.addBook(newBook);

        response.sendRedirect(request.getContextPath() + "/welcomepages/welcome_admin.jsp");

    }
}
