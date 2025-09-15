<?php
    include("KetNoi.php");
    $p = new GiamDoc();

    if (isset($_REQUEST['maKeHoachSX'])) {
        $maKeHoachSX = $_REQUEST['maKeHoachSX'];
    }
 if (isset($_REQUEST['edit'])) {
        $maKeHoachSX = $_REQUEST['maKeHoachSX'];
    }
    if (isset($_REQUEST['delete'])) {
        $delete = $_REQUEST['delete'];
        
        $p->xoaDonMuaNVL($delete);

        header("Location: DonMuaNVL.php");
        exit();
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
    <link rel="stylesheet" href="./css/cssNVK.css">
    <title>Duyệt Phiếu xuất NVL</title>
    <style>
       .back{
  float: right;
  margin-top: 30px;
  margin-right: 8%;
  margin-bottom: 40px;
}

.back button{
  background-color: var(--button-color);
  padding: 14px 28px;
  border: none;
  cursor: pointer;
  color: var(--while-color);
  font-size: 1.6em;
  margin-bottom: 40px;
}
    </style>
</head>
<body> 
    <header>
         <?php
            include("header.php");
        ?>
    </header>
    <section>
        <div class="khung"> 
        <?php
	   if (isset($_REQUEST['maDonMuaNVL']))
			{
				$maDonMuaNVL = $_REQUEST['maDonMuaNVL'];
			}
				$p -> xuatCTDMNVL("select * from DonMuaNVL where maDonMuaNVL = '$maDonMuaNVL'");
			
			?>
            
        <div class="listproduct">
            <table>
                <thead>
                    <tr>
                        <th>Tên nguyên vật liệu</th>
                        <th>Số lượng</th>
                        <th>Đơn vị tính</th>
                    </tr>
                </thead>
                <tbody>
					<?php
					   if (isset($_REQUEST['maDonMuaNVL']))
							{
								$maDonMuaNVL = $_REQUEST['maDonMuaNVL'];
                                $tinhTrang = $p->KtraTinhTrangDMNVL($maDonMuaNVL);
							}
                            if ($tinhTrang == '' || $tinhTrang == 1){
                                $p->xuatLoKHSXNVL("SELECT 
                        DATE(ngayLap) as ngay,
                        nguyenvatlieu.tenNguyenVatLieu,
                        SUM(longuyenvatlieu.soLuong) as soLuong,
                        nguyenvatlieu.donViTinh
                    FROM  
                        DonMuaNVL
                        INNER JOIN longuyenvatlieu ON DonMuaNVL.maDonMuaNVL = longuyenvatlieu.maDonMuaNVL
                        INNER JOIN nguyenvatlieu ON nguyenvatlieu.maNguyenVatLieu = longuyenvatlieu.maNguyenVatLieu
                    WHERE 
                        DonMuaNVL.maDonMuaNVL = '$maDonMuaNVL'
                    GROUP BY 
                        ngay, nguyenvatlieu.tenNguyenVatLieu, nguyenvatlieu.donViTinh
                    ORDER BY 
                        ngay ASC");

                            } else{
                                $p->xuatLoDMNVLChua("SELECT ctdmnvl.soLuong, nguyenvatlieu.tenNguyenVatLieu,nguyenvatlieu.donViTinh
                                FROM  DonMuaNVL
                                INNER JOIN  ctdmnvl ON DonMuaNVL.maDonMuaNVL =  ctdmnvl.maDonMuaNVL
                                INNER JOIN nguyenvatlieu ON nguyenvatlieu.maNguyenVatLieu = ctdmnvl.maNguyenVatLieu
                                WHERE DonMuaNVL.maDonMuaNVL = '$maDonMuaNVL' ");
                            }
							
                    ?>
                    
                </tbody>
            </table>
        </div>
            
        <div class="back" >
		<a id="goBackButton">
               <button>Quay lại</button>
        </a>
    </div>
		<script>
    document.getElementById('goBackButton').setAttribute('href', 'javascript:history.go(-1)');
</script>
       </div> 
    </section>
   <?php
        include("footer.php");
        
?>

</body>
</html>
   
