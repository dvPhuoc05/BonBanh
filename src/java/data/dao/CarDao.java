package data.dao;

import java.util.List;
import model.Car;

public interface CarDao {
    List<Car> findAll(int offset, int limit);
    List<Car> findAllNoPaging();
    int countAll();

    List<Car> findByCategory(int idCategory, int offset, int limit);
    int countByCategory(int idCategory);

    List<Car> searchByName(String keyword, int offset, int limit);
    int countByName(String keyword);

    Car findById(int id);
    void createInquiry(int carId, String customerName, String phone, String paymentMethod, String note);

    void insert(Car car);
    void update(Car car);
    void delete(int id);

    
}