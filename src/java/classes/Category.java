/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package classes;
import java.util.ArrayList;
import java.util.List;
/**
 *
 * @author Norie
 */
public class Category {
    private List<String> genres;
    private String imgPath;

    public Category() {
        this.genres = new ArrayList<>();
        genres.add("Fantasy");
        genres.add("Romance");
        genres.add("Thriller");
        genres.add("Dystopian");
        genres.add("History");
        genres.add("Science");
        genres.add("Mathematics");
    }

    // Add a genre
    public void addGenre(String genre, String imgPath) {
        genres.add(genre);
    }

    // Remove a genre
    public void removeGenre(String genre) {
        genres.remove(genre);
    }

    // Get all genres
    public List<String> getGenres() {
        return genres;
    }
}
