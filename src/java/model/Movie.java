package model;

import java.math.BigDecimal;

public class Movie {

    private int id;
    private String title;
    private String genre;
    private String director;
    private int releaseYear;
    private String releaseDate;
    private String posterUrl;
    private String description;
    private int views;
    private String trailerUrl;
    private String mainActors;
    private BigDecimal priceStandard;  
    
    public Movie() {
    }
    public Movie(int id, String title, String genre, String director, int releaseYear, String releaseDate, String posterUrl, String description, int views, String trailerUrl, String mainActors, BigDecimal priceStandard) {
        this.id = id;
        this.title = title;
        this.genre = genre;
        this.director = director;
        this.releaseYear = releaseYear;
        this.releaseDate = releaseDate;
        this.posterUrl = posterUrl;
        this.description = description;
        this.views = views;
        this.trailerUrl = trailerUrl;
        this.mainActors = mainActors;
        this.priceStandard = priceStandard;
    }


    // Getters & Setters
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    
    public String getTitle() {
        return title;
    }
    public void setTitle(String title) {
        this.title = title;
    }
    
    public String getGenre() {
        return genre;
    }
    public void setGenre(String genre) {
        this.genre = genre;
    }
    
    public String getDirector() {
        return director;
    }
    public void setDirector(String director) {
        this.director = director;
    }
    
    public int getReleaseYear() {
        return releaseYear;
    }
    public void setReleaseYear(int releaseYear) {
        this.releaseYear = releaseYear;
    }
    
    public String getReleaseDate() {
        return releaseDate;
    }
    public void setReleaseDate(String releaseDate) {
        this.releaseDate = releaseDate;
    }
    
    public String getPosterUrl() {
        return posterUrl;
    }
    public void setPosterUrl(String posterUrl) {
        this.posterUrl = posterUrl;
    }
    
    public String getDescription() {
        return description;
    }
    public void setDescription(String description) {
        this.description = description;
    }
    
    public int getViews() {
        return views;
    }
    public void setViews(int views) {
        this.views = views;
    }
    
    public String getTrailerUrl() {
        return trailerUrl;
    }
    public void setTrailerUrl(String trailerUrl) {
        this.trailerUrl = trailerUrl;
    }
    
    public String getMainActors() {
        return mainActors;
    }
    public void setMainActors(String mainActors) {
        this.mainActors = mainActors;
    }
    
    public BigDecimal getPriceStandard() {
        return priceStandard;
    }
    public void setPriceStandard(BigDecimal priceStandard) {
        this.priceStandard = priceStandard;
    }

    public int getPrice() {
        return priceStandard != null ? priceStandard.intValue() : 0;
    }

    private int ticketsSold;

    public int getTicketsSold() {
        return ticketsSold;
    }

    public void setTicketsSold(int ticketsSold) {
        this.ticketsSold = ticketsSold;
    }

}
