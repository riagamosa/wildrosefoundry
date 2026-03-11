<?php 
    require("connection.php");
    $id = $_GET['id'];
    $query = "SELECT 
    products.id AS product_id,
    products.name AS product_name,
    products.slug,
    products.price,
    products.description,
    products.image,
    products.image_alt,
    products.vendor_id,
    vendors.id AS vendor_id,
    vendors.name AS vendor_name,
    vendors.booth,
    categories.id AS categories_id,
    categories.name AS categories_name,
    product_categories.products_id,
    product_categories.categories_id
    FROM products
    JOIN vendors ON products.vendor_id = vendors.id
    JOIN product_categories ON products.id = product_categories.products_id
    JOIN categories ON categories.id = product_categories.categories_id
    WHERE products.id=$id";

    $sql = mysqli_query($connection,$query);
    $details = mysqli_fetch_assoc($sql);

    if(!$sql){
        mysqli_error($connection);
    }
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wild Rose Foundry - Product Detail | wildrosefoundry.com</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <?php include 'header.php'; ?>

    <main>
        <div id="maindetail">
            <div id="prodimage">
                <img id="mainimage" src="images/products/<?php echo $details['image']; ?>" alt="<?php echo $details['image_alt']; ?>" width="" height="">
            </div>

            <div id="proddetails">
                
                <h2 class="prodtitle"><?php echo $details['product_name']; ?></h2>

                <p class="prodslug"><?php echo $details['slug']; ?></p>

                <p class="prodprice">$ <?php echo $details['price']; ?></p>

                <div class="vendorinfo">
                    <p>by: <a href="vendordetail.php?id=<?php echo $details['vendor_id']; ?>"  class="vendorlink"><?php echo $details['vendor_name']; ?></a></p>
                    <p class="boothnumber">Booth no: <?php echo $details['booth']; ?></p>
                </div>
                
                <p class="proddes"><?php echo $details['description']; ?></p>

                <form method="POST" action="cart.php" id="addtocartform">
                    <input type="hidden" name="id" value="<?php echo $details['product_id']; ?>">
                    <input type="hidden" name="product_name" value="<?php echo $details['product_name']; ?>">
                    <input type="hidden" name="price" value="<?php echo $details['price']; ?>">

                    <input type="hidden" name="variant_id" id="variant_id" value="">
                    <input type="hidden" name="variant_name" id="variant_name" value="">
                    <input type="hidden" name="variant_image" id="variant_image" value="">

                    <button type="submit" class="addtocart">Add to Cart</button>
                </form>
            </div>
        </div>
        <div id="variants">
            <ul>
            <?php 
                $varquery = "SELECT 
                product_variants.id AS var_id, 
                product_variants.product_id, 
                product_variants.varname_id, 
                product_variants.varvalue_id, 
                product_variants.image, 
                product_variants.image_alt, 
                variant_name.id AS name_id, 
                variant_name.name AS name_name, 
                variant_value.id AS value_id, 
                variant_value.name AS value_name 
                FROM product_variants
                JOIN variant_name ON product_variants.varname_id = variant_name.id
                JOIN variant_value ON product_variants.varvalue_id = variant_value.id
                WHERE product_id=$id;";
                $varsql = mysqli_query($connection, $varquery);

                while($variant = mysqli_fetch_assoc($varsql)) {
            ?>
                <li>
                    <figure>  
                        <img class="varthumb" src="images/products/<?php echo $variant['image']; ?>" alt="<?php echo $variant['image_alt']; ?>" data-var-img="images/products/<?php echo $variant['image']; ?>" data-var-id="<?php echo $variant['var_id']; ?>" data-var-name="<?php echo $variant['value_name']; ?>">
                    
                        <figcaption><?php echo $variant['value_name'];?></figcaption>
                    </figure> 
                </li>
            <?php
                }
            ?>
            </ul>
        </div>


        <a href="products.php" class="allproducts">Back to All Products</a>


        <?php
            mysqli_close($connection);
        ?>
    </main>
    
    <footer>
        <p>&copy; 2025 Ria Gamosa | All Rights Reserved</p>
    </footer>
    
    <script src="script.js" defer></script>
</body>
</html>