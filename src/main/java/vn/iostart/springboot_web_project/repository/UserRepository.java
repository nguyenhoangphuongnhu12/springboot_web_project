package vn.iostart.springboot_web_project.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import vn.iostart.springboot_web_project.entity.User;

public interface UserRepository extends JpaRepository<User, Long> {
    User findByUsername(String username);
    boolean existsByUsername(String username);
    Page<User> findByUsernameContainingOrFullNameContaining(String username, String fullName, Pageable pageable);
}