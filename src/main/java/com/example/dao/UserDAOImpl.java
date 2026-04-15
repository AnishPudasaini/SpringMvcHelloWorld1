package com.example.dao;

import com.example.dto.UserDTO;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.PreparedStatement;
import java.util.List;

@Repository
public class UserDAOImpl implements UserDAO {

    private final JdbcTemplate jdbcTemplate;

    private final RowMapper<UserDTO> rowMapper = (rs, rowNum) -> new UserDTO(
            rs.getLong("id"),
            rs.getString("name"),
            rs.getString("email"),
            rs.getString("password")
    );

    public UserDAOImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        initTable();
    }

    private void initTable() {
        jdbcTemplate.execute(
                "CREATE TABLE IF NOT EXISTS users (" +
                        "id BIGINT AUTO_INCREMENT PRIMARY KEY, " +
                        "name VARCHAR(255), " +
                        "email VARCHAR(255), " +
                        "password VARCHAR(255))"
        );
    }

    // ✅ FIXED SAVE METHOD (IMPORTANT)
    @Override
    public UserDTO save(UserDTO user) {

        String sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";

        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, new String[]{"id"});
            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            return ps;
        }, keyHolder);

        Long generatedId = keyHolder.getKey().longValue();
        user.setId(generatedId);

        return user;
    }

    @Override
    public List<UserDTO> findAll() {
        return jdbcTemplate.query("SELECT * FROM users", rowMapper);
    }

    @Override
    public UserDTO findById(Long id) {
        List<UserDTO> list = jdbcTemplate.query(
                "SELECT * FROM users WHERE id=?", rowMapper, id);

        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public UserDTO update(Long id, UserDTO user) {

        int rows = jdbcTemplate.update(
                "UPDATE users SET name=?, email=?, password=? WHERE id=?",
                user.getName(),
                user.getEmail(),
                user.getPassword(),
                id
        );

        if (rows == 0) return null;

        user.setId(id);
        return user;
    }

    @Override
    public boolean delete(Long id) {
        int rows = jdbcTemplate.update(
                "DELETE FROM users WHERE id=?", id);

        return rows > 0;
    }

    @Override
    public UserDTO findByName(String name) {
        List<UserDTO> list = jdbcTemplate.query(
                "SELECT * FROM users WHERE name=?", rowMapper, name);

        return list.isEmpty() ? null : list.get(0);
    }
}