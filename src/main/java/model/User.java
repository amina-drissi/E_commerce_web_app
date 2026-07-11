package model;

public class User {
    private int id;
    private String fullName;
    private String email;
    private String passwordHash;
    private String salt;
    private String role; // "CUSTOMER" or "ADMIN"
    private String address;

    public User() {}

    public User(int id, String fullName, String email, String role, String address) {
        this.id = id;
        this.fullName = fullName;
        this.email = email;
        this.role = role;
        this.address = address;
    }

    // Getters and setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPasswordHash() { return passwordHash; }
    public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }
    public String getSalt() { return salt; }
    public void setSalt(String salt) { this.salt = salt; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public boolean isAdmin() { return "ADMIN".equals(role); }
}