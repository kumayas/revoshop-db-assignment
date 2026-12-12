from flask import jsonify
from app import app

products = [
    {"id": 1, "name": "Wireless Earbuds", "price": 350000},
    {"id": 2, "name": "Batik Shirt", "price": 275000},
    {"id": 3, "name": "Python Crash Course", "price": 185000},
]


@app.route("/products", methods=["GET"])
def get_products():
    return jsonify(products)


@app.route("/products/<int:product_id>", methods=["GET"])
def get_product(product_id):
    for product in products:
        if product["id"] == product_id:
            return jsonify(product)
    return jsonify({"error": "Product not found"}), 404