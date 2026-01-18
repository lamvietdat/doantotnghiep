package WebProject.WebProject.repository;

import WebProject.WebProject.entity.Product;
import WebProject.WebProject.entity.ProductSize;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface ProductSizeRepository extends JpaRepository<ProductSize,Integer>{

    ProductSize findByProduct_IdAndSize_Id(Integer productId, Integer sizeId);

    @Query(value = "SELECT * FROM product_size ps " +
            "INNER JOIN product p ON p.id = ps.product_id " +
            "WHERE p.id = :productId " +
            "LIMIT 1", nativeQuery = true)
    ProductSize findExists(@Param("productId") Integer productId);

}
