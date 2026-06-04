package Users;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.FetchType;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

import java.time.LocalDateTime;

@Entity
@Table(name = "DANHGIA")
public class Danhgia {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "IdDanhGia")
    private int idDanhGia;

    @Column(name = "IdNhaTro")
    private int idNhaTro;

    @Column(name = "DanhGia")
    private int danhGia;

    @Column(name = "NoiDungDanhGia")
    private String noiDungDanhGia;

    @Column(name = "NgayDanhGia")
    private LocalDateTime ngayDanhGia;

    @ManyToOne()
    @JoinColumn(name = "IdNguoiDung")
    private User user;

    public Danhgia() {
    }

    public Danhgia(int idDanhGia, User user, int idNhaTro, int danhGia, String noiDungDanhGia, LocalDateTime ngayDanhGia) {
        this.idDanhGia = idDanhGia;
        this.user = user;
        this.idNhaTro = idNhaTro;
        this.danhGia = danhGia;
        this.noiDungDanhGia = noiDungDanhGia;
        this.ngayDanhGia = ngayDanhGia;
    }

    public int getIdDanhGia() {
        return idDanhGia;
    }

    public void setIdDanhGia(int idDanhGia) {
        this.idDanhGia = idDanhGia;
    }

    public int getIdNguoiDung() {
        return user != null ? user.getIdNguoiDung() : 0;
    }

    public void setIdNguoiDung(int idNguoiDung) {
        User user = new User();
        user.setIdNguoiDung(idNguoiDung);
        this.user = user;
    }

    public int getIdNhaTro() {
        return idNhaTro;
    }

    public void setIdNhaTro(int idNhaTro) {
        this.idNhaTro = idNhaTro;
    }

    public int getDanhGia() {
        return danhGia;
    }

    public void setDanhGia(int danhGia) {
        this.danhGia = danhGia;
    }

    public String getNoiDungDanhGia() {
        return noiDungDanhGia;
    }

    public void setNoiDungDanhGia(String noiDungDanhGia) {
        this.noiDungDanhGia = noiDungDanhGia;
    }

    public LocalDateTime getNgayDanhGia() {
        return ngayDanhGia;
    }

    public void setNgayDanhGia(LocalDateTime ngayDanhGia) {
        this.ngayDanhGia = ngayDanhGia;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    @Override
    public String toString() {
        return "Danhgia{"
                + "idDanhGia=" + idDanhGia
                + ", idNguoiDung=" + getIdNguoiDung()
                + ", idNhaTro=" + idNhaTro
                + ", danhGia=" + danhGia
                + ", noiDungDanhGia='" + noiDungDanhGia + '\''
                + ", ngayDanhGia=" + ngayDanhGia
                + '}';
    }
}
