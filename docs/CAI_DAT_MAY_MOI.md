# Cài đặt Elsa Store trên máy mới — tự động từ đầu đến cuối

> **Dành cho trợ lý AI (Claude Code) chạy trên máy mới.** Người dùng chỉ đưa cho bạn **file này** và **file `db.sql`**
> (dữ liệu mẫu). Bạn được **toàn quyền** cài đặt: tự chạy mọi lệnh, tự xử lý lỗi, tự chạy lại — **không hỏi người dùng**
> trừ các trường hợp ghi rõ bên dưới (bấm **Yes** ở hộp thoại UAC, khởi động lại máy, MySQL có sẵn với mật khẩu lạ).
> Máy đích: **Windows 10/11**. Lệnh viết cho **PowerShell**. Không commit / push gì lên GitHub từ máy này.

Kết quả cuối cùng:

- BE chạy ở `http://localhost:8080/elsa-store/api`, dùng CSDL MySQL `elsa_store_db` đã nạp `db.sql`.
- App chạy trên **máy ảo Android** và trên **web (Chrome)**.
- Tài khoản dùng thử (sau khi nạp `db.sql`):

| Vai trò | Tài khoản | Mật khẩu |
|---|---|---|
| Quản trị | `admin123` | `admin123` |
| Chủ cửa hàng "Elsa Store" | `owner123` | `123456` (script đặt lại trên máy này) |
| Khách | `user01`, `user02`, `user03` | `123456` |

Dự án gồm 2 repo công khai (script tự clone):

| Phần | Repo | Nhánh | Công nghệ |
|---|---|---|---|
| Backend (BE) | `https://github.com/VanMo2003/elsa_store.git` | `develop` | Spring Boot 3.5.6, Java 21, Maven Wrapper, MySQL 8 |
| App (FE) | `https://github.com/nangduan/elsa_store_fe.git` | `nang-cap` | Flutter **3.47.8**, Android + Web |

---

## Bước 1 — Chạy script cài tự động

Script ở **Phụ lục A** (cuối file) tự làm toàn bộ, không cần Android Studio hay trình cài đặt có giao diện:

| Phần | Cài vào | Cách |
|---|---|---|
| Git, JDK 21 (Microsoft OpenJDK), VC++ runtime, Chrome, Postman | mặc định | `winget` |
| MySQL 8.0.40 (dịch vụ Windows `MySQL80`, cổng 3306, `root` / `elsa123`) | `C:\mysql` | bản zip chính thức |
| Flutter 3.47.8 | `C:\flutter` | bản zip chính thức |
| Android SDK (API 36, platform-tools, emulator, build-tools) + máy ảo `Elsa_Pixel` | `C:\Android\Sdk` | `sdkmanager` / `avdmanager`, tự chấp nhận license |
| Code BE + FE | `D:\elsa` (không có ổ D thì `C:\elsa`) | `git clone` |
| CSDL `elsa_store_db` + nạp `db.sql` | MySQL | `mysql` |
| Biến môi trường `JAVA_HOME`, `ANDROID_HOME`, `DB_URL`, `DB_USERNAME`, `DB_PASSWORD`, PATH | User | |
| Luật tường lửa mở cổng 8080 (mạng Private) cho điện thoại thật | Windows Firewall | |
| File chạy nhanh `1_chay_BE.cmd`, `2_chay_app_Android.cmd`, `3_chay_web.cmd` | `D:\elsa` | |

Tổng tải về khoảng 4–5 GB, mất 30–90 phút tuỳ mạng.

**Làm như sau:**

1. Tìm file `db.sql` người dùng đưa (thường ở `Downloads` / `Desktop`), ví dụ:
   `Get-ChildItem $env:USERPROFILE -Recurse -Filter db.sql -ErrorAction SilentlyContinue -Depth 3 | Select-Object FullName`.
2. Chép **nguyên văn** khối mã ở Phụ lục A (bỏ dòng ```` ```powershell ```` và ```` ``` ````) vào file
   `C:\elsa_setup\cai_dat.ps1` (tạo thư mục nếu chưa có). Script chỉ có ký tự ASCII.
3. Chạy **ở chế độ nền** (lệnh chạy lâu, quá thời gian chờ của một lệnh thường):

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File C:\elsa_setup\cai_dat.ps1 -DbSql "<đường dẫn db.sql>"
   ```

   Script tự xin quyền Administrator → **báo người dùng bấm "Yes" ở hộp thoại UAC** (lần duy nhất cần người dùng).
4. Theo dõi tiến độ bằng cách đọc `D:\elsa\cai_dat.log` (hoặc `C:\elsa\...`) vài phút một lần. Xong khi xuất hiện
   `D:\elsa\cai_dat.done`:
   - Dòng đầu `OK` → sang Bước 2. Các dòng sau (nếu có) là lưu ý, đọc kỹ.
   - Dòng đầu `LOI: ...` → đọc cuối file log, sửa nguyên nhân, **chạy lại đúng lệnh trên** (script bỏ qua phần đã xong).

**Tình huống cần người dùng:**

| Lưu ý trong `cai_dat.done` / log | Việc làm |
|---|---|
| `CAN KHOI DONG LAI MAY` (vừa bật Windows Hypervisor Platform cho máy ảo Android) | Nhờ người dùng khởi động lại máy, mở lại Claude Code, tiếp tục từ Bước 2 |
| `bat Virtualization ... trong BIOS` | Nhờ người dùng bật ảo hoá trong BIOS; trong lúc chờ vẫn làm được BE + web (Bước 2, 4) |
| `MySQL da co san nhung mat khau root khong phai 'elsa123'` | Hỏi người dùng mật khẩu root MySQL cũ rồi chạy lại script thêm `-MysqlPassword "<mật khẩu>"` |
| `May chua co winget` | Nhờ người dùng cài **App Installer** từ Microsoft Store rồi chạy lại |
| `Cong 3306 dang bi chuong trinh khac chiem` | Tìm tiến trình (`Get-NetTCPConnection -LocalPort 3306`) — thường là XAMPP/MariaDB: tắt nó rồi chạy lại |

Tham số tuỳ chọn của script: `-Root <thư mục code>`, `-MysqlPassword <mật khẩu root MySQL mới>`, `-SkipAndroid`
(chỉ cài phần BE + web).

> Các tệp bí mật **không** có trong repo và không cần cho việc chạy thử: service account Firebase (thông báo đẩy) và
> `google-services.json`. Thiếu chúng app vẫn chạy, chỉ không có thông báo đẩy (thông báo trong app vẫn có).

---

## Bước 2 — Chạy Backend

Chạy **ở chế độ nền** (BE chạy suốt, không tự dừng):

```powershell
D:\elsa\1_chay_BE.cmd
```

File này tự đặt `JAVA_HOME` và tài khoản MySQL nên chạy được ngay cả khi phiên PowerShell hiện tại chưa nhận biến môi trường
mới. Lần đầu mất vài phút. Chờ trong output có dòng `Started ElsaStoreApplication` (lần đầu có thêm dòng
`Moved N product(s) from shared categories into per-store categories` — bình thường, là bước tự chuyển danh mục cũ sang
danh mục riêng của cửa hàng).

**Kiểm tra:**

```powershell
curl.exe -s -X POST http://localhost:8080/elsa-store/api/auth/login -H "Content-Type: application/json" -d '{\"username\":\"admin123\",\"password\":\"admin123\"}'
curl.exe -s -X POST http://localhost:8080/elsa-store/api/auth/login -H "Content-Type: application/json" -d '{\"username\":\"owner123\",\"password\":\"123456\"}'
curl.exe -s -X POST http://localhost:8080/elsa-store/api/auth/login -H "Content-Type: application/json" -d '{\"username\":\"user01\",\"password\":\"123456\"}'
```

Cả 3 phải trả JSON có `"accessToken"`.

Tuỳ chọn (bỏ qua được): muốn bật trợ lý AI / gửi email / thông báo đẩy thì thêm vào `D:\elsa\1_chay_BE.cmd` (trước dòng
`cd /d`) các dòng `set "GEMINI_API_KEY=..."`, `set "MAIL_USERNAME=..."`, `set "MAIL_PASSWORD=..."`,
`set "FIREBASE_CREDENTIALS=<đường dẫn file JSON>"` — chỉ khi người dùng đưa khoá. Thiếu thì nút AI tự ẩn, mã OTP quên mật
khẩu in ra log BE.

---

## Bước 3 — Chạy app trên máy ảo Android

BE phải đang chạy. Chạy **ở chế độ nền**:

```powershell
D:\elsa\2_chay_app_Android.cmd
```

File này bật máy ảo `Elsa_Pixel`, chờ máy ảo khởi động xong rồi `flutter run`. Lần build đầu mất 5–10 phút (Gradle tự tải
Gradle, AGP, Kotlin và các gói Android còn thiếu). App trên máy ảo gọi BE ở `http://10.0.2.2:8080/elsa-store/api`.

**Kiểm tra:** output có `Flutter run key commands`, app mở trang chủ có sản phẩm của "Elsa Store"; đăng nhập
`user01` / `123456` được. Có thể chụp màn hình máy ảo để xác nhận:

```powershell
C:\Android\Sdk\platform-tools\adb.exe shell screencap -p /sdcard/man_hinh.png
C:\Android\Sdk\platform-tools\adb.exe pull /sdcard/man_hinh.png D:\elsa\man_hinh.png
```

---

## Bước 4 — Chạy bản web (Chrome)

BE phải đang chạy. Chạy **ở chế độ nền**:

```powershell
D:\elsa\3_chay_web.cmd
```

Chrome mở app (dùng cờ `--disable-web-security` vì BE chưa bật CORS ở tầng bảo mật — chỉ dùng để phát triển). App web gọi BE ở
`http://localhost:8080/elsa-store/api`. **Kiểm tra:** trang chủ có sản phẩm, đăng nhập `admin123` / `admin123` được.

---

## Bước 5 — Postman (tuỳ chọn)

Repo BE có sẵn 2 bộ request trong `D:\elsa\elsa_store\postman\`:

- `elsa_store_sample_data.postman_collection.json` — chạy trên dữ liệu `db.sql` (52 request). Biến `ownerPassword` điền `123456`.
- `elsa_store.postman_collection.json` — tự tạo cửa hàng / khách / đơn mới từ đầu.

Trong Postman: **Import** file → tab **Variables** của collection điền `ownerPassword` = `123456` → **Run collection**.

Hoặc tự chạy bằng dòng lệnh để kiểm tra (cần Python):

```powershell
winget install --id Python.Python.3.12 -e --silent --accept-source-agreements --accept-package-agreements
# mở PowerShell mới
cd D:\elsa\elsa_store
python -m pip install requests
python postman\build_sample_collection.py postman\elsa_store_sample_data.postman_collection.json --run http://localhost:8080/elsa-store/api ownerPassword=123456
git checkout -- postman
```

Kết quả cuối phải là `FAILED: 0 / 52`. (Lệnh này đặt thêm 1 đơn hàng thử cho `user01`.)

---

## Bước 6 — Điện thoại Android thật (chỉ khi người dùng muốn)

Tường lửa cổng 8080 đã được script mở. Điện thoại bật **Gỡ lỗi USB**, cắm cáp, chấp nhận máy tính, dùng **cùng Wi-Fi** với
máy tính. Rồi:

```powershell
C:\flutter\bin\flutter.bat devices                # lấy id điện thoại
cd D:\elsa\elsa_store_fe
C:\flutter\bin\flutter.bat run -d <id điện thoại>
```

Gradle tự ghi IP Wi-Fi của máy tính vào app mỗi lần build. Đổi mạng thì build lại.

---

## Bước 6b — Nếu máy đã cài Android Studio / IntelliJ IDEA (chưa thiết lập gì)

Script **không đụng** tới Android Studio hay IntelliJ, và không cần chúng để chạy. Người dùng muốn mở code bằng IDE thì làm
**sau khi** script báo `OK` (mở trước thì trình hướng dẫn của Android Studio sẽ tải thêm một bộ Android SDK thứ hai, vài GB).
Hướng dẫn người dùng làm:

**Android Studio** (để xem / chạy app, máy ảo):

1. Mở Android Studio → trình hướng dẫn đầu tiên chọn **Custom** (không chọn Standard).
2. Màn **SDK Components Setup** → ô **Android SDK Location** điền `C:\Android\Sdk` (bộ SDK script đã cài) → Next → Finish.
   Nó nhận các gói đã có, không tải lại.
3. **Settings → Plugins** → cài **Flutter** (tự kèm Dart) → khởi động lại Android Studio.
4. **Settings → Languages & Frameworks → Flutter** → **Flutter SDK path** = `C:\flutter`.
5. **Open** → `D:\elsa\elsa_store_fe`. Chọn máy ảo `Elsa_Pixel` ở thanh công cụ → bấm Run (main.dart).

**IntelliJ IDEA** (để xem / chạy BE):

1. Mở IntelliJ **sau khi** script xong (để nó nhận biến môi trường `DB_URL`, `DB_USERNAME`, `DB_PASSWORD`, `JAVA_HOME`).
2. **Open** → `D:\elsa\elsa_store` → chọn **Trust Project**; IntelliJ tự nhận Maven (`pom.xml`).
3. **File → Project Structure → Project → SDK**: chọn JDK 21 (`C:\Program Files\Microsoft\jdk-21...`; nếu chưa có trong
   danh sách: **Add SDK → JDK** → trỏ tới thư mục đó).
4. Mở `src/main/java/com/example/elsa_store/ElsaStoreApplication.java` → bấm ▶ cạnh `main`. Không chạy cùng lúc với
   `1_chay_BE.cmd` (trùng cổng 8080).
5. Nếu BE báo `Access denied for user 'root'`: **Run → Edit Configurations → ElsaStoreApplication → Environment variables**
   thêm `DB_URL=jdbc:mysql://localhost:3306/elsa_store_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Ho_Chi_Minh;DB_USERNAME=root;DB_PASSWORD=elsa123`.

---

## Bước 7 — Bảng kiểm tra cuối (AI tự đánh dấu rồi báo người dùng)

- [ ] `D:\elsa\cai_dat.done` dòng đầu `OK`.
- [ ] BE chạy; đăng nhập `admin123`, `owner123`, `user01` qua API đều có `accessToken`.
- [ ] App chạy trên máy ảo Android, thấy sản phẩm, đăng nhập được.
- [ ] App chạy trên Chrome, thấy sản phẩm, đăng nhập được.
- [ ] (Tuỳ chọn) Postman `FAILED: 0 / 52`.

Báo người dùng: cách mở lại lần sau chỉ cần nhấp đúp `D:\elsa\1_chay_BE.cmd`, rồi `2_chay_app_Android.cmd` hoặc
`3_chay_web.cmd`; và các tài khoản ở bảng đầu file.

---

## Lỗi thường gặp

| Hiện tượng | Cách sửa |
|---|---|
| BE: `Access denied for user 'root'` | Mật khẩu MySQL trong `1_chay_BE.cmd` sai → sửa dòng `DB_PASSWORD` |
| BE: `Communications link failure` | MySQL chưa chạy: `Start-Service MySQL80` |
| BE: `Port 8080 was already in use` | BE đã đang chạy (hoặc chương trình khác chiếm): `Get-NetTCPConnection -LocalPort 8080` |
| `flutter` không nhận | Phiên cũ chưa có PATH mới → dùng đường dẫn đầy đủ `C:\flutter\bin\flutter.bat` |
| Build Android lỗi license | `C:\flutter\bin\flutter.bat doctor --android-licenses` (gõ `y`) |
| Máy ảo không lên / báo thiếu tăng tốc phần cứng | Khởi động lại máy sau khi script bật Hypervisor Platform; hoặc bật ảo hoá trong BIOS |
| App trên máy ảo báo mất kết nối | BE chưa chạy hoặc không ở cổng 8080 |
| Web báo `XMLHttpRequest error` / CORS | Chạy bằng `3_chay_web.cmd` (có cờ tắt CORS) |
| `git` báo `dubious ownership` | `git config --global --add safe.directory <thư mục>` |
| Không có thông báo đẩy (push) | Bình thường khi thiếu file Firebase |
| Nút AI không hiện | Chưa đặt `GEMINI_API_KEY` (tuỳ chọn) |

Tài liệu chi tiết: `elsa_store/README.md` (BE, API, biến môi trường), `elsa_store/docs/HUONG_DAN_CAI_DAT.md`,
`elsa_store/docs/TINH_NANG.md`, `elsa_store_fe/README.md`.

---

## Phụ lục A — Script cài tự động (`C:\elsa_setup\cai_dat.ps1`)

```powershell
# Elsa Store - tu cai dat moi truong + code + CSDL tren may Windows 10/11 moi, khong can thao tac tay.
# Chay lai nhieu lan van an toan: buoc nao da xong thi bo qua.
# Log: <Root>\cai_dat.log ; xong thi tao <Root>\cai_dat.done (dong dau "OK" hoac "LOI: ...").
param(
    [string]$Root = '',
    [string]$DbSql = '',
    [string]$MysqlPassword = 'elsa123',
    [switch]$SkipAndroid
)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
if (-not $Root) { if (Test-Path 'D:\') { $Root = 'D:\elsa' } else { $Root = 'C:\elsa' } }

$FLUTTER_VERSION = '3.47.8'
$MYSQL_VERSION = '8.0.40'
$CMDLINE_TOOLS = '13114758'
$ANDROID_API = '36'
$BE_REPO = 'https://github.com/VanMo2003/elsa_store.git'; $BE_BRANCH = 'develop'
$FE_REPO = 'https://github.com/nangduan/elsa_store_fe.git'; $FE_BRANCH = 'nang-cap'
$AVD = 'Elsa_Pixel'
$FlutterDir = 'C:\flutter'
$Sdk = 'C:\Android\Sdk'
$MysqlDir = 'C:\mysql'

# ---- Tu nang quyen Administrator (1 lan bam Yes o UAC) ----
$me = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
if (-not $me.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    $a = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$PSCommandPath`"", '-Root', "`"$Root`"",
        '-MysqlPassword', "`"$MysqlPassword`"")
    if ($DbSql) { $a += @('-DbSql', "`"$DbSql`"") }
    if ($SkipAndroid) { $a += '-SkipAndroid' }
    Write-Host "Can quyen Administrator: bam Yes o hop thoai UAC. Theo doi log: $Root\cai_dat.log"
    $p = Start-Process powershell -Verb RunAs -ArgumentList $a -PassThru -Wait
    exit $p.ExitCode
}

New-Item -ItemType Directory -Force $Root | Out-Null
$Log = Join-Path $Root 'cai_dat.log'
$Done = Join-Path $Root 'cai_dat.done'
Remove-Item $Done -ErrorAction SilentlyContinue
Start-Transcript -Path $Log -Force | Out-Null
$Notes = New-Object System.Collections.ArrayList
$Me2 = "$env:USERDOMAIN\$env:USERNAME"

function Step($m) { Write-Host ''; Write-Host "==== $m" -ForegroundColor Cyan }
function Ok($m) { Write-Host "  [OK] $m" -ForegroundColor Green }
function Note($m) { Write-Host "  [!] $m" -ForegroundColor Yellow; [void]$Notes.Add($m) }
function Refresh-Path {
    $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User')
}
function Add-UserPath($dir) {
    $p = [Environment]::GetEnvironmentVariable('Path', 'User'); if (-not $p) { $p = '' }
    if (($p -split ';') -notcontains $dir) { [Environment]::SetEnvironmentVariable('Path', ($dir + ';' + $p).TrimEnd(';'), 'User') }
    Refresh-Path
}
function Set-UserEnv($k, $v) { [Environment]::SetEnvironmentVariable($k, $v, 'User'); Set-Item "env:$k" $v }
# Chay lenh ngoai, in ca stdout + stderr vao log, nem loi neu exit code khac 0.
function Run {
    $exe = $args[0]; $rest = @($args | Select-Object -Skip 1)
    $old = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
    & $exe @rest 2>&1 | ForEach-Object { Write-Host "    $_" }
    $code = $LASTEXITCODE; $ErrorActionPreference = $old
    if ($code -ne 0) { throw "Lenh loi (exit $code): $exe $($rest -join ' ')" }
}
# Chay lenh ngoai, tra ve output (khong nem loi).
function Capture {
    $exe = $args[0]; $rest = @($args | Select-Object -Skip 1)
    $old = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
    $o = & $exe @rest 2>&1 | ForEach-Object { "$_" }
    $ErrorActionPreference = $old
    $o
}
# Chay mot doan lenh cmd (de pipe 'y' cho sdkmanager / avdmanager).
function Run-Cmd($text) {
    $f = Join-Path $env:TEMP ('elsa_' + [guid]::NewGuid().ToString('N') + '.cmd')
    Set-Content -Path $f -Value ("@echo off`r`n" + $text) -Encoding ascii
    try { Run cmd.exe /c $f } finally { Remove-Item $f -ErrorAction SilentlyContinue }
}
function Download($url, $out) {
    if (Test-Path $out) { return }
    Write-Host "  tai $url"
    Run curl.exe -fL --retry 3 -o "$out.part" $url
    Move-Item "$out.part" $out -Force
}
function Winget($id, [scriptblock]$installed) {
    if (& $installed) { Ok "$id da co"; return }
    Write-Host "  winget install $id"
    $old = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
    winget install --id $id -e --source winget --silent --accept-source-agreements --accept-package-agreements --disable-interactivity 2>&1 |
        ForEach-Object { Write-Host "    $_" }
    $ErrorActionPreference = $old
    Refresh-Path
    if (-not (& $installed)) { throw "Cai $id that bai (winget exit $LASTEXITCODE)" }
    Ok $id
}
function Find-Jdk {
    $d = Get-ChildItem 'C:\Program Files\Microsoft' -Directory -Filter 'jdk-21*' -ErrorAction SilentlyContinue |
        Sort-Object Name -Descending | Select-Object -First 1
    if ($d) { $d.FullName }
}
function Find-Chrome {
    @("$env:ProgramFiles\Google\Chrome\Application\chrome.exe", "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
        "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
}

try {
    Refresh-Path
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        throw "May chua co winget: cai 'App Installer' tu Microsoft Store roi chay lai."
    }

    Step '1. Git, JDK 21, Visual C++ runtime, Chrome, Postman'
    Winget 'Git.Git' { Get-Command git -ErrorAction SilentlyContinue }
    Winget 'Microsoft.OpenJDK.21' { Find-Jdk }
    $Jdk = Find-Jdk
    Set-UserEnv JAVA_HOME $Jdk
    Winget 'Microsoft.VCRedist.2015+.x64' { Test-Path "$env:WINDIR\System32\vcruntime140_1.dll" }
    Winget 'Google.Chrome' { Find-Chrome }
    try { Winget 'Postman.Postman' { Test-Path "$env:LOCALAPPDATA\Postman\Postman.exe" } }
    catch { Note "Khong cai duoc Postman (khong bat buoc): $_" }

    Step "2. MySQL $MYSQL_VERSION"
    $svc = Get-Service -Name 'MySQL*' -ErrorAction SilentlyContinue | Select-Object -First 1
    $fresh = $false
    if (-not $svc) {
        if (Get-NetTCPConnection -LocalPort 3306 -State Listen -ErrorAction SilentlyContinue) {
            throw 'Cong 3306 dang bi chuong trinh khac chiem (khong phai dich vu MySQL).'
        }
        if (-not (Test-Path "$MysqlDir\bin\mysqld.exe")) {
            $zip = Join-Path $env:TEMP "mysql-$MYSQL_VERSION-winx64.zip"
            Download "https://cdn.mysql.com/archives/mysql-8.0/mysql-$MYSQL_VERSION-winx64.zip" $zip
            Run tar.exe -xf $zip -C 'C:\'
            Rename-Item "C:\mysql-$MYSQL_VERSION-winx64" $MysqlDir
        }
        $ini = "[mysqld]`r`nbasedir=C:/mysql`r`ndatadir=C:/mysql/data`r`nport=3306`r`ncharacter-set-server=utf8mb4`r`ncollation-server=utf8mb4_unicode_ci`r`nmax_allowed_packet=64M`r`n"
        Set-Content "$MysqlDir\my.ini" $ini -Encoding ascii
        if (-not (Test-Path "$MysqlDir\data")) {
            Run "$MysqlDir\bin\mysqld.exe" --defaults-file=C:\mysql\my.ini --initialize-insecure
            $fresh = $true
        }
        Run "$MysqlDir\bin\mysqld.exe" --install MySQL80 --defaults-file=C:\mysql\my.ini
        $svc = Get-Service MySQL80
    }
    if ($svc.Status -ne 'Running') { Start-Service $svc.Name }
    Set-Service $svc.Name -StartupType Automatic
    $MysqlExe = @("$MysqlDir\bin\mysql.exe") + @(Get-ChildItem 'C:\Program Files\MySQL' -Recurse -Filter mysql.exe -ErrorAction SilentlyContinue |
            ForEach-Object { $_.FullName }) | Where-Object { Test-Path $_ } | Select-Object -First 1
    if (-not $MysqlExe) { throw 'Khong tim thay mysql.exe' }
    Add-UserPath (Split-Path $MysqlExe)
    for ($i = 0; $i -lt 30; $i++) {
        if (Get-NetTCPConnection -LocalPort 3306 -State Listen -ErrorAction SilentlyContinue) { break }
        Start-Sleep 2
    }
    if ($fresh) {
        Remove-Item env:MYSQL_PWD -ErrorAction SilentlyContinue
        Run $MysqlExe -uroot --skip-password -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '$MysqlPassword';"
    }
    $env:MYSQL_PWD = $MysqlPassword
    function Sql($q, $db) {
        $a = @('-uroot', '--default-character-set=utf8mb4', '-N', '-B', '-e', $q); if ($db) { $a += $db }
        $old = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
        $out = & $MysqlExe @a 2>$null
        $code = $LASTEXITCODE; $ErrorActionPreference = $old
        if ($code -ne 0) { throw "MySQL loi khi chay: $q" }
        $out
    }
    try { Sql 'select 1' | Out-Null }
    catch { throw "MySQL da co san nhung mat khau root khong phai '$MysqlPassword'. Chay lai script voi -MysqlPassword <mat khau root>." }
    Ok "MySQL chay o cong 3306, root / $MysqlPassword"

    Step "3. Flutter $FLUTTER_VERSION"
    $flutter = "$FlutterDir\bin\flutter.bat"
    if (-not (Test-Path $flutter)) {
        $zip = Join-Path $env:TEMP "flutter_windows_$FLUTTER_VERSION-stable.zip"
        Download "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_$FLUTTER_VERSION-stable.zip" $zip
        Run tar.exe -xf $zip -C 'C:\'
    }
    Add-UserPath "$FlutterDir\bin"
    Run git config --global --add safe.directory C:/flutter
    Run $flutter --disable-analytics
    Run $flutter config --enable-web
    Run $flutter config --jdk-dir $Jdk
    $ver = (Capture $flutter --version | Where-Object { $_ -match '^Flutter ' } | Select-Object -First 1)
    if ($ver -notmatch [regex]::Escape($FLUTTER_VERSION)) { Note "Flutter khong dung ban ${FLUTTER_VERSION}: $ver" } else { Ok $ver }

    if (-not $SkipAndroid) {
        Step "4. Android SDK (API $ANDROID_API) + may ao $AVD"
        $sdkm = "$Sdk\cmdline-tools\latest\bin\sdkmanager.bat"
        if (-not (Test-Path $sdkm)) {
            $zip = Join-Path $env:TEMP "commandlinetools-win-$CMDLINE_TOOLS.zip"
            Download "https://dl.google.com/android/repository/commandlinetools-win-${CMDLINE_TOOLS}_latest.zip" $zip
            $tmp = Join-Path $env:TEMP 'elsa-cmdline'
            Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
            New-Item -ItemType Directory $tmp | Out-Null
            Run tar.exe -xf $zip -C $tmp
            New-Item -ItemType Directory -Force "$Sdk\cmdline-tools" | Out-Null
            Move-Item "$tmp\cmdline-tools" "$Sdk\cmdline-tools\latest"
        }
        Set-UserEnv ANDROID_HOME $Sdk
        Set-UserEnv ANDROID_SDK_ROOT $Sdk
        Add-UserPath "$Sdk\platform-tools"
        $img = "system-images;android-$ANDROID_API;google_apis;x86_64"
        $pkgs = Join-Path $env:TEMP 'elsa-sdk-packages.txt'
        Set-Content $pkgs -Encoding ascii -Value @('platform-tools', 'emulator', "platforms;android-$ANDROID_API",
            "build-tools;$ANDROID_API.0.0", $img)
        $yes = '(for /l %%i in (1,1,60) do @echo y)'
        Run-Cmd "set `"JAVA_HOME=$Jdk`"`r`n$yes | `"$sdkm`" --licenses`r`n$yes | `"$sdkm`" --package_file=`"$pkgs`""
        $avdm = "$Sdk\cmdline-tools\latest\bin\avdmanager.bat"
        $avds = Capture cmd.exe /c "set `"JAVA_HOME=$Jdk`" && `"$avdm`" list avd -c"
        if (-not ($avds | Where-Object { $_.Trim() -eq $AVD })) {
            Run-Cmd "set `"JAVA_HOME=$Jdk`"`r`necho no | `"$avdm`" create avd -n $AVD -k `"$img`" -d pixel_7 --force"
        }
        Ok "May ao $AVD"
        Run $flutter config --android-sdk $Sdk
        Run-Cmd "$yes | `"$flutter`" doctor --android-licenses"
        $accel = (Capture "$Sdk\emulator\emulator.exe" -accel-check) -join "`n"
        if ($accel -notmatch 'installed and usable') {
            try {
                Enable-WindowsOptionalFeature -Online -FeatureName HypervisorPlatform -All -NoRestart | Out-Null
                Note 'Da bat Windows Hypervisor Platform cho may ao Android: CAN KHOI DONG LAI MAY truoc khi chay emulator.'
            } catch {
                Note 'May ao Android khong co tang toc phan cung: bat Virtualization (VT-x/AMD-V) trong BIOS roi khoi dong lai.'
            }
        } else { Ok 'Tang toc phan cung cho emulator: co' }
    }

    Step '5. Lay code'
    function Sync-Repo($url, $branch, $dir) {
        if (Test-Path "$dir\.git") {
            Run git -C $dir fetch origin
            if (git -C $dir status --porcelain) { Note "$dir co thay doi chua commit: khong cap nhat." }
            else { Run git -C $dir checkout $branch; Run git -C $dir pull --ff-only origin $branch }
        } else { Run git clone -b $branch $url $dir }
    }
    Sync-Repo $BE_REPO $BE_BRANCH "$Root\elsa_store"
    Sync-Repo $FE_REPO $FE_BRANCH "$Root\elsa_store_fe"

    Step '6. Co so du lieu elsa_store_db'
    Sql 'CREATE DATABASE IF NOT EXISTS elsa_store_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci' | Out-Null
    $tables = [int](Sql "select count(*) from information_schema.tables where table_schema='elsa_store_db'")
    if (-not $DbSql) {
        $DbSql = @("$Root\db.sql", "$PSScriptRoot\db.sql", "$env:USERPROFILE\Downloads\db.sql", "$env:USERPROFILE\Desktop\db.sql",
            "$env:USERPROFILE\Documents\db.sql") | Where-Object { Test-Path $_ } | Select-Object -First 1
    }
    if ($tables -gt 0) {
        Ok "elsa_store_db da co $tables bang: khong nap lai db.sql"
    } elseif ($DbSql) {
        if ((Resolve-Path $DbSql).Path -ne "$Root\db.sql") { Copy-Item $DbSql "$Root\db.sql" -Force }
        Sql "source $($Root.Replace('\', '/'))/db.sql" 'elsa_store_db' | Out-Null
        # Mat khau owner123 trong db.sql khong ai biet: dat lai = mat khau cua user01 (123456) tren may nay.
        Sql "update users u join (select password p from users where username='user01') x set u.password = x.p where u.username = 'owner123'" 'elsa_store_db' | Out-Null
        Ok "Da nap $DbSql ; owner123 / 123456"
    } else {
        Note 'Khong thay db.sql: CSDL de trong (BE tu tao bang va tai khoan admin123 / admin123).'
    }
    $dbUrl = 'jdbc:mysql://localhost:3306/elsa_store_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Ho_Chi_Minh'
    Set-UserEnv DB_URL $dbUrl
    Set-UserEnv DB_USERNAME 'root'
    Set-UserEnv DB_PASSWORD $MysqlPassword

    Step '7. Tai thu vien BE (Maven) va FE (pub get)'
    Push-Location "$Root\elsa_store"
    try { Run "$Root\elsa_store\mvnw.cmd" -q -DskipTests '-Dspotless.apply.skip=true' compile } finally { Pop-Location }
    Push-Location "$Root\elsa_store_fe"
    try { Run $flutter pub get } finally { Pop-Location }

    Step '8. Tuong lua cong 8080 (dien thoai that goi BE) + file chay nhanh'
    if (-not (Get-NetFirewallRule -DisplayName 'Elsa BE 8080' -ErrorAction SilentlyContinue)) {
        New-NetFirewallRule -DisplayName 'Elsa BE 8080' -Direction Inbound -Protocol TCP -LocalPort 8080 -Action Allow -Profile Private, Domain | Out-Null
    }
    $be = @"
@echo off
set "JAVA_HOME=$Jdk"
set "DB_URL=$dbUrl"
set "DB_USERNAME=root"
set "DB_PASSWORD=$MysqlPassword"
cd /d "%~dp0elsa_store"
call mvnw.cmd spring-boot:run "-Dspotless.apply.skip=true"
"@
    $android = @"
@echo off
set "JAVA_HOME=$Jdk"
set "ANDROID_HOME=$Sdk"
cd /d "$Sdk\platform-tools"
adb devices | find "emulator-" >nul || start "" "$Sdk\emulator\emulator.exe" -avd $AVD
adb wait-for-device
:wait
set BOOT=
for /f "delims=" %%i in ('adb shell getprop sys.boot_completed 2^>nul') do set BOOT=%%i
if not "%BOOT%"=="1" (timeout /t 3 /nobreak >nul & goto wait)
cd /d "%~dp0elsa_store_fe"
call $flutter run -d emulator-5554
"@
    $web = @"
@echo off
cd /d "%~dp0elsa_store_fe"
call $flutter run -d chrome --web-browser-flag "--disable-web-security" --web-browser-flag "--user-data-dir=C:\temp\elsa-chrome"
"@
    Set-Content "$Root\1_chay_BE.cmd" $be -Encoding ascii
    Set-Content "$Root\2_chay_app_Android.cmd" $android -Encoding ascii
    Set-Content "$Root\3_chay_web.cmd" $web -Encoding ascii
    Ok "$Root\1_chay_BE.cmd, 2_chay_app_Android.cmd, 3_chay_web.cmd"

    Step '9. Tra quyen so huu thu muc cho nguoi dung'
    foreach ($d in @($Root, $FlutterDir, 'C:\Android')) {
        if (Test-Path $d) {
            Run icacls.exe $d /setowner $Me2 /T /C /Q
            Run icacls.exe $d /grant "${Me2}:(OI)(CI)F" /C /Q
        }
    }

    Step 'XONG'
    $Notes | ForEach-Object { Write-Host "  [!] $_" -ForegroundColor Yellow }
    Set-Content $Done (@('OK') + @($Notes)) -Encoding utf8
} catch {
    Write-Host "LOI: $_" -ForegroundColor Red
    Write-Host $_.ScriptStackTrace
    Set-Content $Done (@("LOI: $_") + @($Notes)) -Encoding utf8
    Stop-Transcript | Out-Null
    exit 1
}
Stop-Transcript | Out-Null
exit 0
```
