<?php
    session_start();
    require("connection.php");

    $ordersuccess = false;

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $first = mysqli_real_escape_string($connection,$_POST['first']);
        $last = mysqli_real_escape_string($connection,$_POST['last']); 
        $phone = mysqli_real_escape_string($connection,$_POST['phone']); 
        $email = mysqli_real_escape_string($connection,$_POST['email']); 

        $query = "INSERT INTO orders (first,last,phone,email) VALUES ('$first', '$last', '$phone', '$email') ";

        if(mysqli_query($connection, $query)) {
            $ordersuccess = true;
            $orderid = mysqli_insert_id($connection);

            if (!empty($_SESSION['products'])) {
                foreach ($_SESSION['products'] as $product) {
                    $productid = $product['id'];

                    $variantid = !empty($product['variant_id']) ? $product['variant_id'] : "NULL";

                    $orderquery = "INSERT INTO orders_products (order_id, product_id, variant_id) VALUES ($orderid, $productid, " . ($variantid === "NULL" ? "NULL" : $variantid) . ")";

                    mysqli_query($connection, $orderquery);
                }
            }
            unset($_SESSION['products']);
        }
    }

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wild Rose Foundry - Shopping Cart | wildrosefoundry.com</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <?php include 'header.php'; ?>

    <main>
        <h2 class="pagetitle">Order Confirmed</h2>

        <div id="thankyou">
            <?php
                if($ordersuccess) {
                    // if data can be inserted
                    echo "<p> Thank you for your order, $first!<br> 
                    We have received your order and will let you know when it its ready for pickup. </p>";
                } else {
                    echo "<p> Sorry, order can't be completed. Please try again later. </p>";
                    echo mysqli_error($connection);
                }
            ?>
        </div>
    </main>

    <footer>
        <p>&copy; 2025 Ria Gamosa | All Rights Reserved</p>
    </footer>

</body>
</html>