<?php
// Include the database connection file
include 'conn.php';

// Check if 'edit_id' is passed in the URL
if (isset($_GET['edit_id']) && is_numeric($_GET['edit_id'])) {
    $edit_id = $_GET['edit_id'];

    // Query to fetch the donor's data based on 'edit_id'
    $sql = "SELECT * FROM donor_details WHERE donor_id = '$edit_id'";
    $result = mysqli_query($conn, $sql);

    if (mysqli_num_rows($result) > 0) {
        // Fetch the donor details
        $row = mysqli_fetch_assoc($result);
    } else {
        echo "Donor not found.";
        exit;
    }
} else {
    echo "Error: 'edit_id' parameter is missing or invalid!";
    exit;
}

// Process the form data when the form is submitted
if (isset($_POST['update'])) {
    $donor_name = $_POST['donor_name'];
    $blood_group = $_POST['blood_group'];
    $donor_number = $_POST['donor_number'];
    $donor_gender = $_POST['donor_gender'];
    $donor_age = $_POST['donor_age'];
    $donor_address = $_POST['donor_address'];

    // Update the donor's details in the database
    $update_sql = "UPDATE donor_details SET 
                   donor_name = '$donor_name',
                   donor_blood = '$blood_group',
                   donor_number = '$donor_number',
                   donor_gender = '$donor_gender',
                   donor_age = '$donor_age',
                   donor_address = '$donor_address'
                   WHERE donor_id = '$edit_id'";

    if (mysqli_query($conn, $update_sql)) {
        header('Location: home.php'); // Redirect to home page after successful update
        exit;
    } else {
        echo "Error: " . mysqli_error($conn);
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Donor</title>
    <link rel="stylesheet" href="Style/bootstrap.min.css">
</head>
<body>

<?php
$active = 'edit_donor';
include('head.php');
?>

<div class="container mt-5">
    <h2>Edit Donor Details</h2>
    <form method="POST" action="">
        <div class="form-group">
            <label for="donor_name">Donor Name:</label>
            <input type="text" class="form-control" id="donor_name" name="donor_name" value="<?php echo $row['donor_name']; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="blood_group">Blood Group:</label>
            <select class="form-control" id="blood_group" name="blood_group" required>
                <option value="A+" <?php if($row['donor_blood'] == 'A+') echo 'selected'; ?>>A+</option>
                <option value="A-" <?php if($row['donor_blood'] == 'A-') echo 'selected'; ?>>A-</option>
                <option value="B+" <?php if($row['donor_blood'] == 'B+') echo 'selected'; ?>>B+</option>
                <option value="B-" <?php if($row['donor_blood'] == 'B-') echo 'selected'; ?>>B-</option>
                <option value="O+" <?php if($row['donor_blood'] == 'O+') echo 'selected'; ?>>O+</option>
                <option value="O-" <?php if($row['donor_blood'] == 'O-') echo 'selected'; ?>>O-</option>
                <option value="AB+" <?php if($row['donor_blood'] == 'AB+') echo 'selected'; ?>>AB+</option>
                <option value="AB-" <?php if($row['donor_blood'] == 'AB-') echo 'selected'; ?>>AB-</option>
            </select>
        </div>

        <div class="form-group">
            <label for="donor_number">Mobile Number:</label>
            <input type="text" class="form-control" id="donor_number" name="donor_number" value="<?php echo $row['donor_number']; ?>" required>
        </div>

        <div class="form-group">
            <label for="donor_gender">Gender:</label>
            <select class="form-control" id="donor_gender" name="donor_gender" required>
                <option value="Male" <?php if($row['donor_gender'] == 'Male') echo 'selected'; ?>>Male</option>
                <option value="Female" <?php if($row['donor_gender'] == 'Female') echo 'selected'; ?>>Female</option>
            </select>
        </div>

        <div class="form-group">
            <label for="donor_age">Age:</label>
            <input type="number" class="form-control" id="donor_age" name="donor_age" value="<?php echo $row['donor_age']; ?>" required>
        </div>

        <div class="form-group">
            <label for="donor_address">Address:</label>
            <textarea class="form-control" id="donor_address" name="donor_address" rows="4" required><?php echo $row['donor_address']; ?></textarea>
        </div>

        <button type="submit" name="update" class="btn btn-success">Update Donor</button>
    </form>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
