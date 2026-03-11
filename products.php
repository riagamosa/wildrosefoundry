<?php 
    require("connection.php");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wild Rose Foundry - Products | wildrosefoundry.com</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <?php include 'header.php'; ?>

    <main>
        <h2 class="pagetitle">Our Products</h2>

        <?php
            $countProducts = mysqli_query($connection, "SELECT COUNT(*) FROM products");
            $countArray = mysqli_fetch_assoc($countProducts);
            $totalProducts = $countArray['COUNT(*)'];

            $perPage = 24;
            $totalPages = ceil($totalProducts / $perPage);

            if(!isset($_GET['start'])) {
                $start = 0;
            } else {
                $start = ($_GET['start']);
            }
            
            $result = mysqli_query($connection, "SELECT * FROM products ORDER BY id ASC LIMIT $start, $perPage");
            // $row = mysqli_fetch_assoc($result);
        ?>

        <div id="productlist">
            <?php // loop starts
                while($product = mysqli_fetch_array($result)) {
            ?>
                <figure>
                    <a href="productdetail.php?id=<?php echo $product['id']; ?>">
                    <img src="images/products/<?php echo $product['image']; ?>" alt="<?php echo $product['image_alt']; ?>">
                    </a>
                    <figcaption><?php echo $product['name']; ?></figcaption>
                    <figcaption>$<?php echo $product['price']; ?></figcaption>
                </figure>
            <?php
                }
            ?>
        </div>

        <div class="pagination">
            <?php 
                //page nums
                for ($i = 0; $i < $totalPages; $i ++) {
                    echo '<a href="?start='.($i * $perPage).'">'. ($i + 1). '</a>';
                }

            ?>
        </div>

        <?php
            mysqli_close($connection);
        ?>
    </main>

    <footer>
        <p>&copy; 2025 Ria Gamosa | All Rights Reserved</p>
    </footer>

</body>
</html>