package data.dao;
import model.User;

public interface UserDao {
    User findUser(String emailPhone, String password);
    boolean checkExist(String email, String phone);
    void register(String name, String email, String phone, String password);
}