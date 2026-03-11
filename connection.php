<?php
    $server = "localhost";
    $username = "rgamosa_wildrosefoundryadmin";
    $password = "iC2ik(6L.Rf_SyWx";
    $database = "rgamosa_wildrosefoundry";

    $connection = mysqli_connect($server, $username, $password, $database);
    if(!$connection){
        die(mysqli_connect_error());
    }
?>