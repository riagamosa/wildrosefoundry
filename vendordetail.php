<?php 
    require("connection.php");
    $id = $_GET['id'];
    $query = "SELECT 
    vendors.id AS vendor_id, 
    vendors.name AS vendor_name,
    vendors.email,
    vendors.instagram, 
    vendors.booth,
    vendors.bio,
    vendors.logo,
    products.id AS product_id,
    products.name AS product_name,
    products.price,
    products.image,
    products.image_alt
    FROM vendors
    JOIN products ON products.vendor_id = vendors.id
    WHERE vendors.id=$id";
    $sql = mysqli_query($connection, $query);
    $vendordetail = mysqli_fetch_assoc($sql);

    if(!$sql){
        mysqli_error($connection);
    }
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wild Rose Foundry - Vendor Detail | wildrosefoundry.com</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <?php include 'header.php'; ?>
    
    <main>
        <h2 class="pagetitle"><?php echo $vendordetail['vendor_name']; ?></h2>

        <div id=vendorbody>
            <div id="vendordetail">
                <img src="images/<?php echo $vendordetail['logo']; ?>" alt="vendor logo">
                <h3>Booth: <?php echo $vendordetail['booth']; ?></h3>
                <p><?php echo $vendordetail['bio']; ?></p>
                <p>Email: <?php echo $vendordetail['email']; ?></p>
                <p>Instagram: <?php echo $vendordetail['instagram']; ?></p>
                <a href="vendors.php">Back to Vendor list</a> 
            </div>

            <div class="venprodgrid">
                <h3>Products from <?php echo $vendordetail['vendor_name']; ?></h3>

                <?php
                    while($vendorproducts = mysqli_fetch_assoc($sql)) {
                ?>
                    <div class="venprodlist">
                        <figure>
                            <a href="productdetail.php?id=<?php echo $vendorproducts['product_id']; ?>">
                            <img src="images/products/<?php echo $vendorproducts['image']; ?>" alt="<?php echo $vendorproducts['image_alt']; ?>">
                            </a>
                            <figcaption><?php echo $vendorproducts['product_name']; ?></figcaption>
                            <figcaption>$<?php echo $vendorproducts['price']; ?></figcaption>
                        </figure>
                    </div>
                <?php
                    }
                ?>
            </div>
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