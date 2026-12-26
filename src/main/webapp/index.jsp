
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ShopEasy - Online Shopping</title>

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
            background: #232f3e;
            color: white;
            padding: 18px 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        header h1 {
            color: #ff9900;
        }

        .search {
            padding: 10px;
            width: 280px;
            border: none;
            border-radius: 5px;
        }

        .cart-btn {
            background: #ff9900;
            color: #222;
            padding: 10px 18px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }

        .hero {
            background: linear-gradient(120deg, #1d3557, #457b9d);
            color: white;
            text-align: center;
            padding: 55px 20px;
        }

        .hero h2 {
            font-size: 35px;
            margin-bottom: 12px;
        }

        .container {
            padding: 30px 5%;
        }

        .filters {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 25px;
        }

        .filters button {
            padding: 10px 20px;
            border: none;
            background: #232f3e;
            color: white;
            border-radius: 5px;
            cursor: pointer;
        }

        .filters button:hover {
            background: #ff9900;
            color: black;
        }

        .products {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 22px;
        }

        .product {
            background: white;
            border-radius: 10px;
            padding: 15px;
            text-align: center;
            box-shadow: 0 3px 12px #00000015;
            transition: 0.3s;
        }

        .product:hover {
            transform: translateY(-5px);
        }

        .product img {
            width: 100%;
            height: 180px;
            object-fit: contain;
        }

        .product h3 {
            margin: 12px 0;
        }

        .price {
            color: #e63946;
            font-size: 20px;
            font-weight: bold;
            margin: 12px;
        }

        .product button {
            background: #ff9900;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }

        .cart-section {
            background: white;
            margin-top: 35px;
            padding: 25px;
            border-radius: 10px;
        }

        .cart-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            border-bottom: 1px solid #ddd;
            padding: 15px 0;
        }

        .cart-item button {
            padding: 5px 10px;
            cursor: pointer;
        }

        .total {
            text-align: right;
            margin-top: 20px;
            font-size: 22px;
            font-weight: bold;
        }

        .checkout {
            background: #198754;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 15px;
        }

        footer {
            background: #232f3e;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 40px;
        }

        @media(max-width: 600px) {
            header {
                justify-content: center;
            }

            .search {
                width: 100%;
            }

            .hero h2 {
                font-size: 26px;
            }
        }
    </style>
</head>

<body>

<header>
    <h1>ShopEasy</h1>

    <input
        type="text"
        class="search"
        id="search"
        placeholder="Search products..."
        oninput="displayProducts()"
    >

    <button class="cart-btn" onclick="showCart()">
        🛒 Cart (<span id="cartCount">0</span>)
    </button>
</header>

<section class="hero">
    <h2>Welcome to ShopEasy</h2>
    <p>Discover amazing products at the best prices!</p>
</section>

<div class="container">

    <h2 style="text-align:center;margin-bottom:20px;">
        Our Products
    </h2>

    <div class="filters">
        <button onclick="filterProducts('All')">All</button>
        <button onclick="filterProducts('Electronics')">Electronics</button>
        <button onclick="filterProducts('Fashion')">Fashion</button>
        <button onclick="filterProducts('Accessories')">Accessories</button>
    </div>

    <div class="products" id="productList"></div>

    <section class="cart-section" id="cartSection">
        <h2>Shopping Cart</h2>

        <div id="cartItems">
            <p>Your cart is empty.</p>
        </div>

        <div class="total">
            Total: ₹<span id="total">0</span>
        </div>

        <button class="checkout" onclick="checkout()">
            Proceed to Checkout
        </button>
    </section>

</div>

<footer>
    <p>© 2026 ShopEasy. All Rights Reserved.</p>
    <p>Contact: support@shopeasy.com</p>
</footer>

<script>

const products = [
    {
        id: 1,
        name: "Wireless Headphones",
        category: "Electronics",
        price: 1999,
        image: "https://placehold.co/300x200?text=Headphones"
    },
    {
        id: 2,
        name: "Smart Watch",
        category: "Electronics",
        price: 2499,
        image: "https://placehold.co/300x200?text=Smart+Watch"
    },
    {
        id: 3,
        name: "Men's T-Shirt",
        category: "Fashion",
        price: 599,
        image: "https://placehold.co/300x200?text=T-Shirt"
    },
    {
        id: 4,
        name: "Running Shoes",
        category: "Fashion",
        price: 1499,
        image: "https://placehold.co/300x200?text=Shoes"
    },
    {
        id: 5,
        name: "Sunglasses",
        category: "Accessories",
        price: 799,
        image: "https://placehold.co/300x200?text=Sunglasses"
    },
    {
        id: 6,
        name: "Leather Wallet",
        category: "Accessories",
        price: 499,
        image: "https://placehold.co/300x200?text=Wallet"
    }
];

let cart = [];
let currentCategory = "All";

function displayProducts() {
    const search = document.getElementById("search")
        .value.toLowerCase();

    const filtered = products.filter(product => {
        const matchesSearch =
            product.name.toLowerCase().includes(search);

        const matchesCategory =
            currentCategory === "All" ||
            product.category === currentCategory;

        return matchesSearch && matchesCategory;
    });

    const productList = document.getElementById("productList");

    productList.innerHTML = "";

    if (filtered.length === 0) {
        productList.innerHTML = "<p>No products found.</p>";
        return;
    }

    filtered.forEach(product => {
        productList.innerHTML += `
            <div class="product">
                <img src="${product.image}" alt="${product.name}">
                <h3>${product.name}</h3>
                <p>${product.category}</p>
                <div class="price">₹${product.price}</div>
                <button onclick="addToCart(${product.id})">
                    Add to Cart
                </button>
            </div>
        `;
    });
}

function filterProducts(category) {
    currentCategory = category;
    displayProducts();
}

function addToCart(id) {
    const product = products.find(p => p.id === id);

    const existing = cart.find(item => item.id === id);

    if (existing) {
        existing.quantity++;
    } else {
        cart.push({...product, quantity: 1});
    }

    updateCart();
}

function updateCart() {
    const cartItems = document.getElementById("cartItems");

    cartItems.innerHTML = "";

    let total = 0;
    let count = 0;

    if (cart.length === 0) {
        cartItems.innerHTML = "<p>Your cart is empty.</p>";
    }

    cart.forEach(item => {
        total += item.price * item.quantity;
        count += item.quantity;

        cartItems.innerHTML += `
            <div class="cart-item">
                <span>${item.name}</span>

                <span>
                    ₹${item.price} × ${item.quantity}
                </span>

                <div>
                    <button onclick="changeQuantity(${item.id}, -1)">−</button>
                    <button onclick="changeQuantity(${item.id}, 1)">+</button>
                    <button onclick="removeItem(${item.id})">Remove</button>
                </div>
            </div>
        `;
    });

    document.getElementById("total").textContent = total;
    document.getElementById("cartCount").textContent = count;
}

function changeQuantity(id, amount) {
    const item = cart.find(p => p.id === id);

    if (!item) return;

    item.quantity += amount;

    if (item.quantity <= 0) {
        removeItem(id);
    } else {
        updateCart();
    }
}

function removeItem(id) {
    cart = cart.filter(item => item.id !== id);
    updateCart();
}

function showCart() {
    document.getElementById("cartSection")
        .scrollIntoView({behavior: "smooth"});
}

function checkout() {
    if (cart.length === 0) {
        alert("Your cart is empty!");
        return;
    }

    alert(
        "Thank you for shopping with ShopEasy! " +
        "Your total is ₹" +
        document.getElementById("total").textContent
    );
}

displayProducts();
updateCart();

</script>

</body>
</html>
