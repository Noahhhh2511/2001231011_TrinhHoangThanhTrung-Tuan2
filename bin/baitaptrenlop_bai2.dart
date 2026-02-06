import 'dart:io';

// ===== LỚP CHA =====
abstract class MonHoc {
  String maMon;
  String tenMon;
  int soTinChi;

  MonHoc(this.maMon, this.tenMon, this.soTinChi);

  double tinhDTB();

  String xepLoai() {
    double dtb = tinhDTB();
    if (dtb >= 8.5) return 'A (4.0)';
    if (dtb >= 7.0) return 'B (3.0)';
    if (dtb >= 5.5) return 'C (2.0)';
    if (dtb >= 4.0) return 'D (1.0)';
    return 'F (0.0)';
  }

  void hienThi();
}

// ===== MÔN LÝ THUYẾT =====
class LyThuyet extends MonHoc {
  double tieuLuan;
  double cuoiKy;

  LyThuyet(
    String maMon,
    String tenMon,
    int soTinChi,
    this.tieuLuan,
    this.cuoiKy,
  ) : super(maMon, tenMon, soTinChi);

  @override
  double tinhDTB() {
    return tieuLuan * 0.3 + cuoiKy * 0.7;
  }

  @override
  void hienThi() {
    print(
      'LT | $maMon | $tenMon | TC: $soTinChi | DTB: ${tinhDTB()} | ${xepLoai()}',
    );
  }
}

// ===== MÔN THỰC HÀNH =====
class ThucHanh extends MonHoc {
  double d1, d2, d3;

  ThucHanh(String maMon, String tenMon, int soTinChi, this.d1, this.d2, this.d3)
    : super(maMon, tenMon, soTinChi);

  @override
  double tinhDTB() {
    return (d1 + d2 + d3) / 3;
  }

  @override
  void hienThi() {
    print(
      'TH | $maMon | $tenMon | TC: $soTinChi | DTB: ${tinhDTB()} | ${xepLoai()}',
    );
  }
}

// ===== MÔN ĐỒ ÁN =====
class DoAn extends MonHoc {
  double gvhd;
  double gvpb;

  DoAn(String maMon, String tenMon, int soTinChi, this.gvhd, this.gvpb)
    : super(maMon, tenMon, soTinChi);

  @override
  double tinhDTB() {
    return (gvhd + gvpb) / 2;
  }

  @override
  void hienThi() {
    print(
      'DA | $maMon | $tenMon | TC: $soTinChi | DTB: ${tinhDTB()} | ${xepLoai()}',
    );
  }
}

// ===== MAIN =====
void main() {
  List<MonHoc> ds = [];

  // Đọc file monhoc.txt
  File file = File('monhoc.txt');
  if (file.existsSync()) {
    for (var line in file.readAsLinesSync()) {
      var p = line.split('#');
      switch (p[0]) {
        case 'LT':
          ds.add(
            LyThuyet(
              p[1],
              p[2],
              int.parse(p[3]),
              double.parse(p[4]),
              double.parse(p[5]),
            ),
          );
          break;
        case 'TH':
          ds.add(
            ThucHanh(
              p[1],
              p[2],
              int.parse(p[3]),
              double.parse(p[4]),
              double.parse(p[5]),
              double.parse(p[6]),
            ),
          );
          break;
        case 'DA':
          ds.add(
            DoAn(
              p[1],
              p[2],
              int.parse(p[3]),
              double.parse(p[4]),
              double.parse(p[5]),
            ),
          );
          break;
      }
    }
  }

  // Xuất danh sách
  print('\n--- DANH SACH MON HOC ---');
  for (var m in ds) {
    m.hienThi();
  }

  // Kiểm tra có tăng dần theo tên không
  bool tangDan = true;
  for (int i = 0; i < ds.length - 1; i++) {
    if (ds[i].tenMon.compareTo(ds[i + 1].tenMon) > 0) {
      tangDan = false;
      break;
    }
  }
  if (tangDan) {
    print('\nDanh sach tang dan theo ten mon hoc');
  } else {
    print('\nDanh sach khong tang dan theo ten mon hoc');
  }

  // Sắp xếp theo số tín chỉ
  ds.sort((a, b) => a.soTinChi.compareTo(b.soTinChi));
  print('\n--- SAP XEP THEO SO TIN CHI ---');
  ds.forEach((m) => m.hienThi());

  // Môn có số tín chỉ cao nhất
  int maxTC = ds.map((e) => e.soTinChi).reduce((a, b) => a > b ? a : b);
  print('\n--- MON CO SO TIN CHI CAO NHAT ---');
  ds.where((m) => m.soTinChi == maxTC).forEach((m) => m.hienThi());

  // Tín chỉ trung bình
  double tbTC = ds.map((m) => m.soTinChi).reduce((a, b) => a + b) / ds.length;
  print('\nSo tin chi trung binh: $tbTC');

  // Tìm môn theo tên
  stdout.write('\nNhap ten mon can tim: ');
  String ten = stdin.readLineSync()!;
  var found = ds.where((m) => m.tenMon == ten).toList();

  if (found.isEmpty) {
    print('Khong tim thay mon hoc.');
  } else {
    print('Tim thay:');
    found.forEach((m) => m.hienThi());
  }
}
