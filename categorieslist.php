<?php
    require("connection.php");
    $id = $_GET['id'];
    $query = "SELECT 
    products.id AS product_id,
    products.name AS product_name,
    products.price,
    products.image,
    products.image_alt,
    categories.id AS categories_id,
    categories.name AS categories_name,
    categories.description,
    product_categories.products_id,
    product_categories.categories_id
    FROM products
    JOIN product_categories ON products.id = product_categories.products_id
    JOIN categories ON categories.id = product_categories.categories_id
    WHERE categories.id=$id";
    $sql = mysqli_query($connection, $query);
    $catinfo = mysqli_fetch_assoc($sql);

    if(!$sql){
        mysqli_error($connection);
    }
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wild Rose Foundry - <?php echo $catinfo['categories_name'] ?> | wildrosefoundry.com</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <?php include 'header.php'; ?>

    <main>
        <h2 class="pagetitle"><?php echo $catinfo['categories_name']; ?></h2>
        <p class="catdesc"><?php echo $catinfo['description']; ?></p>

        <div class="catlistgrid">
            <?php 
                while($catlist = mysqli_fetch_assoc($sql)) {
            ?>
                <div class="catprodlist">
                    <figure>
                        <a href="productdetail.php?id=<?php echo $catlist['product_id']; ?>">
                        <img src="images/products/<?php echo $catlist['image']; ?>" alt="<?php echo $catlist['image_alt']; ?>">
                        </a>
                        <figcaption><?php echo $catlist['product_name']; ?></figcaption>
                        <figcaption>$<?php echo $catlist['price']; ?></figcaption>
                    </figure>
                </div>
            <?php
                }
            ?>
        </div>

        <a href="categories.php" class="allcategories">Back to Categories List</a>

        <?php
            mysqli_close($connection);
        ?>
    </main>
    
    <footer>
        <p>&copy; 2025 Ria Gamosa | All Rights Reserved</p>
    </footer>
</body>
</html>