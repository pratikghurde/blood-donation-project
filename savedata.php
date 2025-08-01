<?php
include 'conn.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $fullname = $_POST['fullname'];
    $mobileno = $_POST['mobileno'];
    $emailid = $_POST['emailid'];
    $age = $_POST['age'];
    $gender = $_POST['gender'];
    $blood = $_POST['blood'];
    $address = $_POST['address'];

    // Server-side age validation
    if ($age < 18) {
        echo "<script>alert('Age must be 18 or above to donate blood.'); window.location.href='donate_blood.php';</script>";
        exit;
    }

    // Insert data into the database
    $sql = "INSERT INTO donor_details (donor_name, donor_number, donor_email, donor_age, donor_gender, donor_blood, donor_address) 
            VALUES ('$fullname', '$mobileno', '$emailid', '$age', '$gender', '$blood', '$address')";

    if (mysqli_query($conn, $sql)) {
        echo "<script>alert('Data submitted successfully!'); window.location.href='donate_blood.php';</script>";
    } else {
        echo "Error: " . $sql . "<br>" . mysqli_error($conn);
    }

    mysqli_close($conn);
}
?>
