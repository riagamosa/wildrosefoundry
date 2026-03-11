<?php 
    require("connection.php");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wild Rose Foundry - Categories | wildrosefoundry.com</title>
    <link rel="stylesheet" href="styles.css">
    <script src="script.js"></script>
</head>
<body>
    <?php include 'header.php'; ?>

    <main>
        <h2 class="pagetitle">Categories</h2>

        <div id="categorylist">
            <?php 
                $query = "SELECT * FROM categories";
                $sql = mysqli_query($connection, $query);

                while($cat = mysqli_fetch_assoc($sql)) {
            ?>
                <div class="category">
                        <a href="categorieslist.php?id=<?php echo $cat['id']; ?>"><?php echo $cat['name']; ?></a>  
                </div>
            <?php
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