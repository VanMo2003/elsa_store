# Cài đặt và chạy Fashion Store trên máy mới (IntelliJ IDEA + Android Studio)

> **Gửi Claude trên máy này:** người dùng muốn bạn cài mọi thứ cần thiết để chạy dự án ở máy họ, từ máy trắng đến khi
> đăng nhập được trên app. Làm lần lượt từ Bước 0 đến Bước 8. Mỗi bước có phần **Kiểm tra**: đạt mới sang bước sau, chưa
> đạt thì đọc lỗi, xem mục [Lỗi thường gặp](#lỗi-thường-gặp), sửa rồi chạy lại.

Dự án gồm hai phần:

| Phần | Công nghệ | Mở bằng | Repo | Nhánh |
|---|---|---|---|---|
| Backend (BE) | Spring Boot 3.5, Java 21, MySQL 8 | IntelliJ IDEA | `https://github.com/VanMo2003/elsa_store.git` | `main` |
| App (FE) | Flutter 3.47.8 (Dart 3.13), Android | Android Studio | `https://github.com/nangduan/elsa_store_fe.git` | `nang-cap` |

Kết quả cần đạt: BE chạy từ IntelliJ ở `http://localhost:8080/tudo/api`, app chạy từ Android Studio trên máy ảo Android,
đăng nhập được.

---

## Quy ước cho Claude

- Máy đích là **Windows 10/11**, lệnh viết cho **PowerShell**. Cần còn trống khoảng **30 GB** ở ổ `C:`.
- **Thứ gì có sẵn và đúng phiên bản thì dùng lại**, không cài đè, không gỡ, không đổi cấu hình phần mềm người dùng đang có.
- Tự chạy các lệnh. Chỉ dừng lại nhờ người dùng ở những việc sau:
  - bấm **Yes** ở hộp thoại UAC (quyền Administrator);
  - đồng ý giấy phép Android SDK, điều khoản của IntelliJ / Android Studio;
  - các thao tác bấm trong IntelliJ và Android Studio (Bước 5 và Bước 7);
  - máy đã có MySQL mà không biết mật khẩu `root`;
  - khởi động lại máy hoặc bật ảo hoá trong BIOS.
- Lệnh tải và build lâu thì chạy ở **chế độ nền**.
- Trên máy này không commit, không push.
- Dùng đúng các thư mục trong bảng dưới. **Không** đặt Android SDK hay kho gói Dart trong `AppData`: khi Claude chạy trong
  ứng dụng desktop, thư mục nó tạo ở đó có thể không hiện ra với Android Studio.
- Code, `C:\pub-cache` và Flutter phải nằm **cùng một ổ đĩa**. Khác ổ thì build Android hỏng với lỗi
  `Could not close incremental caches`.

| Thứ | Vị trí / giá trị |
|---|---|
| Code | `C:\elsa\elsa_store` (BE), `C:\elsa\elsa_store_fe` (FE) |
| Flutter | `C:\flutter` |
| Kho gói Dart (`PUB_CACHE`) | `C:\pub-cache` |
| Android SDK | `C:\Android\Sdk` |
| MySQL | `C:\mysql`, cổng `3306`, tài khoản `root` / `elsa123` (chỉ nhận kết nối từ chính máy này) |
| CSDL | `tudo_db` |

---

## Bước 0 — Xem máy đang có gì

```powershell
"RAM: {0:n0} GB" -f ((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB)
"Trong o C: {0:n0} GB" -f ((Get-PSDrive C).Free/1GB)
foreach ($c in 'winget','git','java','flutter','mysql','adb') { $x = Get-Command $c -ErrorAction SilentlyContinue; "{0}: {1}" -f $c, $(if ($x) { $x.Source } else { 'chua co' }) }
Get-ChildItem 'C:\Program Files\Microsoft','C:\Program Files\Java','C:\Program Files\Eclipse Adoptium' -Directory -Filter 'jdk*' -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName
Get-ChildItem 'C:\Program Files\JetBrains','C:\Program Files\Android',"$env:LOCALAPPDATA\Programs" -Directory -ErrorAction SilentlyContinue | Where-Object Name -match 'IntelliJ|Android Studio' | Select-Object -ExpandProperty FullName
"ANDROID_HOME=$env:ANDROID_HOME"; "SDK mac dinh: $(Test-Path "$env:LOCALAPPDATA\Android\Sdk")"
Get-Service *mysql*,*maria* -ErrorAction SilentlyContinue | Select-Object Name, Status
Get-NetTCPConnection -State Listen -LocalPort 3306,8080 -ErrorAction SilentlyContinue | Select-Object LocalPort, @{n='Process';e={(Get-Process -Id $_.OwningProcess).ProcessName}}
```

Điều chỉnh theo kết quả:

| Tình huống | Cách làm |
|---|---|
| Không có `winget` | Nhờ người dùng cài **App Installer** từ Microsoft Store |
| Đã có MySQL 8 | Bỏ phần cài ở Bước 2; hỏi mật khẩu `root`, sửa `$DbPass` và `$Mysql` trong `env.ps1` (Bước 1) |
| Cổng 3306 do MariaDB / XAMPP giữ | Để yên chương trình đó. Cài MySQL ở Bước 2 với cổng `3307` và đặt `$DbPort = 3307` trong `env.ps1` |
| Cổng 8080 đã bị chiếm | Để yên chương trình đó. Dùng cổng khác cho BE, xem [Đổi cổng BE](#đổi-cổng-be) |
| Đã có Android SDK | Dùng lại: sửa `$Sdk` trong `env.ps1`, vẫn cài các gói còn thiếu ở Bước 6 |
| Đã có Flutter `3.47.x` | Dùng lại: sửa `$Flutter` trong `env.ps1` |
| Đã có Flutter bản khác | Giữ nguyên bản cũ, vẫn cài 3.47.8 vào `C:\flutter` |

---

## Bước 1 — Git, JDK 21, IntelliJ IDEA, Android Studio

```powershell
$opt = '-e','--source','winget','--silent','--accept-source-agreements','--accept-package-agreements'
winget install --id Git.Git @opt
winget install --id Microsoft.OpenJDK.21 @opt
winget install --id Microsoft.VCRedist.2015+.x64 @opt
winget install --id JetBrains.IntelliJIDEA @opt
winget install --id Google.AndroidStudio @opt
```

Bỏ dòng nào máy đã có. Bản IntelliJ này dùng miễn phí được, không cần mua khoá. Bắt buộc là **JDK 21**: JDK 17 không
biên dịch được BE, JDK mới hơn dễ làm Lombok lỗi. Có JDK khác thì cứ để, cài thêm 21 bên cạnh.

Tạo file cấu hình dùng chung cho các lệnh sau (sửa giá trị theo kết quả Bước 0 nếu cần):

```powershell
New-Item -ItemType Directory -Force C:\elsa\setup | Out-Null
@'
$Root    = 'C:\elsa'
$Sdk     = 'C:\Android\Sdk'
$Flutter = 'C:\flutter\bin\flutter.bat'
$Mysql   = 'C:\mysql\bin\mysql.exe'
$DbPort  = 3306
$DbPass  = 'elsa123'
$Jdk = Get-ChildItem 'C:\Program Files\Microsoft','C:\Program Files\Java','C:\Program Files\Eclipse Adoptium' -Directory -ErrorAction SilentlyContinue |
    Where-Object Name -match '^jdk-?21' | Select-Object -First 1 -ExpandProperty FullName
$env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')
$env:JAVA_HOME = $Jdk
$env:ANDROID_HOME = $Sdk
$env:PUB_CACHE = 'C:\pub-cache'
$env:SKIP_JDK_VERSION_CHECK = '1'
$env:MYSQL_PWD = $DbPass
$Db = @('--host=127.0.0.1', "--port=$DbPort", '--user=root', '--default-character-set=utf8mb4')
'@ | Set-Content C:\elsa\setup\env.ps1 -Encoding ascii
```

**Mỗi khối lệnh từ đây trở đi mở đầu bằng dòng nạp `env.ps1`**, vì phiên PowerShell mới không giữ biến của phiên cũ.

**Kiểm tra** (phải in ra đường dẫn JDK 21 và phiên bản git):

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
$Jdk; & "$Jdk\bin\java.exe" -version; git --version
```

---

## Bước 2 — MySQL 8

Bỏ qua bước này nếu máy đã có MySQL 8 dùng được.

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
$zip = 'C:\elsa\setup\mysql.zip'
curl.exe -fL --retry 3 -o $zip 'https://cdn.mysql.com/archives/mysql-8.0/mysql-8.0.40-winx64.zip'
& "$env:WINDIR\System32\tar.exe" -xf $zip -C 'C:\'
Rename-Item 'C:\mysql-8.0.40-winx64' 'C:\mysql'
@('[mysqld]','basedir=C:/mysql','datadir=C:/mysql/data',"port=$DbPort",'bind-address=127.0.0.1','mysqlx=0',
  'character-set-server=utf8mb4','collation-server=utf8mb4_unicode_ci','max_allowed_packet=64M') | Set-Content C:\mysql\my.ini -Encoding ascii
& C:\mysql\bin\mysqld.exe '--defaults-file=C:\mysql\my.ini' '--initialize-insecure'
"khoi tao: exit $LASTEXITCODE"
```

Đăng ký dịch vụ Windows để MySQL tự chạy cùng máy (báo người dùng bấm **Yes** ở UAC):

```powershell
@'
& 'C:\mysql\bin\mysqld.exe' '--install' 'MySQL80' '--defaults-file=C:\mysql\my.ini'
Start-Service MySQL80
'@ | Set-Content C:\elsa\setup\mysql_service.ps1 -Encoding ascii
Start-Process powershell -Verb RunAs -Wait -ArgumentList '-NoProfile -ExecutionPolicy Bypass -File C:\elsa\setup\mysql_service.ps1'
Get-Service MySQL80
```

Đặt mật khẩu `root` (chỉ chạy một lần, ngay sau khi khởi tạo):

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
Remove-Item env:MYSQL_PWD
& $Mysql @Db --skip-password -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '$DbPass';"
```

**Kiểm tra** (phải in ra `8.0.40` hoặc phiên bản MySQL 8 có sẵn):

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
& $Mysql @Db -N -e "SELECT VERSION();"
```

---

## Bước 3 — Lấy code

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
git clone -b main https://github.com/VanMo2003/elsa_store.git "$Root\elsa_store"
git clone -b nang-cap https://github.com/nangduan/elsa_store_fe.git "$Root\elsa_store_fe"
```

**Kiểm tra** — hai bên phải khớp nhau, nếu không app sẽ không gọi được BE:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
Select-String "$Root\elsa_store\src\main\resources\application.yaml" -Pattern 'context-path:|^\s+port: \d+' | ForEach-Object { $_.Line.Trim() }
Select-String "$Root\elsa_store_fe\lib\core\config\app_config.dart" -Pattern '_port = |_apiPath = ' | ForEach-Object { $_.Line.Trim() }
```

Kết quả đúng:

```
port: 8080
context-path: /tudo/api
static const int _port = 8080;
static const String _apiPath = '/tudo/api';
```

- BE ra `/elsa-store/api`: đây là bản code cũ. Thử `git -C C:\elsa\elsa_store checkout develop` rồi kiểm tra lại. Vẫn sai
  thì **dừng lại**, nhờ người dùng báo người gửi dự án đẩy code mới nhất lên GitHub. Đừng tự sửa code cho khớp.
- Chỉ khác nhau ở cổng: xem [Đổi cổng BE](#đổi-cổng-be).

---

## Bước 4 — Cơ sở dữ liệu

Tạo CSDL. BE tự tạo bảng khi khởi động nên không cần chạy script tạo bảng nào.

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
& $Mysql @Db -e "CREATE DATABASE IF NOT EXISTS tudo_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci"
& $Mysql @Db -N -e "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='tudo_db'"
```

### Dữ liệu mẫu `db.sql`

File `db.sql` (50 sản phẩm, một cửa hàng, vài khách) **không nằm trong repo**, người gửi dự án đưa riêng. Tìm trên máy:

```powershell
Get-ChildItem "$env:USERPROFILE\Downloads","$env:USERPROFILE\Desktop","$env:USERPROFILE\Documents",'C:\elsa' -Filter db.sql -Recurse -Depth 2 -ErrorAction SilentlyContinue | Select-Object FullName, Length
```

- **Có file** và số bảng ở lệnh trên là `0` → nạp như dưới đây. `db.sql` xoá và tạo lại bảng, nên **không nạp** khi
  `tudo_db` đã có dữ liệu mà chưa hỏi người dùng.
- **Không có file** → báo người dùng xin `db.sql` từ người gửi. Trong lúc chờ vẫn làm tiếp được: app chạy với CSDL trống,
  chỉ có tài khoản `admin123`, trang chủ chưa có sản phẩm. Muốn nạp sau thì dừng BE, chạy
  `DROP DATABASE tudo_db` (hỏi người dùng trước), tạo lại rồi nạp.

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
Copy-Item '<đường dẫn db.sql vừa tìm được>' C:\elsa\db.sql
& $Mysql @Db tudo_db -e "source C:/elsa/db.sql"
# Mật khẩu gốc của owner123 không được ghi lại: đặt thành 123456 (giống user01) trên máy này.
& $Mysql @Db tudo_db -e "UPDATE users u JOIN (SELECT password AS p FROM users WHERE username='user01') x SET u.password = x.p WHERE u.username='owner123'"
& $Mysql @Db -N -e "SELECT COUNT(*) FROM tudo_db.products"
```

**Kiểm tra:** dòng cuối in ra `50`. Ảnh sản phẩm đã có sẵn trong repo BE (`uploads/products`).

Tài khoản dùng thử:

| Vai trò | Tài khoản | Mật khẩu | Có khi |
|---|---|---|---|
| Quản trị | `admin123` | `admin123` | Luôn có (BE tự tạo) |
| Chủ cửa hàng | `owner123` | `123456` | Đã nạp `db.sql` |
| Khách | `user01`, `user02`, `user03` | `123456` | Đã nạp `db.sql` |

---

## Bước 5 — Chạy BE bằng IntelliJ IDEA

### 5.1 Claude: tải thư viện và biên dịch thử

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
Set-Location "$Root\elsa_store"
.\mvnw.cmd -q -DskipTests '-Dspotless.apply.skip=true' compile
"exit $LASTEXITCODE"
```

Phải là `exit 0`. Luôn giữ `-Dspotless.apply.skip=true` khi chạy Maven bằng dòng lệnh, nếu không Maven định dạng lại toàn
bộ mã nguồn. Không chạy `mvn test` đầy đủ: có một test nối thẳng vào CSDL.

### 5.2 Người dùng: mở dự án trong IntelliJ

Claude mở giúp:

```powershell
$idea = Get-ChildItem 'C:\Program Files\JetBrains',"$env:LOCALAPPDATA\Programs" -Recurse -Depth 3 -Filter idea64.exe -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName
Start-Process $idea -ArgumentList 'C:\elsa\elsa_store'
```

Rồi hướng dẫn người dùng:

1. Chấp nhận điều khoản ở lần mở đầu → bấm **Trust Project**.
2. Chờ thanh tiến trình góc dưới bên phải chạy hết (IntelliJ đang nạp Maven). Nếu hiện *Maven build scripts found* thì bấm
   **Load**.
3. **File → Project Structure → Project → SDK**: chọn JDK **21** (chưa có thì **Add SDK → JDK**, trỏ tới thư mục `$Jdk`).
4. Nếu hỏi về Lombok / *annotation processing* thì bấm **Enable**.

### 5.3 Claude: tạo cấu hình chạy

Mật khẩu MySQL trong `application.yaml` là của máy người viết. Không sửa file đó, chỉ đặt biến môi trường trong cấu hình
chạy (`.idea` đã bị git bỏ qua):

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
New-Item -ItemType Directory -Force "$Root\elsa_store\.idea\runConfigurations" | Out-Null
@"
<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="Fashion Store BE" type="Application" factoryName="Application">
    <envs>
      <env name="DB_URL" value="jdbc:mysql://localhost:$DbPort/tudo_db?useSSL=false&amp;allowPublicKeyRetrieval=true&amp;serverTimezone=Asia/Ho_Chi_Minh" />
      <env name="DB_USERNAME" value="root" />
      <env name="DB_PASSWORD" value="$DbPass" />
    </envs>
    <option name="MAIN_CLASS_NAME" value="com.example.elsa_store.ElsaStoreApplication" />
    <module name="elsa_store" />
    <option name="WORKING_DIRECTORY" value="`$PROJECT_DIR`$" />
    <method v="2">
      <option name="Make" enabled="true" />
    </method>
  </configuration>
</component>
"@ | Set-Content "$Root\elsa_store\.idea\runConfigurations\Fashion_Store_BE.xml" -Encoding ascii
```

### 5.4 Người dùng: chạy

Chọn **Fashion Store BE** ở ô cấu hình góc trên bên phải → bấm ▶ **Run**. Không thấy tên đó thì đóng rồi mở lại IntelliJ.

Cách tạo tay nếu vẫn không có: mở `src/main/java/com/example/elsa_store/ElsaStoreApplication.java` → bấm ▶ cạnh `main` →
**Modify Run Configuration** → ô **Environment variables** dán (đổi cổng, mật khẩu nếu khác) → **OK** → chạy:

```
DB_URL=jdbc:mysql://localhost:3306/tudo_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Ho_Chi_Minh;DB_USERNAME=root;DB_PASSWORD=elsa123
```

BE sẵn sàng khi cửa sổ Run có dòng `Started ElsaStoreApplication`. Cảnh báo `JWT_SIGNER_KEY is not set` là bình thường khi
chạy local.

**Kiểm tra** (Claude chạy; `owner123`, `user01` chỉ có khi đã nạp `db.sql`):

```powershell
foreach ($a in @(@('admin123','admin123'), @('owner123','123456'), @('user01','123456'))) {
    $body = @{ username = $a[0]; password = $a[1] } | ConvertTo-Json -Compress
    try { $r = Invoke-RestMethod -Method Post -Uri 'http://localhost:8080/tudo/api/auth/login' -ContentType 'application/json' -Body $body; "$($a[0]): $([bool]$r.data.accessToken)" }
    catch { "$($a[0]): LOI - $($_.Exception.Message)" }
}
"san pham: " + (Invoke-RestMethod 'http://localhost:8080/tudo/api/products?page=0&size=100').data.Count
```

Phải ra `True` và `san pham: 50` (CSDL trống thì chỉ `admin123` là `True`, sản phẩm `0`).

---

## Bước 6 — Flutter, Android SDK, máy ảo

### 6.1 Flutter 3.47.8

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
curl.exe -fL --retry 3 -o C:\elsa\setup\flutter.zip 'https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.47.8-stable.zip'
& "$env:WINDIR\System32\tar.exe" -xf C:\elsa\setup\flutter.zip -C 'C:\'
git config --global --add safe.directory C:/flutter
& $Flutter --version
```

Phải đúng dòng `Flutter 3.47.x`. Phiên bản này khớp với `pubspec.lock`, Gradle 8.14.3 và bộ sinh mã của dự án.

### 6.2 Biến môi trường cho Android Studio

Làm **trước khi** mở Android Studio lần đầu:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
[Environment]::SetEnvironmentVariable('ANDROID_HOME', $Sdk, 'User')
[Environment]::SetEnvironmentVariable('PUB_CACHE', $env:PUB_CACHE, 'User')
$p = [string][Environment]::GetEnvironmentVariable('Path', 'User')
foreach ($d in (Split-Path $Flutter), "$Sdk\platform-tools") { if (($p -split ';') -notcontains $d) { $p = "$d;$p" } }
[Environment]::SetEnvironmentVariable('Path', $p, 'User')
```

### 6.3 Android SDK

Công cụ dòng lệnh (bỏ qua nếu đã có `$Sdk\cmdline-tools\latest`):

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
curl.exe -fL --retry 3 -o C:\elsa\setup\cmdline.zip 'https://dl.google.com/android/repository/commandlinetools-win-13114758_latest.zip'
New-Item -ItemType Directory -Force "$Sdk\cmdline-tools", C:\elsa\setup\cmdline | Out-Null
& "$env:WINDIR\System32\tar.exe" -xf C:\elsa\setup\cmdline.zip -C C:\elsa\setup\cmdline
Move-Item C:\elsa\setup\cmdline\cmdline-tools "$Sdk\cmdline-tools\latest"
```

Hỏi người dùng có đồng ý [giấy phép Android SDK](https://developer.android.com/studio/terms) không. Đồng ý thì chạy
(tải khá lâu, chạy nền):

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
$sm = "$Sdk\cmdline-tools\latest\bin\sdkmanager.bat"
1..60 | ForEach-Object { 'y' } | & $sm "--sdk_root=$Sdk" --licenses
& $sm "--sdk_root=$Sdk" 'platform-tools' 'emulator' 'platforms;android-36' 'build-tools;36.0.0' 'ndk;28.2.13676358' 'cmake;3.22.1' 'system-images;android-36;google_apis;x86_64'
"exit $LASTEXITCODE"
```

### 6.4 Máy ảo

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
'no' | & "$Sdk\cmdline-tools\latest\bin\avdmanager.bat" create avd -n Fashion_Pixel -k 'system-images;android-36;google_apis;x86_64' -d pixel_7
& "$Sdk\emulator\emulator.exe" -list-avds
& "$Sdk\emulator\emulator.exe" -accel-check
```

`-accel-check` phải có `installed and usable`. Nếu không, bật Windows Hypervisor Platform (UAC) rồi **nhờ người dùng khởi
động lại máy**:

```powershell
Start-Process powershell -Verb RunAs -Wait -ArgumentList '-NoProfile -Command Enable-WindowsOptionalFeature -Online -FeatureName HypervisorPlatform -All -NoRestart'
```

Khởi động lại rồi vẫn không được thì nhờ người dùng bật Virtualization (Intel VT-x / AMD-V) trong BIOS.

### 6.5 JDK và bộ nhớ cho Gradle

Gradle 8.14.3 của dự án chạy được tới Java 24, trong khi JDK đi kèm Android Studio có thể mới hơn. Chỉ định JDK 21:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
& $Flutter config --jdk-dir "$Jdk"
```

Cài đặt này lưu trong `AppData`. Nếu Claude đang chạy trong ứng dụng desktop, nhờ người dùng **tự dán** lệnh sau vào một cửa
sổ PowerShell của họ (thay bằng đường dẫn `$Jdk` thật) để Android Studio cũng nhận:

```powershell
C:\flutter\bin\flutter.bat config --jdk-dir "C:\Program Files\Microsoft\jdk-21.x.x"
```

Dự án cho Gradle dùng tới 8 GB RAM. Máy có từ 16 GB RAM trở xuống thì hạ xuống 3 GB (chỉ tác động máy này, không sửa repo):

```powershell
$f = "$env:USERPROFILE\.gradle\gradle.properties"
New-Item -ItemType Directory -Force (Split-Path $f) | Out-Null
if (-not (Test-Path $f) -or -not (Select-String $f -Pattern '^org\.gradle\.jvmargs' -Quiet)) { Add-Content $f "`norg.gradle.jvmargs=-Xmx3G -XX:MaxMetaspaceSize=1G" -Encoding ascii }
```

---

## Bước 7 — Chạy app bằng Android Studio

### 7.1 Claude: tải gói và build thử

Lần đầu Gradle tải nhiều thứ nên chạy nền. Build được ở đây thì bấm Run trong Android Studio sẽ nhanh.

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
Set-Location "$Root\elsa_store_fe"
& $Flutter pub get
& $Flutter build apk --debug
"exit $LASTEXITCODE"
```

Phải có dòng `Built build\app\outputs\flutter-apk\app-debug.apk`.

- **Không cần** chạy `build_runner`: các file sinh mã đã có trong repo.
- Sau khi build, `git status` báo đổi `lib/core/config/dev_host.dart` và vài file trong `linux/`, `macos/`, `windows/`. Đó là
  file tự sinh, bỏ qua.

### 7.2 Người dùng: thiết lập Android Studio lần đầu

1. Mở Android Studio → trình cài đặt chọn **Custom** (đừng chọn Standard).
2. Màn **SDK Components Setup**: ô **Android SDK Location** điền `C:\Android\Sdk` → **Next** → **Finish**. Nhờ vậy nó dùng
   bộ SDK đã cài, không tải bộ thứ hai.
3. Màn hình chào → **Plugins** → tìm **Flutter** → **Install** (tự kèm Dart) → **Restart IDE**.
4. **Open** → chọn `C:\elsa\elsa_store_fe` → **Trust Project**. Mở đúng thư mục này, không mở thư mục `android` bên trong.
5. **Settings → Languages & Frameworks → Flutter → Flutter SDK path**: `C:\flutter` → **OK**.
6. Nếu có thanh *Pub get has not been run* thì bấm **Pub get**.

### 7.3 Người dùng: chạy

1. BE vẫn đang chạy trong IntelliJ.
2. Ô chọn thiết bị trên thanh công cụ → **Open Android Emulator: Fashion_Pixel** (hoặc **Device Manager** → ▶). Chờ máy ảo
   lên màn hình chính.
3. Chọn cấu hình **main.dart** → bấm ▶ **Run**. Không có thì **Run → Edit Configurations → + → Flutter**, ô *Dart
   entrypoint* chọn `lib/main.dart`.

**Kiểm tra** (Claude chụp màn hình máy ảo để xem):

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; . C:\elsa\setup\env.ps1
& "$Sdk\platform-tools\adb.exe" shell screencap -p /sdcard/man_hinh.png
& "$Sdk\platform-tools\adb.exe" pull /sdcard/man_hinh.png C:\elsa\man_hinh.png
```

App mở trang chủ có sản phẩm và ảnh (nếu đã nạp `db.sql`), đăng nhập `user01` / `123456` hoặc `admin123` / `admin123`
được. App tự gọi BE qua `http://10.0.2.2:8080/tudo/api` nên không phải cấu hình địa chỉ. Địa chỉ đang dùng xem ở
**Cài đặt → Máy chủ** trong app.

---

## Bước 8 — Kiểm tra cuối và báo người dùng

- [ ] BE chạy từ IntelliJ, có dòng `Started ElsaStoreApplication`.
- [ ] Đăng nhập qua API trả `True`.
- [ ] App chạy từ Android Studio trên máy ảo và đăng nhập được.
- [ ] Đã nạp `db.sql`, hoặc đã báo người dùng là còn thiếu file này.

Báo lại người dùng: các tài khoản ở Bước 4, phần nào chưa làm được, và cách chạy những lần sau: **IntelliJ** → Run
*Fashion Store BE* → **Android Studio** → bật máy ảo → Run *main.dart*. MySQL tự chạy cùng Windows.

Sau khi mọi thứ chạy ổn, có thể hỏi người dùng để xoá các file cài đặt đã tải trong `C:\elsa\setup` (`*.zip`, `cmdline`).

---

## Phần tuỳ chọn

### Chạy trên điện thoại Android thật

1. Mở cổng 8080 cho mạng Private (UAC):

   ```powershell
   Start-Process powershell -Verb RunAs -Wait -ArgumentList '-NoProfile -Command New-NetFirewallRule -DisplayName FashionStoreBE -Direction Inbound -Protocol TCP -LocalPort 8080 -Action Allow -Profile Private'
   ```

2. Điện thoại và máy tính dùng **cùng Wi-Fi**. Trên điện thoại bật **Gỡ lỗi USB**, cắm cáp, chấp nhận máy tính.
3. Chọn điện thoại trong Android Studio → Run. Gradle tự ghi IP Wi-Fi của máy tính vào app; đổi mạng thì chạy lại.

### Đổi cổng BE

Ví dụ dùng cổng `8085`:

- IntelliJ: thêm biến môi trường `SERVER_PORT=8085` vào cấu hình *Fashion Store BE*.
- Android Studio: **Edit Configurations → main.dart → Additional run args** điền
  `--dart-define=API_BASE_URL=http://10.0.2.2:8085/tudo/api` (điện thoại thật thì thay `10.0.2.2` bằng IP máy tính).
- Đổi `8080` thành `8085` trong các lệnh kiểm tra của file này.

### Dịch vụ ngoài

Không có khoá nào dưới đây thì app vẫn chạy. Muốn bật thì thêm biến môi trường vào cấu hình chạy trong IntelliJ. Không ghi
khoá vào file trong repo.

| Tính năng | Khi thiếu | Cách bật |
|---|---|---|
| Trợ lý AI | Nút AI ẩn | `GEMINI_API_KEY` |
| Gửi email, OTP quên mật khẩu | Mã OTP in ra log BE trong IntelliJ | `MAIL_USERNAME`, `MAIL_PASSWORD` (App Password của Gmail) |
| Thông báo đẩy | Chỉ có thông báo trong app | `FIREBASE_CREDENTIALS` cho BE và `android/app/google-services.json` cho FE |
| Thanh toán VNPay | — | Có sẵn tài khoản sandbox, dùng được ngay |
| "Thẻ giả lập (demo)" | Đơn không thanh toán được | Cần dự án `bank_mock` riêng (cổng 8091), không có trong hai repo trên. Khi thử đặt hàng hãy chọn **COD** hoặc **VNPay** |

Chi tiết: `docs/HUONG_DAN_CAI_DAT.md` và `README.md` trong repo BE.

---

## Lỗi thường gặp

| Hiện tượng | Cách xử lý |
|---|---|
| `Java version 17 or higher is required` dù đã có JDK 21 | Script của Google đọc sai chuỗi phiên bản `21`. Đặt `$env:SKIP_JDK_VERSION_CHECK='1'` (`env.ps1` đã có) |
| `Unknown MySQL server host '127'` | PowerShell cắt `-h127.0.0.1` ở dấu chấm. Viết trong ngoặc: `"--host=127.0.0.1"` |
| BE: `Access denied for user 'root'` | Sai `DB_PASSWORD` trong cấu hình chạy, hoặc đang chạy cấu hình khác *Fashion Store BE* |
| BE: `Communications link failure` | MySQL chưa chạy (mở `services.msc` → `MySQL80` → Start) hoặc sai cổng trong `DB_URL` |
| BE: `Unknown database 'tudo_db'` | Chưa làm Bước 4 |
| BE: `Port 8080 was already in use` | BE đang chạy ở chỗ khác, hoặc xem [Đổi cổng BE](#đổi-cổng-be) |
| IntelliJ: `cannot find symbol` ở getter / builder, lỗi Lombok `TypeTag` | Project SDK phải là JDK 21; bật *Annotation Processing*; Maven → **Reload All Maven Projects** |
| Gradle: `Could not close incremental caches`, `this and base files have different roots` | Code và `PUB_CACHE` khác ổ đĩa. Đặt cùng ổ, xoá thư mục `build`, chạy lại `flutter pub get` |
| Gradle: `Storage for [...] is already registered` | Tiến trình Kotlin chạy nền còn giữ trạng thái của lần build hỏng trước. Đóng Android Studio, khởi động lại máy, xoá thư mục `build` rồi build lại |
| Gradle: `Unsupported class file major version` | Gradle đang chạy bằng JDK quá mới: làm lại Bước 6.5 |
| Gradle: hết bộ nhớ, `Gradle build daemon disappeared` | Hạ RAM cho Gradle ở Bước 6.5, đóng bớt chương trình |
| Gradle: `licenses have not been accepted` | Chạy lại lệnh `--licenses` ở Bước 6.3 |
| Android Studio: không thấy gói Dart, import đỏ toàn bộ | Đóng hẳn rồi mở lại Android Studio (để nhận `PUB_CACHE`), bấm **Pub get** |
| Máy ảo không lên | Xem lại `-accel-check` ở Bước 6.4 |
| Tên người dùng Windows có dấu, máy ảo lỗi đường dẫn | Đặt biến `ANDROID_AVD_HOME=C:\Android\avd` (User), tạo lại máy ảo |
| App báo mất kết nối | BE chưa chạy, hoặc cổng / đường dẫn hai bên không khớp (xem **Kiểm tra** ở Bước 3) |
| Trang chủ không có sản phẩm | Chưa nạp `db.sql` (Bước 4) |
