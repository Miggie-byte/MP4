/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package user_functions;

import classes.BorrowReturnManager;
import classes.Book;
import classes.Library;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Norie
 */
public class BorrowServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet BorrowServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet BorrowServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Library library = (Library) getServletContext().getAttribute("library");

        if (library == null) {
            response.getWriter().println("Library not initialized.");
            return;
        }

        // Get session user info
        Integer userIdObj = (Integer) request.getSession().getAttribute("userId");
        String userName = (String) request.getSession().getAttribute("username");

        if (userIdObj == null || userName == null) {
            response.sendRedirect(request.getContextPath() + "/errorpages/error.jsp");
            return;
        }

        int userId = userIdObj;

        // Get bookId from form
        int bookId = Integer.parseInt(request.getParameter("bookId"));

        // Find the book
        ArrayList<Book> books = library.getBooks();
        Book borrowedBook = null;

        for (Book b : books) {
            if (b.getBookId() == bookId && b.getBookAvailability()) {
                b.setBookAvailability(false);
                borrowedBook = b;
                break;
            }
        }

        if (borrowedBook != null) {
            // Create borrow record with correct userId & userName
            BorrowReturnManager record = new BorrowReturnManager(
                    userId,
                    userName,
                    borrowedBook.getBookISBN(),
                    borrowedBook.getBookTitle(),
                    borrowedBook.getBookAuthor(),
                    borrowedBook.getBookCategory()
            );

            // Save borrow record in library
            library.addBorrowRecord(record);

            // Forward to user page
            RequestDispatcher dispatcher = request.getRequestDispatcher("/welcomepages/welcome_user.jsp");
            dispatcher.forward(request, response);
        } else {
            response.getWriter().println("No available copy of this book.");
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
