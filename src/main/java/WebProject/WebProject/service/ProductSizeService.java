package WebProject.WebProject.service;

import WebProject.WebProject.entity.Product;
import WebProject.WebProject.entity.ProductSize;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

public interface ProductSizeService {
	ProductSize save(ProductSize productSize);
	ProductSize findTop1ByProductId(Integer id);
	ProductSize findById(Integer id);
}
