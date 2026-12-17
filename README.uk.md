```markdown
[English](README.md) | **Українська**

# Корпоративна мережа — Етап 1: Базова сегментація та міжвланова маршрутизація

![Cisco Packet Tracer](https://img.shields.io/badge/Simulator-Cisco%20Packet%20Tracer-1BA0D7?style=flat-square&logo=cisco)
![Status](https://img.shields.io/badge/Stage-01%20Completed-success?style=flat-square)

## Навігація по серії та передумови
* **Попередній етап:** Немає (початковий крок проєкту)
* **Поточний етап:** `corp-net-01-core-segmentation` (L2/L3 сегментація та DHCP)
* **Наступний етап:** `corp-net-02-ssh-l2-l3-hardening` *(У розробці)*

---

## Опис проєкту
Цей репозиторій є першим етапом ітеративної побудови корпоративної мережі в Cisco Packet Tracer. Мета етапу — логічно розділити локальну мережу за допомогою VLAN, ізолювати невикористані порти комутатора, налаштувати маршрутизацію між VLAN (Router-on-a-Stick) та автоматичну видачу IP-адрес через DHCP.

## Топологія мережі
![Топологія мережі](topology/network-topology.png)

## План IP-адресації та VLAN

| VLAN ID | Назва сегмента | Підмережа (CIDR) | Шлюз (Gateway) | Пристрої та порти |
| :--- | :--- | :--- | :--- | :--- |
| **10** | `Admins` | `10.10.10.0/24` | `10.10.10.1` | `Admin-PC1` (`Fa0/1`), `Admin-PC2` (`Fa0/2`) — DHCP |
| **20** | `Users` | `10.10.20.0/24` | `10.10.20.1` | `User-PC1` (`Fa0/3`), `User-PC2` (`Fa0/4`) — DHCP |
| **30** | `Servers` | `10.10.30.0/24` | `10.10.30.1` | `Web-DNS-Server` (`10.10.30.10`), `Syslog-NTP-Server` (`10.10.30.11`) |
| **99** | `Management` | `10.10.99.0/24` | `10.10.99.1` | SVI комутатора `SW1` (`10.10.99.2/24`) |
| **999** | `Blackhole` | Без IP | Немає | Вільні порти (`Fa0/7–24`, `G0/2`) — `shutdown` |

---

## Реалізовані налаштування та базовий захист

| Механізм / Функція | Пристрій | Опис та призначення |
| :--- | :--- | :--- |
| **Базовий захист** | `R1`, `SW1` | Налаштовано `hostname`, `banner motd`, `service password-encryption`, `enable secret` та пароль на консолі з `logging synchronous`. |
| **L2 сегментація** | `SW1` | Трафік розділено між VLAN для адміністраторів, користувачів, серверів, управління та карантину. |
| **Ізоляція вільних портів** | `SW1` | Усі невикористані порти (`Fa0/7–24`, `G0/2`) переведено у `VLAN 999` та вимкнено (`shutdown`) для захисту від несанкціонованого підключення. |
| **802.1Q Trunk** | `SW1` ↔ `R1` | Налаштовано транковий канал на `G0/1` із дозволом лише робочих VLAN (`10,20,30,99`). |
| **Router-on-a-Stick і DHCP** | `R1` | Створено суб-інтерфейси `.10`, `.20`, `.30`, `.99` (`dot1Q`) та DHCP-пули з виключенням перших 10 статичних адрес (`.1–.10`). |

*Повні файли конфігурацій знаходяться в папці [`configs/`](configs/) (`router-r1.cfg` та `switch-sw1.cfg`).*

---

## Докази верифікації

### 1. Розподіл VLAN та портів (`show vlan brief`)
![VLAN Brief](screenshots/show-vlan-brief.png)

### 2. Статус суб-інтерфейсів маршрутизатора (`show ip interface brief`)
![IP Interface Brief](screenshots/show-ip-int-brief.png)

### 3. Перевірка міжвланової зв'язності (`ping`)
![Ping Verification](screenshots/ping-verification.png)

---

## Структура репозиторію
```text
├── README.md                 # Основний звіт англійською мовою
├── README.uk.md              # Повна версія звіту українською мовою
├── topology/
│   ├── topology.pkt   # Файл проєкту Cisco Packet Tracer
│   └── network-topology.png  # Експортована схема мережі
├── configs/
│   ├── router-r1.cfg         # Повна конфігурація R1
│   └── switch-sw1.cfg        # Повна конфігурація SW1
└── screenshots/              # Скріншоти верифікації