<?php
    session_start();
    require("connection.php");

    // remove item from cart
    if (isset($_POST['remove'])) {
        $removeId = $_POST['remove'];

        if (!empty($_SESSION['products'])) {
            foreach ($_SESSION['products'] as $key => $item) {
                // compare var id if exists, else prod id 
                $compareId = !empty($item['variant_id']) ? $item['variant_id'] : $item['id'];

                if ($compareId == $removeId) {
                    unset($_SESSION['products'][$key]);
                    // re index array
                    $_SESSION['products'] = array_values($_SESSION['products']);
                    break;
                }
            }    
        }
    }

    // add item to cart
    if (isset($_POST['id'], $_POST['product_name'], $_POST['price'])) {
        $productId = $_POST['id'];
        $productName = $_POST['product_name'];
        $productPrice = $_POST['price'];

        // var field can be empty
        $varId = $_POST['variant_id'] ?? '';
        $varName = $_POST['variant_name'] ?? '';
        $varImage = $_POST['variant_image'] ?? '';

        // base prod info
        $product = [
            "id" => $productId,
            "name" => $productName,
            "price" => $productPrice,
            "variant_id" => $varId,
            "variant_name" => $varName,
        ];

        // fetch correct image
        if (!empty($varId)) {
            $query = "SELECT image AS img, image_alt AS alt FROM product_variants WHERE id = $varId";
        } else {
            $query = "SELECT image AS img, image_alt AS alt FROM products WHERE id = $productId";
        }
        $result = mysqli_query($connection, $query);
        $row = mysqli_fetch_assoc($result);
        $product['image'] = $row['img'] ?? '';
        $product['image_alt'] = $row['alt'] ?? '';


        // initialize cart if not exists
        if (!isset($_SESSION['products'])) {
            $_SESSION['products'] = array();
        }

        // check for duplicates
        $alreadyInCart = false;
        foreach ($_SESSION['products'] as $item) {
            $compareId = !empty($item['variant_id']) ? $item['variant_id'] : $item['id'];
            $newIdToCheck = !empty($product['variant_id']) ? $product['variant_id'] : $product['id'];

            if ($compareId == $newIdToCheck) {
                $alreadyInCart = true;
                break;
            }
        }

        // if not in cart add it
        if (!$alreadyInCart) {
            $_SESSION['products'][] = $product;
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
        <h2 class="pagetitle">Your Shopping Cart</h2>

        <div id="shoppingcart">
            <div id="itemsorder">
                <?php 
                    if (!empty($_SESSION['products'])) {
                        echo '<div class="cartitems">';
                        foreach ($_SESSION['products'] as $item) {
                            echo '<div class="cartitem">';

                            if (!empty($item['image'])) {
                                echo '<img src="images/products/' . $item['image'] . '" alt="' . $item['name'] . '" width="" height="">';
                            }

                            echo '<p class="itemname">' . $item['name'] . '</p>';
                            echo '<p class="itemprice">$' . $item['price'] . '</p>';

                            if (!empty($item['variant_name'])) {
                                echo '<p>Variant: ' . $item['variant_name'] . '</p>';
                            }
                            
                            echo '<form method="post">';
                            echo '<input type="hidden" name="remove" value="' . (!empty($item['variant_id']) ? $item['variant_id'] : $item['id']) . '">';
                            echo '<button type="submit">Remove</button>';
                            echo '</form>';

                            echo '</div>';
                            }
                            echo '</div>';
                        } else {
                            echo '<p>Your cart is empty.</p>';
                        }
                ?>
                <a href="products.php" class="allproducts">Shop More</a>
            </div>

            <div id="orderinfo">
                <?php include 'order.php'; ?>
            </div>
        </div>
    </main>

    <footer>
        <p>&copy; 2025 Ria Gamosa | All Rights Reserved</p>
    </footer>

</body>
</html>