
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ShopEase - Online Shopping</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f4f4;
        }

        header {
            background: #222;
            color: white;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        header h1 {
            color: #ff9800;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin: 10px;
        }

        .hero {
            background: linear-gradient(120deg, #222, #555);
            color: white;
            text-align: center;
            padding: 65px 20px;
        }

        .hero h2 {
            font-size: 36px;
            margin-bottom: 15px;
        }

        .hero button {
            background: #ff9800;
            border: none;
            padding: 12px 25px;
            margin-top: 20px;
            cursor: pointer;
            font-size: 16px;
            border-radius: 5px;
        }

        .container {
            padding: 40px 7%;
        }

        .search {
            width: 100%;
            padding: 13px;
            margin-bottom: 30px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .products {
            display: grid;
            grid-template-columns:
                repeat(auto-fit, minmax(220px, 1fr));
            gap: 25px;
        }

        .product {
            background: white;
            padding: 15px;
            text-align: center;
            border-radius: 10px;
            box-shadow: 0 2px 8px #ddd;
        }

        .product img {
            width: 100%;
            height: 190px;
            object-fit: contain;
        }

        .product h3 {
            margin: 15px 0 10px;
        }

        .price {
            color: #e67e22;
            font-size: 20px;
            font-weight: bold;
            margin: 10px;
        }

        button {
            cursor: pointer;
        }

        .add-btn {
            background: #222;
            color: white;
            border: none;
            padding: 11px 20px;
            border-radius: 5px;
        }

        .add-btn:hover {
            background: #ff9800;
        }

        .cart {
            background: white;
            margin-top: 35px;
            padding: 25px;
            border-radius: 10px;
        }

        .cart-item {
            display: flex;
            justify-content: space-between;
            gap: 10px;
            padding: 12px 0;
            border-bottom: 1px solid #ddd;
        }

        .cart button {
            padding: 5px 10px;
        }

        .checkout {
            background: #ff9800;
            border: none;
            padding: 12px 25px;
            margin-top: 15px;
            border-radius: 5px;
            font-size: 16px;
        }

        footer {
            background: #222;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 40px;
        }

        @media(max-width: 600px) {
            header {
                flex-direction: column;
            }

            .hero h2 {
                font-size: 26px;
            }
        }
    </style>
</head>

<body>

    <!-- Header -->
    <header>
        <h1>ShopEase</h1>

        <nav>
            <a href="#">Home</a>
            <a href="#products">Products</a>
            <a href="#cart">Cart 🛒 (<span id="cart-count">0</span>)</a>
        </nav>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <h2>Welcome to ShopEase</h2>
        <p>Discover amazing products at the best prices!</p>
        <button onclick="scrollToProducts()">
            Shop Now
        </button>
    </section>

    <!-- Products Section -->
    <section class="container" id="products">

        <h2>Our Products</h2>
        <br>

        <input
            type="text"
            class="search"
            id="search"
            placeholder="Search products..."
            oninput="searchProducts()"
        >

        <div class="products" id="product-list">

            <div class="product" data-name="Laptop">
                <img src="https://placehold.co/300x200?text=Laptop"
                     alt="Laptop">
                <h3>Laptop</h3>
                <p>High performance laptop</p>
                <div class="price">₹50,000</div>
                <button class="add-btn"
                    onclick="addToCart('Laptop',50000)">
                    Add to Cart
                </button>
            </div>

            <div class="product" data-name="Smartphone">
                <img src="https://placehold.co/300x200?text=Phone"
                     alt="Smartphone">
                <h3>Smartphone</h3>
                <p>Latest Android smartphone</p>
                <div class="price">₹20,000</div>
                <button class="add-btn"
                    onclick="addToCart('Smartphone',20000)">
                    Add to Cart
                </button>
            </div>

            <div class="product" data-name="Headphones">
                <img src="https://placehold.co/300x200?text=Headphones"
                     alt="Headphones">
                <h3>Headphones</h3>
                <p>Wireless headphones</p>
                <div class="price">₹2,000</div>
                <button class="add-btn"
                    onclick="addToCart('Headphones',2000)">
                    Add to Cart
                </button>
            </div>

            <div class="product" data-name="Smart Watch">
                <img src="https://placehold.co/300x200?text=Watch"
                     alt="Smart Watch">
                <h3>Smart Watch</h3>
                <p>Stylish smart watch</p>
                <div class="price">₹3,000</div>
                <button class="add-btn"
                    onclick="addToCart('Smart Watch',3000)">
                    Add to Cart
                </button>
            </div>

        </div>
    </section>

    <!-- Shopping Cart -->
    <section class="container" id="cart">

        <div class="cart">
            <h2>Shopping Cart 🛒</h2>
            <br>

            <div id="cart-items">
                Your cart is empty.
            </div>

            <br>
            <h3>Total: ₹<span id="total">0</span></h3>

            <button class="checkout" onclick="checkout()">
                Proceed to Checkout
            </button>
        </div>

    </section>

    <!-- Footer -->
    <footer>
        <p>© 2026 ShopEase. All Rights Reserved.</p>
        <p>Online Shopping Made Easy!</p>
    </footer>

    <script>

        let cart = [];

        // Add product to cart
        function addToCart(name, price) {

            let existing = cart.find(item => item.name === name);

            if (existing) {
                existing.quantity++;
            } else {
                cart.push({
                    name: name,
                    price: price,
                    quantity: 1
                });
            }

            updateCart();
        }

        // Update shopping cart
        function updateCart() {

            let cartItems = document.getElementById("cart-items");
            let total = 0;
            let count = 0;

            cartItems.innerHTML = "";

            if (cart.length === 0) {
                cartItems.innerHTML = "Your cart is empty.";
            }

            cart.forEach((item, index) => {

                total += item.price * item.quantity;
                count += item.quantity;

                cartItems.innerHTML += `
                    <div class="cart-item">
                        <span>
                            ${item.name} - ₹${item.price}
                            x ${item.quantity}
                        </span>

                        <span>
                            <button onclick="changeQuantity(${index},1)">+</button>
                            <button onclick="changeQuantity(${index},-1)">-</button>
                            <button onclick="removeItem(${index})">Remove</button>
                        </span>
                    </div>
                `;
            });

            document.getElementById("total").innerText =
                total.toLocaleString("en-IN");

            document.getElementById("cart-count").innerText = count;
        }

        // Change product quantity
        function changeQuantity(index, amount) {

            cart[index].quantity += amount;

            if (cart[index].quantity <= 0) {
                cart.splice(index, 1);
            }

            updateCart();
        }

        // Remove product
        function removeItem(index) {

            cart.splice(index, 1);
            updateCart();
        }

        // Search products
        function searchProducts() {

            let search = document
                .getElementById("search")
                .value.toLowerCase();

            let products = document.querySelectorAll(".product");

            products.forEach(product => {

                let name = product.dataset.name.toLowerCase();

                product.style.display =
                    name.includes(search) ? "block" : "none";
            });
        }

        // Scroll to products
        function scrollToProducts() {

            document.getElementById("products")
                .scrollIntoView({behavior: "smooth"});
        }

        // Checkout
        function checkout() {

            if (cart.length === 0) {
                alert("Your shopping cart is empty!");
                return;
            }

            let total = cart.reduce(
                (sum, item) => sum + item.price * item.quantity,
                0
            );

            alert(
                "Thank you for shopping!\n" +
                "Your total amount is ₹" +
                total.toLocaleString("en-IN")
            );

            cart = [];
            updateCart();
        }

    </script>

</body>
</html>
