package classes;

import java.time.LocalDate; // Used for Date and Time

public class BorrowReturnManager {
    private int userId;
    private String userName;
    private String isbn;
    private String bookTitle;
    private String bookAuthor;
    private String bookCategory;
    private LocalDate dateOut;
    private LocalDate dateIn;   // due date (dateOut + 7 days)
    private String status;      // Active, Returned, Overdue
    
    public BorrowReturnManager(int userId, String userName, String isbn,
                        String bookTitle, String bookAuthor, String bookCategory) {
        this.userId = userId;
        this.userName = userName;
        this.isbn = isbn;
        this.bookTitle = bookTitle;
        this.bookAuthor = bookAuthor;
        this.bookCategory = bookCategory;
        this.dateOut = LocalDate.now();          // borrow date
        this.dateIn = dateOut.plusDays(7);       // due date
        this.status = "Active";                  // default status
    }
     
    // Mark as returned
    public void returnABook() {
        LocalDate today = LocalDate.now();
        if (today.isAfter(dateIn)) {
            this.status = "Returned (Late)";
        } else {
            this.status = "Returned";
        }
    }

    // Check overdue flag
    public void checkIfOverdue() {
        if (status.equals("Active") && LocalDate.now().isAfter(dateIn)) {
            this.status = "Overdue";
        }
    }

    // Show record
    public String showRecords() {
        return userName + " borrowed \"" + bookTitle + "\" on " + dateOut +
               " (Due: " + dateIn + ") - Status: " + status;
    }

    // Getters (optional if you want to display in JSP table)
    public String getStatus() { return status; }
    public LocalDate getDateOut() { return dateOut; }
    public LocalDate getDateIn() { return dateIn; }
    public String getBookTitle(){
        return this.bookTitle;
    }
    public String getISBN(){
        return this.isbn;
    }
    
    public int getUserId(){
        return this.userId;
    }
    
    
}
