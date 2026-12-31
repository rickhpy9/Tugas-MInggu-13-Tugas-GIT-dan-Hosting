<?php
//memulai session atau melanjutkan session yang sudah ada
session_start();

//menyertakan code dari file koneksi
include "koneksi.php";

//check jika sudah ada user yang login arahkan ke halaman admin
if (isset($_SESSION['username'])) {
    header("location:admin.php");
    exit;
}

$error = "";

//check apakah ada request dengan method POST yang dilakukan
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // ambil nilai input
    $userInput = trim($_POST['user']);
    $passInput = trim($_POST['pass']);

    if ($userInput == "") {
        $error = "Username tidak boleh kosong!";
    } elseif ($passInput == "") {
        $error = "Password tidak boleh kosong!";
    } else {
        $username = $userInput;
        $password = md5($passInput); // enkripsi md5 sesuai database

        //prepared statement
        $stmt = $conn->prepare("SELECT * FROM user WHERE username=? AND password=?");
        $stmt->bind_param("ss", $username, $password);
        $stmt->execute();

        $hasil = $stmt->get_result();
        $row = $hasil->fetch_array(MYSQLI_ASSOC);

        //check apakah ada baris hasil data user yang cocok
        if (!empty($row)) {
            $_SESSION['username'] = $username;
            header("location:admin.php");
            exit;
        } else {
            $error = "Username atau password salah!";
        }
    }
}
?>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>My Daily Journal</title>
    <link rel="icon" href="img/logo.png" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.2/font/bootstrap-icons.min.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>

<body class="bg-danger-subtle">

    <div class="container mt-5 pt-5">
        <div class="row">
            <div class="col-12 col-sm-8 col-md-6 m-auto">
                <div class="card border-0 shadow rounded-5">
                    <div class="card-body">
                        <div class="text-center mb-3">
                            <i class="bi bi-person-circle h1 display-4"></i>
                            <p>Welcome To My Daily Journal</p>
                            <hr />
                        </div>

                        <?php if ($error != "") : ?>
                            <div class="alert alert-danger text-center rounded-4 py-2" role="alert">
                                <i class="bi bi-exclamation-triangle-fill"></i> <?= $error ?>
                            </div>
                        <?php endif; ?>

                        <form action="" method="post" id="loginForm">
                            <input
                                type="text"
                                id="user"
                                name="user"
                                class="form-control my-4 py-2 rounded-4"
                                placeholder="Username"
                            />

                            <input
                                type="password"
                                name="pass"
                                id="pass"
                                class="form-control my-4 py-2 rounded-4"
                                placeholder="Password"
                            />
                            <div class="text-center my-3 d-grid">
                                <button class="btn btn-danger rounded-4">Login</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.getElementById("loginForm").addEventListener("submit", function(event) {
            const user = document.getElementById("user").value.trim();
            const pass = document.getElementById("pass").value.trim();

            if (user === "") {
                alert("Username tidak boleh kosong!");
                event.preventDefault();
                return;
            }

            if (pass === "") {
                alert("Password tidak boleh kosong!");
                event.preventDefault();
                return;
            }
        });
    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>