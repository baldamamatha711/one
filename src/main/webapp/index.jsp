
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MyShop - E-Commerce</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f6f9;
            color: #333;
        }

        header {
            background: #172554;
            color: white;
            padding: 20px 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header h1 {
            color: #facc15;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
        }

        .hero {
            background: linear-gradient(120deg, #2563eb, #172554);
            color: white;
            text-align: center;
            padding: 65px 20px;
        }

        .hero h2 {
            font-size: 36px;
            margin-bottom: 15px;
        }

        .container {
            padding: 40px 5%;
        }

        .container h2 {
            margin-bottom: 25px;
        }

        .products {
            display: grid;
            grid-template-columns:
                repeat(auto-fit, minmax(220px, 1fr));
            gap: 25px;
        }

        .product {
            background: white;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 3px 12px #00000015;
        }

        .product img {
            width: 100%;
            height: 180px;
            object-fit: contain;
        }

        .product h3 {
            margin: 15px 0;
        }

        .price {
            color: #2563eb;
            font-size: 20px;
            font-weight: bold;
            margin: 12px;
        }

        button {
            background: #2563eb;
            color: white;
            border: none;
            padding: 11px 18px;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background: #172554;
        }

        .cart {
            background: white;
            padding: 25px;
            margin-top: 35px;
            border-radius: 10px;
        }

        .cart-item {
            display: flex;
            justify-content: space-between;
            gap: 10px;
            padding: 12px 0;
            border-bottom: 1px solid #ddd;
        }

        .remove {
            background: #dc2626;
            padding: 6px 10px;
        }

        .total {
            font-size: 22px;
            font-weight: bold;
            margin-top: 20px;
        }

        footer {
            background: #172554;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 40px;
        }

        @media(max-width: 600px) {
            header {
                flex-direction: column;
                gap: 15px;
            }

            nav a {
                margin: 0 8px;
            }

            .hero h2 {
                font-size: 27px;
            }
        }
    </style>
</head>

<body>

    <header>
        <h1>MyShop</h1>

        <nav>
            <a href="#home">Home</a>
            <a href="#products">Products</a>
            <a href="#cart">Cart (<span id="cart-count">0</span>)</a>
        </nav>
    </header>

    <section class="hero" id="home">
        <h2>Welcome to MyShop</h2>
        <p>Best Products at Best Prices!</p>
    </section>

    <section class="container" id="products">

        <h2>Our Products</h2>

        <div class="products" id="product-list"></div>

    </section>

    <section class="container" id="cart">

        <div class="cart">

            <h2>Shopping Cart</h2>

            <div id="cart-items">
                Your cart is empty.
            </div>

            <div class="total">
                Total: ₹<span id="total">0</span>
            </div>

            <br>

            <button onclick="checkout()">
                Proceed to Checkout
            </button>

        </div>

    </section>

    <footer>
        <p>© 2026 MyShop. All Rights Reserved.</p>
    </footer>

    <script>

        const products = [
            {
                id: 1,
                name: "Laptop",
                price: 55000,
                image: "https://placehold.co/300x200?text=Laptop"
            },
            {
                id: 2,
                name: "Smartphone",
                price: 25000,
                image: "https://placehold.co/300x200?text=Phone"
            },
            {
                id: 3,
                name: "Headphones",
                price: 2000,
                image: "https://placehold.co/300x200?text=Headphones"
            },
            {
                id: 4,
                name: "Smart Watch",
                price: 3500,
                image: "https://placehold.co/300x200?text=Watch"
            }
        ];

        let cart = [];

        function displayProducts() {

            const productList =
                document.getElementById("product-list");

            productList.innerHTML = products.map(product => `
                <div class="product">

                    <img src="${product.image}"
                         alt="${product.name}">

                    <h3>${product.name}</h3>

                    <p class="price">
                        ₹${product.price.toLocaleString("en-IN")}
                    </p>

                    <button onclick="addToCart(${product.id})">
                        Add to Cart
                    </button>

                </div>
            `).join("");
        }

        function addToCart(id) {

            const product = products.find(p => p.id === id);

            const existing = cart.find(item => item.id === id);

            if (existing) {
                existing.quantity++;
            } else {
                cart.push({
                    ...product,
                    quantity: 1
                });
            }

            updateCart();
        }

        function removeFromCart(id) {

            cart = cart.filter(item => item.id !== id);

            updateCart();
        }

        function updateCart() {

            const cartItems =
                document.getElementById("cart-items");

            const cartCount =
                document.getElementById("cart-count");

            const totalElement =
                document.getElementById("total");

            cartCount.innerText = cart.reduce(
                (sum, item) => sum + item.quantity, 0
            );

            if (cart.length === 0) {
                cartItems.innerHTML = "Your cart is empty.";
            } else {

                cartItems.innerHTML = cart.map(item => `
                    <div class="cart-item">

                        <span>
                            ${item.name} x ${item.quantity}
                        </span>

                        <span>
                            ₹${(item.price * item.quantity)
                                .toLocaleString("en-IN")}
                        </span>

                        <button class="remove"
                            onclick="removeFromCart(${item.id})">
                            Remove
                        </button>

                    </div>
                `).join("");
            }

            const total = cart.reduce(
                (sum, item) =>
                    sum + item.price * item.quantity, 0
            );

            totalElement.innerText =
                total.toLocaleString("en-IN");
        }

        function checkout() {

            if (cart.length === 0) {
                alert("Your cart is empty!");
                return;
            }

            alert(
                "Order placed successfully! " +
                "Total amount: ₹" +
                cart.reduce(
                    (sum, item) =>
                        sum + item.price * item.quantity, 0
                ).toLocaleString("en-IN")
            );

            cart = [];
            updateCart();
        }

        displayProducts();

    </script>

</body>
</html>
