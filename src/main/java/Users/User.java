package Users;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;

import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "NGUOIDUNG")

public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "IdNguoiDung")
    int idNguoiDung;

    @Column(name = "TenNguoiDung")
    String tenNguoiDung;

    @Column(name = "GioiTinh")
    String gioiTinh;

    @Column(name = "SDT")
    String sdt;

    @Column(name = "DiaChi")
    String diaChi;

    @Column(name = "Quan")
    String quan;

    @Column(name = "Email")
    String email;

    @Column(name = "MatKhau")
    String matKhau;

    @OneToMany(mappedBy = "user")
    private List<Danhgia> danhGias = new ArrayList<>();

    public User() {
    }

    public User(int idNguoiDung, String tenNguoiDung, String gioiTinh, String sdt, String diaChi, String quan, String email, String matKhau) {
        this.idNguoiDung = idNguoiDung;
        this.tenNguoiDung = tenNguoiDung;
        this.gioiTinh = gioiTinh;
        this.sdt = sdt;
        this.diaChi = diaChi;
        this.quan = quan;
        this.email = email;
        this.matKhau = matKhau;
    }

    public int getIdNguoiDung() { return idNguoiDung; }

    public void setIdNguoiDung(int idNguoiDung) {
        this.idNguoiDung = idNguoiDung;
    }

    public String getTenNguoiDung() {
        return tenNguoiDung;
    }

    public void setTenNguoiDung(String tenNguoiDung) {
        this.tenNguoiDung = tenNguoiDung;
    }

    public String getGioiTinh() {
        return gioiTinh;
    }

    public void setGioiTinh(String gioiTinh) {
        this.gioiTinh = gioiTinh;
    }

    public String getSdt() {
        return sdt;
    }

    public void setSdt(String sdt) {
        this.sdt = sdt;
    }

    public String getDiaChi() {
        return diaChi;
    }

    public void setDiaChi(String diaChi) {
        this.diaChi = diaChi;
    }

    public String getQuan() {
        return quan;
    }

    public void setQuan(String quan) {
        this.quan = quan;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getMatKhau() {
        return matKhau;
    }

    public void setMatKhau(String matKhau) {
        this.matKhau = matKhau;
    }

    public List<Danhgia> getDanhGias() {
        return danhGias;
    }

    public void setDanhGias(List<Danhgia> danhGias) {
        this.danhGias = danhGias;
    }

    public String toString() {
        return "NguoiDung{"
                + "ID: " + this.idNguoiDung
                + ", Họ tên: ='" + this.tenNguoiDung + '\''
                + ", Giới tính: '" + this.gioiTinh + '\''
                + ", SĐT: '" + this.sdt + '\''
                + ", Địa chỉ: '" + this.diaChi + '\''
                + ", Quận: '" + this.quan + '\''
                + ", Email: '" + this.email + '\''
                + '}';
    }

}
