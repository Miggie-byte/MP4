package classes;

public class main {

    public static void main(String[] args) {

        Library library = new Library();
        
        // Adding some books
        /*
        library.addBook(new Book(1, "The Hobbit", "J.R.R. Tolkien", "Fantasy", "FN101"));
        library.addBook(new Book(2, "1984", "George Orwell", "Dystopian", "DS101"));
        library.addBook(new Book(1, "The Hobbit", "J.R.R. Tolkien", "Fantasy", "FN102"));
        */
        //Show books in the console
        library.listAllBooks();
        
        //Found
        Book found = library.searchABookByTitle("The Hobbit");
        
        if(found!=null){
            System.out.println("Found the book:"+found.showBookRecord());
        }else{
            System.out.println("Book not found!");
        }
        
        // Delete a book
        Book deletedBook = library.deleteABookById(2);
        
        if(deletedBook!=null){
            System.out.println("Deleted the book: "+deletedBook.showBookRecord());
        }
        
        //Show books in the console
        library.listAllBooks();
        
        //Borrow a book
        library.borrowABook("FN102");
        
        //Show books in the console
        library.listAllBooks();
        
        //Borrow a book
        library.borrowABook("FN102");
        
        //Return a book
        library.returnABook("FN102");
        
        //Show books in the console
        library.listAllBooks();
        
        //Return a book
        library.returnABook("FN102");
    }
}
