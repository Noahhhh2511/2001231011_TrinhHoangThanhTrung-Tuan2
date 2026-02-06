import 'dart:io';

// ===== LỚP CHA =====
abstract class Phong {
  String maPhong;
  int soNguoi;
  int soDien;
  int soNuoc;

  Phong(this.maPhong, this.soNguoi, this.soDien, this.soNuoc);

  double tinhTienPhong();

  void hienThi();
}

// ===== PHÒNG LOẠI A =====
class PhongA extends Phong {
  int soNguoiThan;

  PhongA(String maPhong, int soNguoi, int soDien, int soNuoc, this.soNguoiThan)
    : super(maPhong, soNguoi, soDien, soNuoc);

  @override
  double tinhTienPhong() {
    return 1400.0 + 2 * soDien + 8 * soNuoc + 50 * soNguoiThan;
  }

  @override
  void hienThi() {
    print(
      'Phong A | Ma: $maPhong | Nguoi: $soNguoi | Dien: $soDien | Nuoc: $soNuoc | Nguoi than: $soNguoiThan | Tien: ${tinhTienPhong()}',
    );
  }
}

// ===== PHÒNG LOẠI B =====
class PhongB extends Phong {
  int giatUi;
  int soMay;

  PhongB(
    String maPhong,
    int soNguoi,
    int soDien,
    int soNuoc,
    this.giatUi,
    this.soMay,
  ) : super(maPhong, soNguoi, soDien, soNuoc);

  @override
  double tinhTienPhong() {
    return 2000 + 2 * soDien + 8 * soNuoc + giatUi * 5 + soMay * 100;
  }

  @override
  void hienThi() {
    print(
      'Phong B | Ma: $maPhong | Nguoi: $soNguoi | Dien: $soDien | Nuoc: $soNuoc | Giat ui: $giatUi | So may: $soMay | Tien: ${tinhTienPhong()}',
    );
  }
}

// ===== MAIN =====
void main() {
  List<Phong> danhSachPhong = [];

  // Đọc file phongthue.txt
  File file = File('phongthue.txt');
  List<String> lines = file.readAsLinesSync();

  for (var line in lines) {
    var parts = line.split('#');

    if (parts[0].startsWith('A')) {
      danhSachPhong.add(
        PhongA(
          parts[0],
          int.parse(parts[1]),
          int.parse(parts[2]),
          int.parse(parts[3]),
          int.parse(parts[4]),
        ),
      );
    } else if (parts[0].startsWith('B')) {
      danhSachPhong.add(
        PhongB(
          parts[0],
          int.parse(parts[1]),
          int.parse(parts[2]),
          int.parse(parts[3]),
          int.parse(parts[4]),
          int.parse(parts[5]),
        ),
      );
    }
  }

  // In danh sách phòng
  print('\n--- DANH SACH PHONG ---');
  for (var p in danhSachPhong) {
    p.hienThi();
  }

  // Phòng có số người > 2
  print('\n--- PHONG CO SO NGUOI > 2 ---');
  for (var p in danhSachPhong.where((p) => p.soNguoi > 2)) {
    p.hienThi();
  }

  // Tổng tiền phòng
  double tongTien = 0;
  for (var p in danhSachPhong) {
    tongTien += p.tinhTienPhong();
  }
  print('\nTong tien phong: $tongTien');

  // Sắp xếp giảm dần theo số điện
  danhSachPhong.sort((a, b) => b.soDien.compareTo(a.soDien));
  print('\n--- SAP XEP GIAM DAN THEO SO DIEN ---');
  for (var p in danhSachPhong) {
    p.hienThi();
  }

  // In phòng loại A
  print('\n--- DANH SACH PHONG LOAI A ---');
  for (var p in danhSachPhong.where((p) => p is PhongA)) {
    p.hienThi();
  }
}
