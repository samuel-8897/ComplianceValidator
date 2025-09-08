package com.samvida.labs.service;

import com.samvida.labs.entity.User;
import java.util.List;

/**
 * Service interface for managing User entities.
 * Defines the contract for business logic related to users.
 */
public interface UserService {
    List<User> getAllUsers();
    User getUserById(Long id);
    User getUserByEmail(String email);
    User createUser(User user);
    User updateUser(Long id, User user);
    void deleteUser(Long id);
}
