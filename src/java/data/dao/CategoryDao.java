package data.dao;
import java.util.List;
import model.Category;

public interface CategoryDao {
    List<Category> findAll();
}