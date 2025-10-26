const db = require('./db');

const ProductRepository = {
  getAllProducts: (callback) => {
    const query = 'SELECT * FROM product';
    db.query(query, callback);
  },

  getProductById: (id, callback) => {
    const query = 'SELECT * FROM product WHERE id = ?';
    db.query(query, [id], callback);
  },

  createProduct: (product, callback) => {
    const query = `INSERT INTO product (name, price, quantity, description, image, banner, tahun_terbit, durasi_film) 
                   VALUES (?, ?, ?, ?, ?, ?, ?, ?)`;
    db.query(query, [
      product.name,
      product.price,
      product.quantity,
      product.description,
      product.image,
      product.banner,
      product.tahun_terbit,
      product.durasi_film,
    ], callback);
  },

  updateProduct: (id, product, callback) => {
    const query = `UPDATE product SET name = ?, price = ?, quantity = ?, description = ?, 
                   image = ?, banner = ?, tahun_terbit = ?, durasi_film = ? WHERE id = ?`;
    db.query(query, [
      product.name,
      product.price,
      product.quantity,
      product.description,
      product.image,
      product.banner,
      product.tahun_terbit,
      product.durasi_film,
      id,
    ], callback);
  },

  deleteProduct: (id, callback) => {
    const query = 'DELETE FROM product WHERE id = ?';
    db.query(query, [id], callback);
  }
};

module.exports = ProductRepository;
