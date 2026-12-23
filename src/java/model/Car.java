package model;

public class Car {
    private int id;
    private String name;
    private String image;
    private double price;
    private int year;
    private String fuel;
    private String transmission;
    private int quantity;
    private boolean status;
    private int idCategory;

    public Car(int id, String name, String image, double price, int year, String fuel, String transmission, int quantity, boolean status, int idCategory) {
        this.id = id;
        this.name = name;
        this.image = image;
        this.price = price;
        this.year = year;
        this.fuel = fuel;
        this.transmission = transmission;
        this.quantity = quantity;
        this.status = status;
        this.idCategory = idCategory;
    }

    public int getId() { return id; }
    public String getName() { return name; }
    public String getImage() { return image; }
    public double getPrice() { return price; }
    public int getYear() { return year; }
    public String getFuel() { return fuel; }
    public String getTransmission() { return transmission; }
    public int getQuantity() { return quantity; }
    public boolean isStatus() { return status; }
    public int getIdCategory() { return idCategory; }
}