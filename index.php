<?php 
    require("connection.php");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wild Rose Foundry | wildrosefoundry.com</title>
    <link rel="stylesheet" href="styles.css">
    
</head>
<body>
    <?php include 'header.php'; ?>

    <main>
        <section id="hero">
            <div class="herocontent">
                <h2 class="pagetitle">Welcome!</h2>
                <p>Discover handmade products from Alberta's finest artisans.</p>
                <a href="products.php" class="allproducts">Shop Now</a>
            </div>
        </section>

        <section id="featprod">
        <h3 class="pagetitle">Our Featured Products:</h3> 
        <div id="container">
            <ul id="carousel">
                <?php

                $query =  "SELECT * FROM products WHERE feature = 1";
                $sql = mysqli_query($connection, $query);

                while($feature = mysqli_fetch_assoc($sql)) {
                ?>
                <li>
                    <a href="productdetail.php?id=<?php echo $feature['id']; ?>">
                        <img src="images/products/<?php echo $feature['image']; ?>" alt="<?php echo $feature['image_alt']; ?>" width="1024" height="1024">
                    </a>
                </li>
                <?php
                    }
                ?> 
            </ul>
        </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2025 Ria Gamosa | All Rights Reserved</p>
    </footer>

    <script src="script.js"></script>

    <?php
        mysqli_close($connection);
    ?>
</body>
</html>