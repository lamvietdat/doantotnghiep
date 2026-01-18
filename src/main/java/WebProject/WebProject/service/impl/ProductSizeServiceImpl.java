package WebProject.WebProject.service.impl;

import WebProject.WebProject.entity.Product;
import WebProject.WebProject.entity.ProductSize;
import WebProject.WebProject.repository.ProductRepository;
import WebProject.WebProject.repository.ProductSizeRepository;
import WebProject.WebProject.service.ProductService;
import WebProject.WebProject.service.ProductSizeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductSizeServiceImpl implements ProductSizeService {

	@Autowired
	ProductRepository productRepository;

	@Autowired
	ProductSizeRepository productSizeRepository;


	@Override
	public ProductSize save(ProductSize productSize) {
		return productSizeRepository.save(productSize);
	}

	@Override
	public ProductSize findTop1ByProductId(Integer id) {
		return productSizeRepository.findExists(id);
	}

	@Override
	public ProductSize findById(Integer id) {
		return productSizeRepository.findById(id).get();
	}
}
