class Produk {
  String? id;
  String? nama;
  var harga;
  var jumlah;
  String? tanggal_masuk;
  String? tanggal_kadaluwarsa;
  Produk({ this.id, this.nama, this.harga, this.jumlah, this.tanggal_masuk, this.tanggal_kadaluwarsa });
  factory Produk.fromJSON(Map<String, dynamic> obj){
    return Produk(
      id: obj['id'],
      nama: obj['nama'],
      harga: obj['harga'],
      jumlah: obj['jumlah'],
      tanggal_masuk: obj['tanggal_masuk'],
      tanggal_kadaluwarsa: obj['tanggal_kadaluwarsa']
    );
  }
}