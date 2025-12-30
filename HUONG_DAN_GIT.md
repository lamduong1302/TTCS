# 🚀 HƯỚNG DẪN ĐẨY CODE LÊN GITHUB

## BƯỚC 1: CÀI ĐẶT GIT

Nếu chưa có Git, download tại: https://git-scm.com/download/win

Kiểm tra đã cài chưa:
```bash
git --version
```

## BƯỚC 2: CẤU HÌNH GIT (Lần đầu)

```bash
git config --global user.name "Tên của bạn"
git config --global user.email "email@example.com"
```

## BƯỚC 3: TẠO REPOSITORY TRÊN GITHUB

1. Truy cập: https://github.com
2. Đăng nhập (hoặc đăng ký)
3. Click nút **"+"** → **"New repository"**
4. Đặt tên: `CinemaLTW` hoặc `cinema-booking-system`
5. Chọn **Public** (hoặc Private)
6. **KHÔNG** tích "Initialize with README"
7. Click **"Create repository"**

## BƯỚC 4: KHỞI TẠO GIT TRONG PROJECT

Mở PowerShell/CMD trong thư mục project:

```bash
cd "C:\Users\huy14\Downloads\CinemaLTW - Copy (2)"

# Khởi tạo git
git init

# Thêm tất cả files
git add .

# Commit lần đầu
git commit -m "Initial commit: CinemaLTW - Hệ thống quản lý rạp chiếu phim"

# Thêm remote (THAY YOUR_USERNAME bằng username GitHub của bạn)
git remote add origin https://github.com/YOUR_USERNAME/CinemaLTW.git

# Đổi tên branch thành main
git branch -M main

# Push lên GitHub
git push -u origin main
```

**Lưu ý:** Lần đầu push sẽ yêu cầu đăng nhập GitHub.

## BƯỚC 5: CẬP NHẬT CODE SAU NÀY

Khi có thay đổi, chạy:

```bash
git add .
git commit -m "Mô tả thay đổi"
git push
```

## BƯỚC 6: CẬP NHẬT LINK TRONG BÁO CÁO

Sau khi push lên GitHub, cập nhật link trong file `BAO_CAO_DU_AN.MD`:
- Thay `[YOUR_USERNAME]` bằng username GitHub thực tế của bạn

## TROUBLESHOOTING

### Lỗi: "fatal: not a git repository"
→ Chạy `git init` trước

### Lỗi: "remote origin already exists"
→ Xóa và thêm lại:
```bash
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/CinemaLTW.git
```

### Lỗi: Authentication failed
→ Sử dụng Personal Access Token:
1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token
3. Copy token và dùng làm password khi push

---

✅ **Xong!** Code đã được đẩy lên GitHub. Bạn có thể chia sẻ link repository cho thầy/cô.

