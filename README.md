<div align="center" dir="rtl">

# ⚡ Eldod Hotspot Ultra

### مركز تحكم شخصي احترافي لتشغيل وإدارة الـ Hotspot على لينكس من الطرفية

<br>

```text
███████╗██╗     ██████╗  ██████╗ ██████╗
██╔════╝██║     ██╔══██╗██╔═══██╗██╔══██╗
█████╗  ██║     ██║  ██║██║   ██║██║  ██║
██╔══╝  ██║     ██║  ██║██║   ██║██║  ██║
███████╗███████╗██████╔╝╚██████╔╝██████╔╝
╚══════╝╚══════╝╚═════╝  ╚═════╝ ╚═════╝

        HOTSPOT ULTRA :: PERSONAL TERMINAL COMMAND CENTER
```

<br>

![Linux](https://img.shields.io/badge/Linux-Supported-22c55e?style=for-the-badge&logo=linux)
![Python](https://img.shields.io/badge/Python-3.x-2563eb?style=for-the-badge&logo=python)
![NetworkManager](https://img.shields.io/badge/NetworkManager-Required-f97316?style=for-the-badge)
![Terminal](https://img.shields.io/badge/UI-Terminal-06b6d4?style=for-the-badge)
![Eldod](https://img.shields.io/badge/Project-Eldod_Hotspot_Ultra-a855f7?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Ready-16a34a?style=for-the-badge)

</div>

---

<div dir="rtl">

## 🚀 ما هي الأداة؟

**Eldod Hotspot Ultra** هي أداة طرفية شخصية واحترافية لتشغيل وإدارة نقطة اتصال Wi-Fi Hotspot على لينكس، خصوصًا عندما يكون اللابتوب متصلًا بالإنترنت عن طريق كابل Ethernet وتريد مشاركة الإنترنت عبر الواي فاي.

بدلًا من كتابة أوامر `nmcli` يدويًا كل مرة، هذه الأداة تحول العملية إلى مركز تحكم Terminal منظم وسريع:

- تشغيل Hotspot
- إيقاف Hotspot
- إعادة التشغيل
- تغيير اسم الشبكة وكلمة المرور
- عرض حالة الاتصال والشبكات
- عرض الأجهزة المتصلة
- مراقبة الأجهزة بشكل حي
- فحص متقدم للأجهزة المتصلة
- تشخيص مشاكل NetworkManager

---

## ✨ المميزات

```text
╔════════════════════════════════════════════╗
║              ELDOD FEATURE MATRIX         ║
╠════════════════════════════════════════════╣
║  Start / Stop Hotspot              ✅      ║
║  Interactive Terminal Menu         ✅      ║
║  Client Radar                      ✅      ║
║  Live Device Watch                 ✅      ║
║  Deep Scan with nmap               ✅      ║
║  Network Diagnostics               ✅      ║
║  Advanced Config                   ✅      ║
║  Multi-distro manual support       ✅      ║
╚════════════════════════════════════════════╝
```

---

## 📁 هيكل المشروع

```text
hotspot-eldod/
├── hotspot
├── install.sh
└── README.md
```

| الملف | الوصف |
|---|---|
| `hotspot` | الملف الرئيسي للأداة |
| `install.sh` | ملف التثبيت على النظام |
| `README.md` | شرح الأداة وطريقة الاستخدام |

---

## 🧠 فكرة العمل

الأداة تعتمد على أدوات لينكس القياسية:

- `Python 3`
- `NetworkManager`
- `nmcli`
- `iw`
- `dnsmasq`
- `arp-scan`
- `nmap`
- `avahi-utils`

وتقوم بإنشاء Hotspot عبر NetworkManager باستخدام وضع:

```text
ipv4.method shared
802-11-wireless.mode ap
```

---

## 🛠️ التثبيت السريع

بعد تحميل المشروع:

```bash
cd hotspot-eldod
chmod +x install.sh
./install.sh
```

بعدها شغّل الأداة:

```bash
hotspot
```

---

## ⚡ الأوامر السريعة

| الأمر | الوظيفة |
|---|---|
| `hotspot` | فتح مركز التحكم |
| `hotspot -start` | تشغيل الهوتسبوت |
| `hotspot -stop` | إيقاف الهوتسبوت |
| `hotspot -restart` | إعادة تشغيل الهوتسبوت |
| `hotspot -status` | عرض الحالة |
| `hotspot -clients` | عرض الأجهزة المتصلة |
| `hotspot -watch` | مراقبة الأجهزة بشكل حي |
| `hotspot -scan` | فحص متقدم للأجهزة |
| `hotspot -set "SSID" "PASSWORD"` | تغيير اسم الشبكة وكلمة المرور |
| `hotspot -diagnostics` | تشخيص مشاكل الشبكة |
| `hotspot -config` | فتح ملف الإعدادات |
| `hotspot -delete` | حذف اتصال الهوتسبوت من NetworkManager |

---

## 🖥️ الواجهة التفاعلية

عند تشغيل:

```bash
hotspot
```

ستظهر لك واجهة مثل:

```text
╔══════════════════════════════════════════════════════════════════════╗
║  ELDOD HOTSPOT ULTRA  :: Personal Terminal Command Center           ║
╠══════════════════════════════════════════════════════════════════════╣
║  Status: ONLINE   SSID: Eldod-Hotspot   IFACE: wlp2s0              ║
╚══════════════════════════════════════════════════════════════════════╝

COMMANDS
────────────────────────────────────────────────────────────────────────
1) Start Hotspot
2) Stop Hotspot
3) Restart Hotspot
4) Change SSID / Password
5) Client Radar
6) Live Radar
7) Deep Scan Connected Devices
8) Status
9) Diagnostics
10) Advanced Config
11) Delete Hotspot Connection
0) Exit
```

---

## 📡 عرض الأجهزة المتصلة

لعرض الأجهزة:

```bash
hotspot -clients
```

تحاول الأداة عرض أكبر قدر ممكن من المعلومات المتاحة، مثل:

- IP Address
- MAC Address
- Hostname
- Vendor
- هل الجهاز يستخدم Private MAC
- Signal
- RX / TX Bytes
- RX / TX Packets
- Bitrate
- Connected Time
- Inactive Time
- DHCP Lease
- Neighbor State
- Ping Latency

مثال:

```text
DEVICE #1
════════════════════════════════════════════════════════════════
IP Address       : 10.42.0.46
Hostname         : Unknown
MAC Address      : 16:b2:60:a7:85:11
Vendor           : Unknown
Private MAC      : Yes - likely randomized/private MAC
Neighbor State   : REACHABLE
Ping Latency     : 12.4 ms

WiFi Link
Signal           : -34 dBm / Excellent
RX Bytes         : 465.2 KB
TX Bytes         : 2.5 MB
Connected Time   : 5m 20s
```

---

## 🛰️ Live Radar

لمراقبة الأجهزة المتصلة بشكل حي:

```bash
hotspot -watch
```

هذا الوضع يحدّث البيانات تلقائيًا ويعرض الأجهزة المتصلة بشكل مستمر.

للخروج:

```bash
Ctrl + C
```

---

## 🔎 Deep Scan

لفحص أعمق للأجهزة المتصلة:

```bash
hotspot -scan
```

هذا الأمر يستخدم `nmap` لمحاولة معرفة المنافذ والخدمات الظاهرة على الأجهزة المتصلة.

> استخدم هذا الأمر فقط على شبكتك وأجهزتك المصرح لك بفحصها.

---

# 🐧 التثبيت حسب التوزيعة

## Pop!_OS / Ubuntu / Debian

```bash
sudo apt update
sudo apt install -y python3 network-manager iw dnsmasq-base ieee-data arp-scan nmap avahi-utils
sudo install -m 755 ./hotspot /usr/local/bin/hotspot
```

---

## Fedora

```bash
sudo dnf install -y python3 NetworkManager iw dnsmasq nmap avahi arp-scan ieee-data
sudo install -m 755 ./hotspot /usr/local/bin/hotspot
```

---

## Arch Linux / Manjaro

```bash
sudo pacman -S --needed python networkmanager iw dnsmasq nmap avahi arp-scan ieee-data
sudo install -m 755 ./hotspot /usr/local/bin/hotspot
```

---

## openSUSE

```bash
sudo zypper install -y python3 NetworkManager iw dnsmasq nmap avahi arp-scan ieee-data
sudo install -m 755 ./hotspot /usr/local/bin/hotspot
```

---

## ⚙️ ملف الإعدادات

مكان ملف الإعدادات الافتراضي:

```bash
/etc/eldod-hotspot.conf
```

مثال:

```bash
CON_NAME="eldod-hotspot"
SSID="Eldod-Hotspot"
PASSWORD="12345678"
WIFI_IFACE="auto"
BAND="bg"
CHANNEL="6"
IPV4_ADDRESS="10.42.0.1/24"
```

لفتحه:

```bash
hotspot -config
```

---

## 🧩 شرح أهم الإعدادات

| الإعداد | المعنى |
|---|---|
| `CON_NAME` | اسم الاتصال داخل NetworkManager |
| `SSID` | اسم شبكة الهوتسبوت |
| `PASSWORD` | كلمة مرور الشبكة |
| `WIFI_IFACE` | كارت الواي فاي، مثل `wlp2s0` أو `auto` |
| `BAND` | `bg` للـ 2.4GHz أو `a` للـ 5GHz |
| `CHANNEL` | قناة البث، ويفضل 1 أو 6 أو 11 |
| `IPV4_ADDRESS` | عنوان بوابة الشبكة |

---

## 🧯 حل المشاكل الشائعة

### الشبكة تظهر لكن الهاتف لا يتصل

جرّب:

```bash
hotspot -restart
```

أو:

```bash
sudo systemctl restart NetworkManager
hotspot -start
```

---

### الأجهزة لا تظهر في قائمة Clients

افتح أي موقع من الجهاز المتصل ثم نفّذ:

```bash
hotspot -clients
```

بعض الهواتف لا ترسل اسم الجهاز أو تستخدم Private MAC.

---

### الأمر hotspot غير معروف

تأكد من التثبيت:

```bash
which hotspot
```

لو لم يظهر مسار، ثبّت الملف يدويًا:

```bash
sudo install -m 755 ./hotspot /usr/local/bin/hotspot
```

---

### تشخيص كامل

```bash
hotspot -diagnostics
```

---

## 🔐 ملاحظات أمنية

- استخدم كلمة مرور قوية.
- لا تستخدم الهوتسبوت في بيئة عامة بدون داع.
- لا تفحص أجهزة لا تملكها باستخدام `hotspot -scan`.
- بعض الهواتف تستخدم Private MAC وهذا طبيعي لحماية الخصوصية.

---

## 🛣️ أفكار تطوير مستقبلية

- [ ] تصدير الأجهزة المتصلة إلى JSON
- [ ] تصدير الأجهزة المتصلة إلى CSV
- [ ] سجل للأجهزة التي اتصلت سابقًا
- [ ] إحصائيات Bandwidth لكل جهاز
- [ ] إشعار عند دخول جهاز جديد
- [ ] تثبيت تلقائي متعدد التوزيعات
- [ ] دعم systemd service
- [ ] واجهة Terminal أكثر تقدمًا باستخدام Textual أو Rich

---

## 🧪 اختبار سريع بعد التثبيت

```bash
hotspot -status
hotspot -start
hotspot -clients
```

---

## 🧠 ملاحظة مهمة عن معلومات الأجهزة

ليس كل جهاز يعطي كل بياناته.  
الهواتف الحديثة غالبًا تستخدم:

```text
Private MAC / Randomized MAC
```

لذلك قد تظهر الشركة المصنعة `Unknown`، وقد لا يظهر اسم الجهاز.

هذا ليس خطأ في الأداة، بل سياسة خصوصية من الجهاز نفسه.

---

<div align="center">

## ⚡ Built for Linux power users

```text
          LAN IN  ───────►  LAPTOP  ───────►  WIFI OUT
         Ethernet          Eldod              Hotspot
                          Command Center
```

**Eldod Hotspot Ultra**  
Personal. Terminal-first. Clean. Fast. Powerful.

```text
╭────────────────────────────────────────────╮
│   ELDOD MODE: ON                           │
│   SIGNAL: STRONG                           │
│   TERMINAL ENERGY: ABSOLUTELY ILLEGAL 😄   │
╰────────────────────────────────────────────╯
```

</div>

</div>
