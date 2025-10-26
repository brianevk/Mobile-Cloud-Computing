const express = require('express');
const router = express.Router();
const ProductRepository = require('../Repository/filmRepository');

// Get all products
router.get('/', (req, res) => {
  ProductRepository.getAllProducts((err, results) => {
    if (err) {
      console.error('Error fetching products:', err.message);
      return res.status(500).send('Error fetching products');
    }
    res.json(results);
  });
});

// Get product by ID
router.get('/:id', (req, res) => {
  const productId = req.params.id;
  ProductRepository.getProductById(productId, (err, results) => {
    if (err) {
      console.error('Error fetching product:', err.message);
      return res.status(500).send('Error fetching product');
    }
    if (results.length === 0) return res.status(404).send('Product not found');
    res.json(results[0]);
  });
});

// Create a new product
router.post('/', (req, res) => {
  const product = req.body;
  ProductRepository.createProduct(product, (err, results) => {
    if (err) {
      console.error('Error creating product:', err.message);
      return res.status(500).send('Error creating product');
    }
    res.status(201).json({ id: results.insertId });
  });
});

// Update a product
router.put('/:id', (req, res) => {
  const productId = req.params.id;
  const product = req.body;
  ProductRepository.updateProduct(productId, product, (err, results) => {
    if (err) {
      console.error('Error updating product:', err.message);
      return res.status(500).send('Error updating product');
    }
    if (results.affectedRows === 0) return res.status(404).send('Product not found');
    res.json({ message: 'Product updated successfully' });
  });
});

// Delete a product
router.delete('/:id', (req, res) => {
  const productId = req.params.id;
  ProductRepository.deleteProduct(productId, (err, results) => {
    if (err) {
      console.error('Error deleting product:', err.message);
      return res.status(500).send('Error deleting product');
    }
    if (results.affectedRows === 0) return res.status(404).send('Product not found');
    res.json({ message: 'Product deleted successfully' });
  });
});

module.exports = router;
