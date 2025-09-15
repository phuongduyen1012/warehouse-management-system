<?php
    include("KetNoi.php");
    $p = new GiamDoc();
if (isset($_REQUEST['maDonMuaNVL'])) {
    $maDonMuaNVL = $_REQUEST['maDonMuaNVL'];
    $row = $p->updateDMNVL($maDonMuaNVL);
    if ($row) {
        $maDonMuaNVL = $row['maDonMuaNVL'];
        $tenDonMuaNVL = $row['tenDonMuaNVL'];
        $ngayLap = $row['ngayLap'];
        $tenNCC = $row['tenNCC'];
        $sdtNCC = $row['sdtNCC'];
        $tenNguyenVatLieu=$row['tenNguyenVatLieu'];
        $soLuongNVL=$row['soLuongTonnvl'];
        $soLuong=$row['soLuong'];
    }
}
// Sử dụng phương thức POST để cập nhật dữ liệu
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    if (isset($_POST['Submit'])) {
        $maDonMuaNVL = $_POST['maDonMuaNVL'];
        $tenDonMuaNVL = $_POST['tenDonMuaNVL'];
        $ngayLap = $_POST['ngayLap'];
        $tenNCC = $_POST['tenNCC'];
        $sdtNCC = $_POST['sdtNCC'];
        $p->InsertUpdate( "UPDATE donmuanvl
        SET 
            tenNCC = '$tenNCC',
            sdtNCC = '$sdtNCC'
        WHERE maDonMuaNVL = '$maDonMuaNVL'");
    $updated = false;
     for ($i = 0; $i < count($_POST['maCTDMNVL']); $i++) {
            $currentMaCTDMNVL = $_POST['maCTDMNVL'][$i];
            $soLuong = $_POST['soLuong'][$i];
     
            // // Cập nhật số lượng trong bảng ctkhsxnvl
            if ($p->InsertUpdate("UPDATE ctdmnvl
                SET soLuong = '$soLuong'
                WHERE maDonMuaNVL = '$maDonMuaNVL'")) {
            } else {
                echo "<script>alert('Cập nhật không thành công');</script>";
            }
        }
    
        echo "<script>alert('Cập nhật thành công');</script>";
        header('Content-Type: text/html; charset=utf-8');
        echo header("refresh:0;url='DonMuaNVL.php'");
        exit();
    }
    
}

?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="./css/styles.css">
    <link rel="stylesheet" href="./css/ThemKeHoachSX.css">
    <title>Sửa KHSX</title>

</head>
    <style>
    .label-input-group {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin: 10px;
}

.label-input-group label {
    flex: 1;
    margin-right: 10px; /* Khoảng cách giữa label và input */
}

    </style>
<script>
    function validateForm() {
   
    var soLuongNguyenVatLieuInput = document.querySelector("input[name='soluong']");
    var soLuongNguyenVatLieu = parseFloat(soLuongNguyenVatLieuInput.value);
    if (isNaN(soLuongNguyenVatLieu) || soLuongNguyenVatLieu <= 0) {
        alert("Số lượng nguyên vật liệu không được để trống.");
        return false;
    }  
        return true;
    }


</script>
<body> 
    <header>
         <?php
            include("header.php");
        ?>
    </header>
    <section>
        <div class="khung"> 
    <h1>SỬA SẢN PHẨM</h1>
        <div class="container">
    <form action="#" method="post" enctype="multipart/form-data">
    <div class="noidung">
     <div class="label-input-group">
    <label for="maDonMuaNVL">Mã đơn mua NVL:</label>
    <input type="text" name="maDonMuaNVL" readonly value="<?php echo $maDonMuaNVL ?>">
</div>

<div class="label-input-group">
    <label for="tenDonMuaNVL">Tên đơn mua NVL:</label>
    <input type="text" name="tenDonMuaNVL" disabled value="<?php echo $tenDonMuaNVL ?>">
</div>

<div class="label-input-group">
    <label for="ngayLap">Ngày lập:</label>
    <input type="date" name="ngayLap" disabled  value="<?php echo $ngayLap ?>">
</div>

<div class="label-input-group">
    <label for="tenNCC">Nhà cung cấp:</label>
    <input type="text" name="tenNCC"  value="<?php echo $tenNCC ?>">
</div>

<div class="label-input-group">
    <label for="sdtNCC">Số điện thoại:</label>
    <input type="number" name="sdtNCC" value="<?php echo $sdtNCC ?>">
</div>

     <br> 
</div>   
        <div class="listproduct">
            <table>
                <thead>
                    <tr>
                        <th>Tên sản phẩm</th>
                        <th>Số lượng</th>
                        <th>Đơn vị tính</th>
                    </tr>
                </thead>
                <tbody>
                <h1 style="text-align: center">Danh Sách Nguyên vật liệu</h1>
					<?php
					   if (isset($_REQUEST['maDonMuaNVL']))
							{
								$maDonMuaNVL = $_REQUEST['maDonMuaNVL'];
							
                                $p->xuatDMNVL("SELECT ctdmnvl.soLuong, nguyenvatlieu.tenNguyenVatLieu,nguyenvatlieu.donViTinh
                                FROM  DonMuaNVL
                                INNER JOIN  ctdmnvl ON DonMuaNVL.maDonMuaNVL =  ctdmnvl.maDonMuaNVL
                                INNER JOIN nguyenvatlieu ON nguyenvatlieu.maNguyenVatLieu = ctdmnvl.maNguyenVatLieu
                                WHERE DonMuaNVL.maDonMuaNVL = '$maDonMuaNVL'
                            ");
                       }
                    ?>
                    
                </tbody>

            </table>
        </div>
            <div class="btn">
            <input type="reset" value="Hủy" class="btn-reset">
            <input type="submit" name="Submit" value="Cập nhật"class="btn-submit">
                   
        </div>
       </div> 
      </form>       
    </section>
   <?php
        include("footer.php");
        
?>

</body>
</html>
   
