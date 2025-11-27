package classes;

public class Book {

    private int bookId;
    private String bookTitle;
    private String bookAuthor;
    private String bookCategory;
    private String ISBN; // This will be used for the Borrowing and Returning of book
    private String imgPath;
    private boolean available;

    // Constructor | Setters
    public Book(int bookId, String bookTitle, String bookAuthor, String bookCategory, String ISBN, String imgPath) {
        this.bookId = bookId;
        this.bookTitle = bookTitle;
        this.bookAuthor = bookAuthor;
        this.bookCategory = bookCategory;
        this.ISBN = ISBN;
        this.imgPath = imgPath;
        this.available = true; // default
    }
    
    // Setting up the Getters 
    
    public int getBookId(){
        return this.bookId;
    }
    
    public String getBookTitle(){
        return this.bookTitle;
    }
    
    public String getBookAuthor(){
        return this.bookAuthor;
    }
    
    public String getBookCategory(){
        return this.bookCategory;
    }
    
    public String getBookISBN(){
        return this.ISBN;
    }
    
    public boolean getBookAvailability(){
        return available;
    }
    
    public String getImgPath(){
        return this.imgPath;
    }
    
    // Setter for BookAvailablity
    public boolean setBookAvailability(boolean available){
        return this.available = available;
    }
    
    // Show a Book Record
    
    public String showBookRecord(){
        return "[" + bookId + "] " + bookTitle + " by " + bookAuthor +
               " (" + bookCategory + ") - " +
               (available ? "Available" : "Borrowed") + " ISBN: "+ISBN;
    }
    
}
