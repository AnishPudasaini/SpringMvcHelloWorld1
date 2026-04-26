package com.example.dao;

import com.example.dto.ProductDTO;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class ProductDAOImpl implements ProductDAO {

    private final JdbcTemplate jdbcTemplate;

    public ProductDAOImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        initTable();
    }

    private void initTable() {
        jdbcTemplate.execute(
                "CREATE TABLE IF NOT EXISTS products (" +
                        "id BIGINT AUTO_INCREMENT PRIMARY KEY," +
                        "name VARCHAR(255)," +
                        "description VARCHAR(255)," +
                        "price DOUBLE," +
                        "offers VARCHAR(500)," +
                        "image_path VARCHAR(500))"
        );
        
        try {
            jdbcTemplate.execute("ALTER TABLE products ADD COLUMN offers VARCHAR(500)");
        } catch (Exception e) {
            // Ignore if column already exists
        }
        try {
            jdbcTemplate.execute("ALTER TABLE products ADD COLUMN image_path VARCHAR(500)");
        } catch (Exception e) {
            // Ignore if column already exists
        }
    }

    private final RowMapper<ProductDTO> rowMapper = (rs, rowNum) -> new ProductDTO(
            rs.getLong("id"),
            rs.getString("name"),
            rs.getString("description"),
            rs.getDouble("price"),
            rs.getString("offers"),
            rs.getString("image_path")
    );

    @Override
    public ProductDTO save(ProductDTO product) {

        jdbcTemplate.update(
                "INSERT INTO products(name,description,price,offers,image_path) VALUES(?,?,?,?,?)",
                product.getName(),
                product.getDescription(),
                product.getPrice(),
                product.getOffers(),
                product.getImagePath()
        );

        Long id = jdbcTemplate.queryForObject("SELECT MAX(id) FROM products", Long.class);
        product.setId(id);

        return product;
    }

    @Override
    public List<ProductDTO> findAll() {
        return jdbcTemplate.query("SELECT * FROM products", rowMapper);
    }

    @Override
    public void deleteById(Long id) {
        jdbcTemplate.update("DELETE FROM products WHERE id = ?", id);
    }
}