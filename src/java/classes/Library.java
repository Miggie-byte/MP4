package classes;

import java.util.ArrayList; // Used this for its dynamic storage

public class Library {

    private ArrayList<Book> books; // Creating a storage array for my books
    private ArrayList<BorrowReturnManager> borrowRecords = new ArrayList<>();

    public Library() {
        books = new ArrayList<>();

        // Add 5 sample books
        books.add(new Book(1, "The Hobbit", "J.R.R. Tolkien", "Fantasy", "978-0547928227", "images/Hobbit.jpg"));
        books.add(new Book(2, "1984", "George Orwell", "Dystopian", "978-0451524935", "images/1984.jpg"));
        books.add(new Book(3, "A Brief History of Time", "Stephen Hawking", "Science", "978-0553380163", "images/A Brief History of TIme.jpg"));
        books.add(new Book(4, "Sapiens", "Yuval Noah Harari", "History", "978-0062316097", "images/Sapiens.jpg"));
        books.add(new Book(5, "Pride and Prejudice", "Jane Austen", "Romance", "978-1503290563", "images/Pride and Prejudice.jpg"));
        books.add(new Book(1, "The Hobbit", "J.R.R. Tolkien", "Fantasy", "978-0547928228", "images/Hobbit.jpg"));
        books.add(new Book(6, "Do Not Disturb", "Freida Mcfadden", "Thriller", "978-0547928348", "images/Do Not Disturb.jpg"));
        books.add(new Book(7, "Do Not Disturb", "Freida Mcfadden", "Thriller", "978-0547258348", "images/Do Not Disturb.jpg"));
        books.add(new Book(8, "Do Not Disturb", "Freida Mcfadden", "Thriller", "978-0547268348", "images/Do Not Disturb.jpg"));
    }

    // =========================
    // Book Management Methods (Functions: Add, Delete, View, Search)
    // =========================
    // Add a Book
    public void addBook(Book b) {
        books.add(b);
    }

    // List All Books
    public void listAllBooks() {
        for (Book b : books) {
            System.out.println(b.showBookRecord());
        }
    }

    //Delete a Book by ID
    public Book deleteABookById(int bookId) {
        for (Book b : books) {
            if (b.getBookId() == bookId) {
                books.remove(b);
                return b;
            }
        }

        return null;
    }

    public Book deleteABookByISBN(String bookISBN) {
        for (int i = 0; i < books.size(); i++) {
            Book b = books.get(i);
            if (b.getBookISBN().equals(bookISBN)) {
                books.remove(i);
                return b;
            }
        }
        return null;
    }

    //Check if Empty
    public boolean libraryIsEmpty() {
        if (books.isEmpty()) {
            return true;
        } else {
            return false;
        }
    }

    // Searching a Book
    public Book searchABookByTitle(String title) {
        for (Book b : books) {
            if (b.getBookTitle().equalsIgnoreCase(title)) {
                return b; // Successful find(s)
            }
        }

        return null; // Meaning no book is found
    }

    public int getBooksCount() {
        int ctr = 0;
        for (Book b : books) {
            ctr++;
        }
        return ctr;
    }

    public ArrayList<Book> getBooks() {
        return books;
    }

    public void addBorrowRecord(BorrowReturnManager record) {
        borrowRecords.add(record);
    }

    public ArrayList<BorrowReturnManager> getBorrowRecordsForUser(int userId) {
        ArrayList<BorrowReturnManager> userHistory = new ArrayList<>();
        for (BorrowReturnManager r : borrowRecords) {
            if (r.getUserId() == userId) {
                userHistory.add(r);
            }
        }
        return userHistory;
    }

    // TO BE TRANSFERRED -> BorrowReturnManager.java
    /*
    BORROW A BOOK BY ISBN (Unique Identifier or Code for each book)
    2 STEP CHECK
    Check 1: Is ISBN exist?
    Check 2: Is Book available
     */
    public boolean borrowABook(String ISBN) {
        for (Book b : books) {
            if (b.getBookISBN().equalsIgnoreCase(ISBN)) {
                if (b.getBookAvailability()) {
                    b.setBookAvailability(false); // This will Available -> Borrowed
                    System.out.println("Book " + b.getBookTitle() + " by " + b.getBookAuthor() + " borrowed successfully");
                    return true;
                } else {
                    System.out.println("Sorry this book is already borrowed");
                    return false;
                }
            }
        }
        System.out.println("Book not found");
        return false;
    }

    /*
    RETURN A BOOK BY ISBN (Unique Identifier or Code for each book)
    2 STEP CHECK
    Check 1: Is ISBN exist?
    Check 2: Is Book unavailable
     */
    public boolean returnABook(String ISBN) {
        for (Book b : books) {
            if (b.getBookISBN().equalsIgnoreCase(ISBN)) {
                if (!b.getBookAvailability()) {
                    b.setBookAvailability(true); // This will Borrowed -> Available
                    System.out.println("Book " + b.getBookTitle() + " by " + b.getBookAuthor() + " returned successfully");
                    return true;
                } else {
                    System.out.println("Invalid Return Attempt");
                    return false;
                }
            }
        }
        System.out.println("Book not found");
        return false;
    }

}
