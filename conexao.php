<?php


$servidor = "localhost";
$dbusuario = "root";
$dbsenha = "";
$dbname = "godriver";

$con = mysqli_connect("localhost","root","","godriver");
if(!$con){
    die('Falha na conexão. '.mysqli_connect_error());
}
?>