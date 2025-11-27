/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package classes;

import java.util.ArrayList;
import java.util.List;

public class Favorites {
    private List<Book> favoriteBooks;

    public Favorites() {
        this.favoriteBooks = new ArrayList<>();
    }

    // Add a book to favorites
    public void addFavorite(Book book) {
        if (!favoriteBooks.contains(book)) {
            favoriteBooks.add(book);
        }
    }

    // Remove a book from favorites
    public void removeFavorite(Book book) {
        favoriteBooks.remove(book);
    }

    // Check if a book is in favorites
    public boolean isFavorite(Book book) {
        return favoriteBooks.contains(book);
    }

    // Get all favorites
    public List<Book> getFavorites() {
        return favoriteBooks;
    }
}