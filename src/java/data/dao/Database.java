package data.dao;
import data.impl.CarImpl;
import data.impl.CategoryImpl;
import data.impl.UserImpl;

public class Database {
    public static CategoryDao getCategoryDao() { 
        return new CategoryImpl(); }
    public static CarDao getCarDao() {
        return new CarImpl(); }
    public static UserDao getUserDao() {
        return new UserImpl(); }
}