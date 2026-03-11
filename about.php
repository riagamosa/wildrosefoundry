<?php 
    require("connection.php");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wild Rose Foundry - About Us | wildrosefoundry.com</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <?php include 'header.php'; ?>

    <main>
        <h2 class="pagetitle">About Us</h2>

        <div id="about">
            <div>
                <img src="images/interior.avif" alt="interior view of Wild Rose Foundry market with vendors and customers">
            </div>
            <div>
                <p>Nestled in the heart of Alberta, Wild Rose Foundry is a modern artisan collective celebrating the creativity and craftsmanship of local makers.</p>
                
                <p>Every weekend, its converted warehouse space buzzes with energy — filled with pottery, jewelry, textiles, candles, and small-batch foods crafted by independent vendors from across the province.</p> 
                
                <p>Shoppers come for the quality and stay for the sense of community, discovering new makers every visit. The foundry has one location in Diamond Valley right now, but hopes to expand to multiple locations across the province by 2028.</p>

                <a href="vendors.php" class="allvendors">View Vendors</a> 
                <a href="products.php" class="allproducts">Shop All Products</a> 
            </div>
        </div>
    </main>
    
    <footer>
        <p>&copy; 2025 Ria Gamosa | All Rights Reserved</p>
    </footer>
</body>
</html>