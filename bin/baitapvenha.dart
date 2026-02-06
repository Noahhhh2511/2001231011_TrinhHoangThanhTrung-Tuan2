import 'dart:io';

// ===== LỚP CHA =====
abstract class HoaDon {
  String maKH;
  String tenKH;
  int soLuong;
  double giaBan;

  HoaDon(this.maKH, this.tenKH, this.soLuong, this.giaBan);

  HoaDon.macDinh() : maKH = '', tenKH = '', soLuong = 0, giaBan = 0;

  bool kiemTraMaKH() {
    return RegExp(r'^KH\d{4}$').hasMatch(maKH);
  }

  double tinhVAT() => soLuong * giaBan * 0.1;

  double tinhChietKhau();

  double tinhTroGia();

  double tinhThanhTien() {
    return soLuong * giaBan - tinhChietKhau() + tinhVAT() - tinhTroGia();
  }

  void nhap() {
    do {
      stdout.write('Ma KH (KHxxxx): ');
      maKH = stdin.readLineSync()!;
    } while (!kiemTraMaKH());

    do {
      stdout.write('Ten KH: ');
      tenKH = stdin.readLineSync()!;
    } while (tenKH.isEmpty);

    do {
      stdout.write('So luong: ');
      soLuong = int.parse(stdin.readLineSync()!);
    } while (soLuong <= 0);

    do {
      stdout.write('Gia ban: ');
      giaBan = double.parse(stdin.readLineSync()!);
    } while (giaBan <= 0);
  }

  void xuat() {
    print(
      'MaKH: $maKH | Ten: $tenKH | SL: $soLuong | Gia: $giaBan | Chiet khau: ${tinhChietKhau()} ,| Tro gia: ${tinhTroGia()} | Thanh tien: ${tinhThanhTien()}',
    );
  }
}

// ===== KHÁCH CÁ NHÂN =====
class KhachCaNhan extends HoaDon {
  double khoangCach;

  KhachCaNhan(
    super.maKH,
    super.tenKH,
    super.soLuong,
    super.giaBan,
    this.khoangCach,
  );

  KhachCaNhan.macDinh() : khoangCach = 0, super.macDinh();

  @override
  double tinhChietKhau() {
    double ck = 0;
    if (soLuong >= 3) ck += giaBan * 0.05 * soLuong;
    if (khoangCach < 10) ck += 50000 * soLuong;
    return ck;
  }

  @override
  double tinhTroGia() {
    double tg = giaBan * 0.02 * soLuong;
    if (soLuong > 2) tg += 100000;
    return tg;
  }
}

// ===== ĐẠI LÝ CẤP 1 =====
class DaiLyCap1 extends HoaDon {
  int namHopTac;

  DaiLyCap1(
    super.maKH,
    super.tenKH,
    super.soLuong,
    super.giaBan,
    this.namHopTac,
  );

  @override
  double tinhChietKhau() {
    double tyLe = 0.3;
    if (namHopTac > 5) {
      tyLe += (namHopTac - 5) * 0.01;
      if (tyLe > 0.35) tyLe = 0.35;
    }
    return giaBan * soLuong * tyLe;
  }

  @override
  double tinhTroGia() => 0;
}

// ===== KHÁCH CÔNG TY =====
class KhachCongTy extends HoaDon {
  int soNhanVien;

  KhachCongTy(
    super.maKH,
    super.tenKH,
    super.soLuong,
    super.giaBan,
    this.soNhanVien,
  );

  @override
  double tinhChietKhau() {
    if (soNhanVien > 5000) return giaBan * soLuong * 0.07;
    if (soNhanVien > 1000) return giaBan * soLuong * 0.05;
    return 0;
  }

  @override
  double tinhTroGia() {
    return soLuong * 120000;
  }
}

// ===== QUẢN LÝ HÓA ĐƠN =====
class QuanLyHoaDon {
  List<HoaDon> ds = [];

  void them(HoaDon h) => ds.add(h);

  void xuatDS() {
    for (var h in ds) {
      h.xuat();
    }
  }

  double tongThanhTien() => ds.fold(0, (sum, h) => sum + h.tinhThanhTien());

  double tongTroGia() => ds.fold(0, (sum, h) => sum + h.tinhTroGia());

  HoaDon hoaDonMaxSL() => ds.reduce((a, b) => a.soLuong > b.soLuong ? a : b);

  double tongChietKhauCongTy() {
    double sum = 0;
    for (var h in ds) {
      if (h is KhachCongTy) sum += h.tinhChietKhau();
    }
    return sum;
  }

  void sapXep() {
    ds.sort((a, b) {
      if (a.soLuong != b.soLuong) {
        return a.soLuong.compareTo(b.soLuong);
      }
      return b.tinhThanhTien().compareTo(a.tinhThanhTien());
    });
  }

  void timTheoMa(String ma) {
    var kq = ds.where((h) => h.maKH == ma).toList();
    if (kq.isEmpty) {
      print('Khach hang la');
    } else {
      kq.forEach((h) => h.xuat());
    }
  }
}

// ===== MAIN =====
void main() {
  QuanLyHoaDon ql = QuanLyHoaDon();

  ql.them(KhachCaNhan('KH0001', 'An', 3, 10000000, 8));
  ql.them(DaiLyCap1('KH0002', 'Dai ly A', 5, 9000000, 7));
  ql.them(KhachCongTy('KH0003', 'Cong ty B', 10, 8500000, 3000));

  print('\n--- DANH SACH HOA DON ---');
  ql.xuatDS();

  print('\nTong thanh tien: ${ql.tongThanhTien()}');
  print('Tong tro gia: ${ql.tongTroGia()}');

  print('\nKhach mua nhieu nhat:');
  ql.hoaDonMaxSL().xuat();

  print('\nTong chiet khau KH cong ty: ${ql.tongChietKhauCongTy()}');

  ql.sapXep();
  print('\n--- SAU SAP XEP ---');
  ql.xuatDS();

  stdout.write('\nNhap ma KH can tim: ');
  ql.timTheoMa(stdin.readLineSync()!);
}
