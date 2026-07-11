import dao.UserDAO;
import model.User;
import util.PasswordUtil;

public class SeedAdmin {
    public static void main(String[] args) throws Exception {
        UserDAO userDAO = new UserDAO();

        String email = "admin@shop.com";
        String rawPassword = "Admin@1234"; // change this before running

        if (userDAO.emailExists(email)) {
            System.out.println("Admin already exists.");
            return;
        }

        String salt = PasswordUtil.generateSalt();
        String hash = PasswordUtil.hashPassword(rawPassword, salt);

        User admin = new User();
        admin.setFullName("Site Administrator");
        admin.setEmail(email);
        admin.setPasswordHash(hash);
        admin.setSalt(salt);
        admin.setRole("ADMIN");
        admin.setAddress("N/A");

        userDAO.registerUser(admin);
        System.out.println("Admin account created successfully.");
    }
}