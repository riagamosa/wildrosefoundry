<?php 
    require("connection.php");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wild Rose Foundry - Vendors | wildrosefoundry.com</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <?php include 'header.php'; ?>

    <main>
        <h2 class="pagetitle">Our Vendors</h2>

        <div id="vendorlist">
            <?php // base query
                $query = "SELECT * FROM vendors";
                $sql = mysqli_query($connection, $query);
            
                // loop start
                while($vendor = mysqli_fetch_assoc($sql)) {
            ?>
                <div class="vendorcard">               
                    <a href="vendordetail.php?id=<?php echo $vendor['id']; ?>">
                        <img src="images/<?php echo $vendor['logo']; ?>" alt="vendor logo">
                    </a>
                    <h3><?php echo $vendor['name']; ?></h3>
                </div>
            <?php // loop ends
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