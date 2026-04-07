#!/bin/bash
# ============================================================
#         ZEQTORA SSH PANEL - Advanced Management Script
#         Author: Zeqtora Team
#         Version: 3.0
# ============================================================

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
WHITE='\033[1;37m'
NC='\033[0m'
BOLD='\033[1m'
DIM='\033[2m'

# Check root
if [[ $EUID -ne 0 ]]; then
    echo -e "${RED}[ERROR] This script must be run as root!${NC}"
    exit 1
fi

# ============================================================
# UTILITY FUNCTIONS
# ============================================================
msg_ok()    { echo -e "${GREEN}[OK]${NC} $1"; }
msg_err()   { echo -e "${RED}[ERR]${NC} $1"; }
msg_info()  { echo -e "${CYAN}[INFO]${NC} $1"; }
msg_warn()  { echo -e "${YELLOW}[WARN]${NC} $1"; }

press_any() { echo -e "\n${DIM}Press any key to continue...${NC}"; read -rn1; }

get_ip() {
    curl -s ifconfig.me 2>/dev/null || hostname -I | awk '{print $1}'
}

# ============================================================
# HEADER / BANNER
# ============================================================
show_banner() {
    clear
    echo -e "${CYAN}${BOLD}"
    echo "  ╔══════════════════════════════════════════════════════╗"
    echo "  ║          ZEQTORA SSH PANEL  v3.0                     ║"
    echo "  ║     Advanced VPS & SSH Management Toolkit            ║"
    echo "  ╚══════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    local ip; ip=$(get_ip)
    local uptime; uptime=$(uptime -p 2>/dev/null || uptime)
    local cpu; cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
    local mem; mem=$(free -m | awk '/Mem:/{printf "%.0f%%", $3/$2*100}')
    local disk; disk=$(df -h / | awk 'NR==2{print $5}')
    echo -e "  ${WHITE}Server IP :${NC} ${GREEN}$ip${NC}  |  ${WHITE}Uptime :${NC} ${YELLOW}$uptime${NC}"
    echo -e "  ${WHITE}CPU Usage :${NC} ${CYAN}${cpu}%${NC}  |  ${WHITE}RAM :${NC} ${CYAN}$mem${NC}  |  ${WHITE}Disk :${NC} ${CYAN}$disk${NC}"
    echo -e "  ${DIM}─────────────────────────────────────────────────────${NC}"
}

# ============================================================
# MAIN MENU
# ============================================================
main_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  MAIN MENU${NC}"
    echo -e "  ${CYAN}[1]${NC}  SSH User Management"
    echo -e "  ${CYAN}[2]${NC}  OpenVPN Management"
    echo -e "  ${CYAN}[3]${NC}  Xray / V2Ray / Trojan"
    echo -e "  ${CYAN}[4]${NC}  Nginx & SNI Management"
    echo -e "  ${CYAN}[5]${NC}  SSL/TLS Certificate Manager"
    echo -e "  ${CYAN}[6]${NC}  Firewall & Security"
    echo -e "  ${CYAN}[7]${NC}  System Monitor"
    echo -e "  ${CYAN}[8]${NC}  Backup & Restore"
    echo -e "  ${CYAN}[9]${NC}  Network Tools"
    echo -e "  ${CYAN}[10]${NC} Speedtest & Benchmark"
    echo -e "  ${CYAN}[11]${NC} Service Manager"
    echo -e "  ${CYAN}[12]${NC} System Update & Cleanup"
    echo -e "  ${CYAN}[13]${NC} Cron Job Manager"
    echo -e "  ${CYAN}[14]${NC} Log Viewer"
    echo -e "  ${CYAN}[15]${NC} Reboot / Shutdown"
    echo -e "  ${MAGENTA}[16]${NC} ${BOLD}⚡ Automation Engine${NC}"
    echo -e "  ${MAGENTA}[17]${NC} ${BOLD}🔐 SSH Stealth (TLS/SNI)${NC}"
    echo -e "  ${RED}[0]${NC}  Exit"
    echo -e "  ${DIM}─────────────────────────────────────────────────────${NC}"
    echo -ne "  ${WHITE}Select option: ${NC}"
    read -r MAIN_OPT
    case $MAIN_OPT in
        1)  ssh_user_menu ;;
        2)  openvpn_menu ;;
        3)  xray_menu ;;
        4)  nginx_menu ;;
        5)  ssl_menu ;;
        6)  firewall_menu ;;
        7)  system_monitor ;;
        8)  backup_menu ;;
        9)  network_tools_menu ;;
        10) speedtest_menu ;;
        11) service_manager_menu ;;
        12) system_update_menu ;;
        13) cron_menu ;;
        14) log_viewer_menu ;;
        15) reboot_shutdown_menu ;;
        16) automation_menu ;;
        17) stealth_ssh_menu ;;
        0)  echo -e "${GREEN}Goodbye!${NC}"; exit 0 ;;
        *)  msg_warn "Invalid option"; sleep 1; main_menu ;;
    esac
}

# ============================================================
# 1. SSH USER MANAGEMENT
# ============================================================
ssh_user_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  SSH USER MANAGEMENT${NC}"
    echo -e "  ${CYAN}[1]${NC}  Add SSH User"
    echo -e "  ${CYAN}[2]${NC}  Delete SSH User"
    echo -e "  ${CYAN}[3]${NC}  Extend User Expiry"
    echo -e "  ${CYAN}[4]${NC}  Lock / Unlock User"
    echo -e "  ${CYAN}[5]${NC}  Change User Password"
    echo -e "  ${CYAN}[6]${NC}  List All Users"
    echo -e "  ${CYAN}[7]${NC}  Check Online Users"
    echo -e "  ${CYAN}[8]${NC}  Set Max Logins Per User"
    echo -e "  ${CYAN}[9]${NC}  Trial Account Creator"
    echo -e "  ${CYAN}[10]${NC} User Bandwidth Monitor"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) add_ssh_user ;;
        2) del_ssh_user ;;
        3) extend_user ;;
        4) lock_unlock_user ;;
        5) change_user_pass ;;
        6) list_users ;;
        7) check_online_users ;;
        8) set_max_logins ;;
        9) trial_account ;;
        10) user_bandwidth ;;
        0) main_menu ;;
        *) ssh_user_menu ;;
    esac
}

add_ssh_user() {
    show_banner
    echo -e "${WHITE}${BOLD}  ADD SSH USER${NC}\n"
    echo -ne "  Username        : "; read -r USERNAME
    echo -ne "  Password        : "; read -rs PASSWD; echo
    echo -ne "  Expiry Days     : "; read -r DAYS
    echo -ne "  Max Logins [2]  : "; read -r MAXLOGINS
    MAXLOGINS=${MAXLOGINS:-2}
    EXPIRY=$(date -d "+${DAYS} days" +%Y-%m-%d 2>/dev/null || date -v+"${DAYS}"d +%Y-%m-%d)
    IP=$(get_ip)

    if id "$USERNAME" &>/dev/null; then
        msg_err "User $USERNAME already exists!"
        press_any; ssh_user_menu; return
    fi

    # Create user with /bin/false shell (SSH tunneling only — no shell access)
    useradd -M -s /bin/false -e "$EXPIRY" "$USERNAME"
    echo "$USERNAME:$PASSWD" | chpasswd

    # Allow /bin/false in sshd if not already
    grep -q '/bin/false' /etc/shells 2>/dev/null || echo '/bin/false' >> /etc/shells
    grep -q '/usr/sbin/nologin' /etc/shells 2>/dev/null || echo '/usr/sbin/nologin' >> /etc/shells

    # Set max logins
    sed -i "/^$USERNAME.*maxlogins/d" /etc/security/limits.conf
    echo "$USERNAME hard maxlogins $MAXLOGINS" >> /etc/security/limits.conf

    # Ensure SSH allows password authentication
    sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
    grep -q 'PasswordAuthentication yes' /etc/ssh/sshd_config || echo 'PasswordAuthentication yes' >> /etc/ssh/sshd_config
    systemctl reload ssh 2>/dev/null || systemctl reload sshd 2>/dev/null

    echo -e "\n  ${GREEN}User created successfully!${NC}"
    echo -e "  ${WHITE}╔══════════════════════════════════════════╗${NC}"
    echo -e "  ${WHITE}║         SSH ACCOUNT DETAILS              ║${NC}"
    echo -e "  ${WHITE}╠══════════════════════════════════════════╣${NC}"
    echo -e "  ${WHITE}║${NC}  Host     : ${CYAN}$IP${NC}"
    echo -e "  ${WHITE}║${NC}  SSH Port : ${CYAN}22, 109, 143${NC}"
    echo -e "  ${WHITE}║${NC}  SSL/TLS  : ${CYAN}442${NC} (SNI: $IP)"
    echo -e "  ${WHITE}║${NC}  WS Port  : ${CYAN}88${NC}"
    echo -e "  ${WHITE}║${NC}  User     : ${CYAN}$USERNAME${NC}"
    echo -e "  ${WHITE}║${NC}  Pass     : ${CYAN}$PASSWD${NC}"
    echo -e "  ${WHITE}║${NC}  Expires  : ${CYAN}$EXPIRY${NC}"
    echo -e "  ${WHITE}║${NC}  MaxLogin : ${CYAN}$MAXLOGINS${NC}"
    echo -e "  ${WHITE}╚══════════════════════════════════════════╝${NC}"
    press_any; ssh_user_menu
}

del_ssh_user() {
    show_banner
    echo -e "${WHITE}${BOLD}  DELETE SSH USER${NC}\n"
    list_users_short
    echo -ne "  Username to delete: "; read -r USERNAME
    if id "$USERNAME" &>/dev/null; then
        userdel -r "$USERNAME" 2>/dev/null
        msg_ok "User $USERNAME deleted!"
    else
        msg_err "User not found!"
    fi
    press_any; ssh_user_menu
}

extend_user() {
    show_banner
    echo -e "${WHITE}${BOLD}  EXTEND USER EXPIRY${NC}\n"
    list_users_short
    echo -ne "  Username: "; read -r USERNAME
    echo -ne "  Add Days: "; read -r DAYS
    if id "$USERNAME" &>/dev/null; then
        CURRENT=$(chage -l "$USERNAME" | grep "Account expires" | cut -d: -f2 | xargs)
        if [[ "$CURRENT" == "never" ]]; then
            NEW=$(date -d "+${DAYS} days" +%Y-%m-%d)
        else
            NEW=$(date -d "$CURRENT +${DAYS} days" +%Y-%m-%d)
        fi
        chage -E "$NEW" "$USERNAME"
        msg_ok "User $USERNAME extended to $NEW"
    else
        msg_err "User not found!"
    fi
    press_any; ssh_user_menu
}

lock_unlock_user() {
    show_banner
    echo -e "${WHITE}${BOLD}  LOCK / UNLOCK USER${NC}\n"
    echo -ne "  Username: "; read -r USERNAME
    echo -ne "  (1) Lock  (2) Unlock: "; read -r CHOICE
    if [[ "$CHOICE" == "1" ]]; then
        passwd -l "$USERNAME" && msg_ok "User $USERNAME locked!"
    else
        passwd -u "$USERNAME" && msg_ok "User $USERNAME unlocked!"
    fi
    press_any; ssh_user_menu
}

change_user_pass() {
    show_banner
    echo -ne "  Username: "; read -r USERNAME
    echo -ne "  New Password: "; read -rs PASSWD; echo
    echo "$USERNAME:$PASSWD" | chpasswd && msg_ok "Password changed!" || msg_err "Failed!"
    press_any; ssh_user_menu
}

list_users() {
    show_banner
    echo -e "${WHITE}${BOLD}  ALL SSH USERS${NC}\n"
    printf "  %-20s %-15s %-10s\n" "USERNAME" "EXPIRY" "STATUS"
    echo -e "  ${DIM}──────────────────────────────────────────────${NC}"
    while IFS=: read -r user _ uid _ _ _ shell; do
        [[ $uid -lt 1000 ]] && continue
        [[ "$shell" == "/bin/false" || "$shell" == "/usr/sbin/nologin" ]] || continue
        EXPIRY=$(chage -l "$user" 2>/dev/null | grep "Account expires" | cut -d: -f2 | xargs)
        STATUS=$(passwd -S "$user" 2>/dev/null | awk '{print $2}')
        printf "  %-20s %-15s %-10s\n" "$user" "$EXPIRY" "$STATUS"
    done < /etc/passwd
    press_any; ssh_user_menu
}

list_users_short() {
    echo -e "  ${DIM}Current Users:${NC}"
    awk -F: '$3>=1000 && ($7=="/bin/false" || $7=="/usr/sbin/nologin") {print "   - "$1}' /etc/passwd
    echo
}

check_online_users() {
    show_banner
    echo -e "${WHITE}${BOLD}  ONLINE SSH USERS${NC}\n"
    who
    echo -e "\n  ${WHITE}Active SSH Sessions:${NC}"
    ss -tnp | grep ':22' | grep ESTABLISHED
    press_any; ssh_user_menu
}

set_max_logins() {
    show_banner
    echo -ne "  Username: "; read -r USERNAME
    echo -ne "  Max simultaneous logins: "; read -r MAX
    LIMIT_FILE="/etc/security/limits.conf"
    sed -i "/^$USERNAME.*maxlogins/d" "$LIMIT_FILE"
    echo "$USERNAME hard maxlogins $MAX" >> "$LIMIT_FILE"
    msg_ok "Max logins for $USERNAME set to $MAX"
    press_any; ssh_user_menu
}

trial_account() {
    show_banner
    echo -e "${WHITE}${BOLD}  TRIAL ACCOUNT CREATOR${NC}\n"
    USERNAME="trial$(date +%s | tail -c 4)"
    PASSWD=$(tr -dc 'A-Za-z0-9' </dev/urandom | head -c 8)
    EXPIRY=$(date -d "+1 day" +%Y-%m-%d)
    useradd -M -s /bin/false -e "$EXPIRY" "$USERNAME"
    echo "$USERNAME:$PASSWD" | chpasswd
    msg_ok "Trial account created!"
    echo -e "\n  ${WHITE}Trial Account:${NC}"
    echo -e "  User   : $USERNAME"
    echo -e "  Pass   : $PASSWD"
    echo -e "  Expiry : $EXPIRY (1 day)"
    press_any; ssh_user_menu
}

user_bandwidth() {
    show_banner
    echo -e "${WHITE}${BOLD}  USER BANDWIDTH MONITOR${NC}\n"
    if command -v vnstat &>/dev/null; then
        vnstat -d 1
    else
        msg_info "vnstat not installed. Install with: apt install vnstat"
    fi
    press_any; ssh_user_menu
}

# ============================================================
# 2. OPENVPN MANAGEMENT
# ============================================================
openvpn_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  OPENVPN MANAGEMENT${NC}"
    echo -e "  ${CYAN}[1]${NC}  Install OpenVPN"
    echo -e "  ${CYAN}[2]${NC}  Add VPN Client"
    echo -e "  ${CYAN}[3]${NC}  Remove VPN Client"
    echo -e "  ${CYAN}[4]${NC}  List VPN Clients"
    echo -e "  ${CYAN}[5]${NC}  Start/Stop/Restart OpenVPN"
    echo -e "  ${CYAN}[6]${NC}  VPN Status"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) install_openvpn ;;
        2) add_vpn_client ;;
        3) remove_vpn_client ;;
        4) list_vpn_clients ;;
        5) manage_openvpn_service ;;
        6) vpn_status ;;
        0) main_menu ;;
        *) openvpn_menu ;;
    esac
}

install_openvpn() {
    show_banner
    msg_info "Installing OpenVPN..."
    apt-get update -qq && apt-get install -y openvpn easy-rsa
    msg_ok "OpenVPN installed!"
    press_any; openvpn_menu
}

add_vpn_client() {
    show_banner
    echo -ne "  Client Name: "; read -r CLIENT
    if [[ -d /etc/openvpn/easy-rsa ]]; then
        cd /etc/openvpn/easy-rsa || exit
        ./easyrsa gen-req "$CLIENT" nopass
        ./easyrsa sign-req client "$CLIENT"
        msg_ok "VPN client $CLIENT created!"
    else
        msg_err "Easy-RSA not found. Install OpenVPN first."
    fi
    press_any; openvpn_menu
}

remove_vpn_client() {
    show_banner
    echo -ne "  Client Name to remove: "; read -r CLIENT
    if [[ -d /etc/openvpn/easy-rsa ]]; then
        cd /etc/openvpn/easy-rsa || exit
        ./easyrsa revoke "$CLIENT"
        ./easyrsa gen-crl
        msg_ok "Client $CLIENT revoked!"
    else
        msg_err "Easy-RSA not found."
    fi
    press_any; openvpn_menu
}

list_vpn_clients() {
    show_banner
    echo -e "${WHITE}${BOLD}  VPN CLIENTS${NC}\n"
    if [[ -f /etc/openvpn/easy-rsa/pki/index.txt ]]; then
        grep "^V" /etc/openvpn/easy-rsa/pki/index.txt | awk -F'/' '{print $NF}' | sed 's/CN=//'
    else
        msg_warn "No clients found or OpenVPN not configured."
    fi
    press_any; openvpn_menu
}

manage_openvpn_service() {
    show_banner
    echo -e "  ${CYAN}[1]${NC} Start  ${CYAN}[2]${NC} Stop  ${CYAN}[3]${NC} Restart"
    echo -ne "  Select: "; read -r OPT
    case $OPT in
        1) systemctl start openvpn@server && msg_ok "Started!" ;;
        2) systemctl stop openvpn@server && msg_ok "Stopped!" ;;
        3) systemctl restart openvpn@server && msg_ok "Restarted!" ;;
    esac
    press_any; openvpn_menu
}

vpn_status() {
    show_banner
    systemctl status openvpn@server --no-pager
    press_any; openvpn_menu
}

# ============================================================
# 3. XRAY / V2RAY / TROJAN
# ============================================================
xray_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  XRAY / V2RAY / TROJAN PANEL${NC}"
    echo -e "  ${DIM}Ports: 443(VLESS/WS) | 80(VMess/WS) | 8444(Trojan) | 8118(HTTP Proxy)${NC}"
    echo
    echo -e "  ${CYAN}[1]${NC}  🚀 Auto Install Everything (Xray + Nginx + Firewall)"
    echo -e "  ${CYAN}[2]${NC}  Add VLESS User (port 443 / WebSocket)"
    echo -e "  ${CYAN}[3]${NC}  Add VMess User (port 80 / WebSocket)"
    echo -e "  ${CYAN}[4]${NC}  Add Trojan User (port 8444)"
    echo -e "  ${CYAN}[5]${NC}  Add HTTP Proxy User (port 8118)"
    echo -e "  ${CYAN}[6]${NC}  List All Users"
    echo -e "  ${CYAN}[7]${NC}  Remove User"
    echo -e "  ${CYAN}[8]${NC}  Xray Status & Ports"
    echo -e "  ${CYAN}[9]${NC}  Restart Xray + Nginx"
    echo -e "  ${CYAN}[10]${NC} Show Nginx Config"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1)  install_xray ;;
        2)  add_vless_user ;;
        3)  add_vmess_user ;;
        4)  add_trojan_user ;;
        5)  add_http_proxy_user ;;
        6)  list_xray_users ;;
        7)  remove_xray_user ;;
        8)  xray_status ;;
        9)  systemctl restart xray nginx 2>/dev/null && msg_ok "Xray + Nginx restarted!"; press_any; xray_menu ;;
        10) cat /etc/nginx/sites-enabled/xray 2>/dev/null || msg_warn "Nginx xray config not found"; press_any; xray_menu ;;
        0)  main_menu ;;
        *)  xray_menu ;;
    esac
}

# ─────────────────────────────────────────────────────
# XRAY GLOBALS
# ─────────────────────────────────────────────────────
XRAY_CFG="/usr/local/etc/xray/config.json"
XRAY_DB="/etc/zeqtora/xray_users.db"
# Backend ports (Nginx proxies public ports to these)
XRAY_VLESS_BE=10443   # backend VLESS ws -> Nginx port 443 -> here
XRAY_VMESS_BE=10080   # backend VMess ws -> Nginx port 80  -> here
XRAY_TROJAN_PORT=8444 # direct Trojan port (public)
XRAY_HTTP_PORT=8118   # HTTP proxy (public)

_xray_init_config() {
    mkdir -p /usr/local/etc/xray /etc/zeqtora /var/log/xray
    # Ensure nobody user can access logs and config
    chown -R nobody:nogroup /var/log/xray /usr/local/etc/xray
    chmod -R 755 /var/log/xray
    if [[ ! -f "$XRAY_CFG" ]]; then
        msg_info "Creating Xray config (ports 80/443/8444/8118)..."
        cat > "$XRAY_CFG" <<EOF
{
  "log": {
    "loglevel": "warning",
    "access": "/var/log/xray/access.log",
    "error": "/var/log/xray/error.log"
  },
  "inbounds": [
    {
      "tag": "vless-ws",
      "listen": "127.0.0.1",
      "port": $XRAY_VLESS_BE,
      "protocol": "vless",
      "settings": { "clients": [], "decryption": "none" },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "/vless" }
      }
    },
    {
      "tag": "vmess-ws",
      "listen": "127.0.0.1",
      "port": $XRAY_VMESS_BE,
      "protocol": "vmess",
      "settings": { "clients": [] },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "/vmess" }
      }
    },
    {
      "tag": "trojan",
      "listen": "0.0.0.0",
      "port": $XRAY_TROJAN_PORT,
      "protocol": "trojan",
      "settings": { "clients": [] },
      "streamSettings": { "network": "tcp" }
    },
    {
      "tag": "http-proxy",
      "listen": "0.0.0.0",
      "port": $XRAY_HTTP_PORT,
      "protocol": "http",
      "settings": {
        "accounts": [],
        "allowTransparent": false
      }
    }
  ],
  "outbounds": [
    { "protocol": "freedom", "tag": "direct" },
    { "protocol": "blackhole", "tag": "blocked" }
  ]
}
EOF
        chown nobody:nogroup "$XRAY_CFG"
        msg_ok "Xray config created"
    fi
    [[ ! -f "$XRAY_DB" ]] && touch "$XRAY_DB"
}

_xray_nginx_config() {
    local IP; IP=$(get_ip)
    msg_info "Configuring Nginx reverse proxy for Xray..."
    mkdir -p /etc/nginx/sites-available /etc/nginx/sites-enabled
    cat > /etc/nginx/sites-available/xray <<EOF
# ── HTTP (port 80) ─> VMess WebSocket backend
server {
    listen 80;
    server_name $IP _;

    # VMess WebSocket
    location /vmess {
        proxy_pass http://127.0.0.1:$XRAY_VMESS_BE;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_read_timeout 86400;
    }

    # Health check page
    location / {
        return 200 'OK';
        add_header Content-Type text/plain;
    }
}

# ── HTTPS (port 443) ─> VLESS WebSocket backend
server {
    listen 443 ssl http2;
    server_name $IP _;

    ssl_certificate     /etc/zeqtora/ssl/cert.pem;
    ssl_certificate_key /etc/zeqtora/ssl/key.pem;
    ssl_protocols       TLSv1.2 TLSv1.3;
    ssl_ciphers         HIGH:!aNULL:!MD5;

    # VLESS WebSocket
    location /vless {
        proxy_pass http://127.0.0.1:$XRAY_VLESS_BE;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_read_timeout 86400;
    }

    # VMess over TLS too
    location /vmess {
        proxy_pass http://127.0.0.1:$XRAY_VMESS_BE;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host \$host;
        proxy_read_timeout 86400;
    }

    location / {
        return 200 'Secure OK';
        add_header Content-Type text/plain;
    }
}
EOF
    ln -sf /etc/nginx/sites-available/xray /etc/nginx/sites-enabled/xray
    # Remove default site if it conflicts
    rm -f /etc/nginx/sites-enabled/default
    # Generate self-signed cert
    mkdir -p /etc/zeqtora/ssl
    if [[ ! -f /etc/zeqtora/ssl/cert.pem ]]; then
        openssl req -x509 -nodes -days 3650 -newkey rsa:2048 \
            -keyout /etc/zeqtora/ssl/key.pem \
            -out /etc/zeqtora/ssl/cert.pem \
            -subj "/C=US/ST=State/L=City/O=Zeqtora/CN=$IP" 2>/dev/null
        msg_ok "Self-signed SSL certificate generated"
    fi
    nginx -t 2>/dev/null && systemctl reload nginx && msg_ok "Nginx configured and reloaded"
}

install_xray() {
    show_banner
    echo -e "${MAGENTA}${BOLD}  🚀 AUTO INSTALL: XRAY + NGINX + FIREWALL${NC}"
    echo -e "  ${YELLOW}This will automatically install and configure:${NC}"
    echo -e "  • Xray-core (VLESS/VMess/Trojan/HTTP Proxy)"
    echo -e "  • Nginx reverse proxy"
    echo -e "  • Self-signed SSL certificate"
    echo -e "  • UFW firewall rules"
    echo -e "  • Auto-start on boot"
    echo
    echo -e "  ${WHITE}Port Map:${NC}"
    echo -e "  PUBLIC 443  → VLESS WebSocket (TLS)"
    echo -e "  PUBLIC 80   → VMess WebSocket (plain)"
    echo -e "  PUBLIC 8444 → Trojan (direct)"
    echo -e "  PUBLIC 8118 → HTTP Proxy"
    echo
    echo -ne "  ${WHITE}Proceed? (y/n): ${NC}"; read -r CONFIRM
    [[ "$CONFIRM" != "y" ]] && xray_menu && return

    echo -e "\n${CYAN}[1/6] Installing dependencies...${NC}"
    apt-get update -qq
    apt-get install -y -qq curl wget unzip nginx openssl python3 ufw
    msg_ok "Dependencies installed"

    echo -e "\n${CYAN}[2/6] Installing Xray-core...${NC}"
    # Use a more robust installation method
    bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install
    
    # Check if download was successful
    if [[ ! -f /usr/local/bin/xray ]]; then
        msg_warn "Standard install failed, trying fallback..."
        # Fallback: Manual binary download
        LATEST_VER=$(curl -s https://api.github.com/repos/XTLS/Xray-core/releases/latest | grep tag_name | cut -d '"' -f 4)
        wget -q "https://github.com/XTLS/Xray-core/releases/download/$LATEST_VER/Xray-linux-64.zip" -O /tmp/xray.zip
        unzip -q /tmp/xray.zip -d /tmp/xray_temp
        mv /tmp/xray_temp/xray /usr/local/bin/xray
        chmod +x /usr/local/bin/xray
        rm -rf /tmp/xray.zip /tmp/xray_temp
        
        # Create service file if missing
        if [[ ! -f /etc/systemd/system/xray.service ]]; then
            cat > /etc/systemd/system/xray.service <<EOF
[Unit]
Description=Xray Service
After=network.target

[Service]
ExecStart=/usr/local/bin/xray run -config /usr/local/etc/xray/config.json
Restart=on-failure
User=root

[Install]
WantedBy=multi-user.target
EOF
            systemctl daemon-reload
        fi
    fi
    msg_ok "Xray-core installed"

    echo -e "\n${CYAN}[3/6] Writing Xray config...${NC}"
    rm -f "$XRAY_CFG"
    _xray_init_config

    echo -e "\n${CYAN}[4/6] Configuring Nginx reverse proxy...${NC}"
    systemctl enable nginx --now
    _xray_nginx_config

    echo -e "\n${CYAN}[5/6] Opening firewall ports...${NC}"
    ufw allow 22/tcp   > /dev/null 2>&1
    ufw allow 80/tcp   > /dev/null 2>&1
    ufw allow 443/tcp  > /dev/null 2>&1
    ufw allow 8444/tcp > /dev/null 2>&1
    ufw allow 8118/tcp > /dev/null 2>&1
    ufw --force enable > /dev/null 2>&1
    msg_ok "Firewall: ports 22, 80, 443, 8444, 8118 opened"

    echo -e "\n${CYAN}[6/6] Starting services...${NC}"
    systemctl enable xray --now
    systemctl restart xray nginx
    msg_ok "Xray and Nginx started and enabled on boot"

    IP=$(get_ip)
    echo
    echo -e "${GREEN}${BOLD}  ✅ INSTALLATION COMPLETE!${NC}"
    echo -e "  ${WHITE}╔═══════════════════════════════════════════╗${NC}"
    echo -e "  ${WHITE}║${NC}  Server IP  : ${CYAN}$IP${NC}"
    echo -e "  ${WHITE}║${NC}  VLESS      : ${CYAN}$IP:443/vless${NC}  (WebSocket TLS)"
    echo -e "  ${WHITE}║${NC}  VMess      : ${CYAN}$IP:80/vmess${NC}   (WebSocket)"
    echo -e "  ${WHITE}║${NC}  VMess+TLS  : ${CYAN}$IP:443/vmess${NC}  (WebSocket TLS)"
    echo -e "  ${WHITE}║${NC}  Trojan     : ${CYAN}$IP:8444${NC}       (direct TCP)"
    echo -e "  ${WHITE}║${NC}  HTTP Proxy : ${CYAN}$IP:8118${NC}       (with auth)"
    echo -e "  ${WHITE}╚═══════════════════════════════════════════╝${NC}"
    echo -e "  ${YELLOW}Now use [2][3][4][5] to add users and get connection links!${NC}"
    press_any; xray_menu
}

add_vless_user() {
    show_banner
    _xray_init_config
    echo -e "${WHITE}${BOLD}  ADD VLESS USER${NC}"
    echo -e "  ${DIM}Connects via: port 443 (TLS) or 80 (plain) over WebSocket${NC}\n"
    echo -ne "  User Email/Remark : "; read -r EMAIL
    echo -ne "  Expiry Days (0=never) : "; read -r DAYS
    UUID=$(cat /proc/sys/kernel/random/uuid)
    IP=$(get_ip)

    python3 - <<PYEOF
import json
cfg = json.load(open('$XRAY_CFG'))
new_client = {"id": "$UUID", "email": "$EMAIL", "level": 0}
for inb in cfg.get('inbounds', []):
    if inb.get('tag') == 'vless-ws':
        inb['settings']['clients'].append(new_client)
with open('$XRAY_CFG', 'w') as f:
    json.dump(cfg, f, indent=2)
PYEOF

    if [[ $? -eq 0 ]]; then
        echo "VLESS|$EMAIL|$UUID|$DAYS|$(date +%Y-%m-%d)" >> "$XRAY_DB"
        systemctl restart xray 2>/dev/null
        # Links for port 443 (TLS) and port 80 (plain)
        VLESS_TLS="vless://${UUID}@${IP}:443?encryption=none&security=tls&allowInsecure=1&type=ws&path=%2Fvless#${EMAIL}-TLS"
        VLESS_HTTP="vless://${UUID}@${IP}:80?encryption=none&security=none&type=ws&path=%2Fvless#${EMAIL}-HTTP"
        echo -e "\n  ${GREEN}✅ User added! Xray restarted.${NC}"
        echo -e "  ${WHITE}╔════════ VLESS ACCOUNT ════════╗${NC}"
        echo -e "  ${WHITE}║${NC}  Host     : ${CYAN}$IP${NC}"
        echo -e "  ${WHITE}║${NC}  UUID     : ${CYAN}$UUID${NC}"
        echo -e "  ${WHITE}║${NC}  Email    : ${CYAN}$EMAIL${NC}"
        echo -e "  ${WHITE}║${NC}  Network  : ${CYAN}WebSocket${NC}"
        echo -e "  ${WHITE}║${NC}  Path     : ${CYAN}/vless${NC}"
        echo -e "  ${WHITE}║${NC}  Port 443 : ${CYAN}TLS (HTTPS)${NC}"
        echo -e "  ${WHITE}║${NC}  Port 80  : ${CYAN}Plain HTTP${NC}"
        echo -e "  ${WHITE}╚═══════════════════════╕${NC}"
        echo -e "  ${YELLOW}--- Port 443 (TLS) Import Link ---${NC}"
        echo -e "  ${CYAN}$VLESS_TLS${NC}"
        echo -e "  ${YELLOW}--- Port 80 (HTTP) Import Link ---${NC}"
        echo -e "  ${CYAN}$VLESS_HTTP${NC}"
    else
        msg_err "Failed! Is python3 installed? (apt install python3)"
    fi
    press_any; xray_menu
}

add_vmess_user() {
    show_banner
    _xray_init_config
    echo -e "${WHITE}${BOLD}  ADD VMESS USER${NC}"
    echo -e "  ${DIM}Connects via: port 80 (plain) or port 443 (TLS) over WebSocket${NC}\n"
    echo -ne "  User Email/Remark : "; read -r EMAIL
    echo -ne "  Expiry Days (0=never) : "; read -r DAYS
    UUID=$(cat /proc/sys/kernel/random/uuid)
    IP=$(get_ip)

    python3 - <<PYEOF
import json
cfg = json.load(open('$XRAY_CFG'))
new_client = {"id": "$UUID", "email": "$EMAIL", "alterId": 0, "level": 0}
for inb in cfg.get('inbounds', []):
    if inb.get('tag') == 'vmess-ws':
        inb['settings']['clients'].append(new_client)
with open('$XRAY_CFG', 'w') as f:
    json.dump(cfg, f, indent=2)
PYEOF

    if [[ $? -eq 0 ]]; then
        echo "VMESS|$EMAIL|$UUID|$DAYS|$(date +%Y-%m-%d)" >> "$XRAY_DB"
        systemctl restart xray 2>/dev/null
        VMESS_HTTP="{\"v\":\"2\",\"ps\":\"${EMAIL}-HTTP\",\"add\":\"$IP\",\"port\":\"80\",\"id\":\"$UUID\",\"aid\":\"0\",\"net\":\"ws\",\"path\":\"/vmess\",\"tls\":\"none\"}"
        VMESS_TLS="{\"v\":\"2\",\"ps\":\"${EMAIL}-TLS\",\"add\":\"$IP\",\"port\":\"443\",\"id\":\"$UUID\",\"aid\":\"0\",\"net\":\"ws\",\"path\":\"/vmess\",\"tls\":\"tls\"}"
        LINK_HTTP="vmess://$(echo -n "$VMESS_HTTP" | base64 -w0)"
        LINK_TLS="vmess://$(echo -n "$VMESS_TLS" | base64 -w0)"
        echo -e "\n  ${GREEN}✅ User added! Xray restarted.${NC}"
        echo -e "  ${WHITE}╔════════ VMESS ACCOUNT ════════╗${NC}"
        echo -e "  ${WHITE}║${NC}  Host     : ${CYAN}$IP${NC}"
        echo -e "  ${WHITE}║${NC}  UUID     : ${CYAN}$UUID${NC}"
        echo -e "  ${WHITE}║${NC}  Email    : ${CYAN}$EMAIL${NC}"
        echo -e "  ${WHITE}║${NC}  AlterID  : ${CYAN}0${NC}"
        echo -e "  ${WHITE}║${NC}  Network  : ${CYAN}WebSocket${NC}"
        echo -e "  ${WHITE}║${NC}  Path     : ${CYAN}/vmess${NC}"
        echo -e "  ${WHITE}║${NC}  Port 80  : ${CYAN}Plain HTTP${NC}"
        echo -e "  ${WHITE}║${NC}  Port 443 : ${CYAN}TLS (HTTPS)${NC}"
        echo -e "  ${WHITE}╚═══════════════════════╕${NC}"
        echo -e "  ${YELLOW}--- Port 80 (HTTP) Import Link ---${NC}"
        echo -e "  ${CYAN}$LINK_HTTP${NC}"
        echo -e "  ${YELLOW}--- Port 443 (TLS) Import Link ---${NC}"
        echo -e "  ${CYAN}$LINK_TLS${NC}"
    else
        msg_err "Failed! Is python3 installed?"
    fi
    press_any; xray_menu
}

add_trojan_user() {
    show_banner
    _xray_init_config
    echo -e "${WHITE}${BOLD}  ADD TROJAN USER${NC}"
    echo -e "  ${DIM}Connects via: port 8444 (direct TCP)${NC}\n"
    echo -ne "  User Email/Remark : "; read -r EMAIL
    echo -ne "  Expiry Days (0=never) : "; read -r DAYS
    PASS=$(tr -dc 'A-Za-z0-9' </dev/urandom | head -c 16)
    IP=$(get_ip)

    python3 - <<PYEOF
import json
cfg = json.load(open('$XRAY_CFG'))
new_client = {"password": "$PASS", "email": "$EMAIL", "level": 0}
for inb in cfg.get('inbounds', []):
    if inb.get('tag') == 'trojan':
        inb['settings']['clients'].append(new_client)
with open('$XRAY_CFG', 'w') as f:
    json.dump(cfg, f, indent=2)
PYEOF

    if [[ $? -eq 0 ]]; then
        echo "TROJAN|$EMAIL|$PASS|$DAYS|$(date +%Y-%m-%d)" >> "$XRAY_DB"
        systemctl restart xray 2>/dev/null
        TROJAN_LINK="trojan://${PASS}@${IP}:8444?security=none&type=tcp#${EMAIL}"
        echo -e "\n  ${GREEN}✅ User added! Xray restarted.${NC}"
        echo -e "  ${WHITE}╔════════ TROJAN ACCOUNT ════════╗${NC}"
        echo -e "  ${WHITE}║${NC}  Host     : ${CYAN}$IP${NC}"
        echo -e "  ${WHITE}║${NC}  Port     : ${CYAN}8444${NC}"
        echo -e "  ${WHITE}║${NC}  Password : ${CYAN}$PASS${NC}"
        echo -e "  ${WHITE}║${NC}  Email    : ${CYAN}$EMAIL${NC}"
        echo -e "  ${WHITE}║${NC}  Network  : ${CYAN}TCP${NC}"
        echo -e "  ${WHITE}╚═══════════════════════╕${NC}"
        echo -e "  ${YELLOW}Import Link:${NC}"
        echo -e "  ${CYAN}$TROJAN_LINK${NC}"
    else
        msg_err "Failed to update config."
    fi
    press_any; xray_menu
}

add_http_proxy_user() {
    show_banner
    _xray_init_config
    echo -e "${WHITE}${BOLD}  ADD HTTP/HTTPS PROXY USER${NC}"
    echo -e "  ${DIM}Connects via: port 8118 (HTTP Proxy with auth)${NC}\n"
    echo -ne "  Username : "; read -r HUSER
    echo -ne "  Password : "; read -rs HPASS; echo
    echo -ne "  Expiry Days (0=never) : "; read -r DAYS
    IP=$(get_ip)

    python3 - <<PYEOF
import json
cfg = json.load(open('$XRAY_CFG'))
new_account = {"user": "$HUSER", "pass": "$HPASS"}
for inb in cfg.get('inbounds', []):
    if inb.get('tag') == 'http-proxy':
        accounts = inb.get('settings', {}).get('accounts', [])
        accounts.append(new_account)
        inb['settings']['accounts'] = accounts
with open('$XRAY_CFG', 'w') as f:
    json.dump(cfg, f, indent=2)
PYEOF

    if [[ $? -eq 0 ]]; then
        echo "HTTP|$HUSER|$HPASS|$DAYS|$(date +%Y-%m-%d)" >> "$XRAY_DB"
        systemctl restart xray 2>/dev/null
        echo -e "\n  ${GREEN}✅ HTTP Proxy user added!${NC}"
        echo -e "  ${WHITE}╔══════ HTTP PROXY ACCOUNT ═══════╗${NC}"
        echo -e "  ${WHITE}║${NC}  Proxy    : ${CYAN}$IP:8118${NC}"
        echo -e "  ${WHITE}║${NC}  Username : ${CYAN}$HUSER${NC}"
        echo -e "  ${WHITE}║${NC}  Password : ${CYAN}$HPASS${NC}"
        echo -e "  ${WHITE}║${NC}  Type     : ${CYAN}HTTP Proxy${NC}"
        echo -e "  ${WHITE}╚═══════════════════════╕${NC}"
        echo -e "  ${DIM}Set this proxy in browser/system settings or VPN client${NC}"
    else
        msg_err "Failed to update config."
    fi
    press_any; xray_menu
}

list_xray_users() {
    show_banner
    echo -e "${WHITE}${BOLD}  XRAY USERS${NC}\n"
    _xray_init_config
    if [[ ! -s "$XRAY_DB" ]]; then
        msg_warn "No users found in database."
        press_any; xray_menu; return
    fi
    printf "  %-8s %-22s %-38s %-12s %s\n" "TYPE" "EMAIL" "UUID/PASS" "DAYS" "CREATED"
    echo -e "  ${DIM}$(printf '─%.0s' {1..85})${NC}"
    while IFS='|' read -r TYPE EMAIL CRED DAYS CREATED; do
        printf "  ${CYAN}%-8s${NC} %-22s %-38s %-12s %s\n" "$TYPE" "$EMAIL" "$CRED" "$DAYS" "$CREATED"
    done < "$XRAY_DB"
    press_any; xray_menu
}

remove_xray_user() {
    show_banner
    echo -e "${WHITE}${BOLD}  REMOVE XRAY USER${NC}\n"
    _xray_init_config
    list_xray_users_short
    echo -ne "  Email to remove: "; read -r EMAIL
    if ! grep -q "|$EMAIL|" "$XRAY_DB" 2>/dev/null; then
        msg_err "User $EMAIL not found!"; press_any; xray_menu; return
    fi
    python3 - <<PYEOF
import json
cfg = json.load(open('$XRAY_CFG'))
for inb in cfg.get('inbounds', []):
    clients = inb.get('settings', {}).get('clients', [])
    inb['settings']['clients'] = [c for c in clients if c.get('email') != '$EMAIL' and c.get('password') != '$EMAIL']
with open('$XRAY_CFG', 'w') as f:
    json.dump(cfg, f, indent=2)
PYEOF
    sed -i "/|$EMAIL|/d" "$XRAY_DB"
    systemctl restart xray 2>/dev/null
    msg_ok "User $EMAIL removed and Xray restarted!"
    press_any; xray_menu
}

list_xray_users_short() {
    echo -e "  ${DIM}Current users:${NC}"
    [[ -f "$XRAY_DB" ]] && awk -F'|' '{print "   ["$1"] "$2}' "$XRAY_DB" || echo "   None"
    echo
}

xray_status() {
    show_banner
    echo -e "${WHITE}${BOLD}  XRAY STATUS${NC}\n"
    systemctl status xray --no-pager 2>/dev/null || msg_warn "Xray not installed or not running."
    echo -e "\n  ${WHITE}Xray Ports Listening:${NC}"
    ss -tnlp | grep -E '8080|8443|8444' || echo "  None"
    press_any; xray_menu
}

# ============================================================
# 4. NGINX & SNI MANAGEMENT
# ============================================================
nginx_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  NGINX & SNI MANAGEMENT${NC}"
    echo -e "  ${CYAN}[1]${NC}  Install Nginx"
    echo -e "  ${CYAN}[2]${NC}  Add Virtual Host / Domain"
    echo -e "  ${CYAN}[3]${NC}  Enable/Disable Site"
    echo -e "  ${CYAN}[4]${NC}  Configure SNI Routing"
    echo -e "  ${CYAN}[5]${NC}  Test Nginx Config"
    echo -e "  ${CYAN}[6]${NC}  Restart / Reload Nginx"
    echo -e "  ${CYAN}[7]${NC}  Nginx Status"
    echo -e "  ${CYAN}[8]${NC}  View Nginx Logs"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) apt install -y nginx && msg_ok "Nginx installed!"; press_any; nginx_menu ;;
        2) add_vhost ;;
        3) enable_disable_site ;;
        4) configure_sni ;;
        5) nginx -t && msg_ok "Nginx config OK!"; press_any; nginx_menu ;;
        6) systemctl restart nginx && msg_ok "Nginx restarted!"; press_any; nginx_menu ;;
        7) systemctl status nginx --no-pager; press_any; nginx_menu ;;
        8) tail -50 /var/log/nginx/error.log; press_any; nginx_menu ;;
        0) main_menu ;;
        *) nginx_menu ;;
    esac
}

add_vhost() {
    show_banner
    echo -ne "  Domain: "; read -r DOMAIN
    echo -ne "  Port (backend): "; read -r PORT
    cat > /etc/nginx/sites-available/"$DOMAIN" <<EOF
server {
    listen 80;
    server_name $DOMAIN;
    location / {
        proxy_pass http://127.0.0.1:$PORT;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host \$host;
    }
}
EOF
    ln -sf /etc/nginx/sites-available/"$DOMAIN" /etc/nginx/sites-enabled/
    nginx -t && systemctl reload nginx
    msg_ok "Virtual host $DOMAIN created!"
    press_any; nginx_menu
}

enable_disable_site() {
    show_banner
    echo -ne "  Site name: "; read -r SITE
    echo -ne "  (1) Enable  (2) Disable: "; read -r CHOICE
    if [[ "$CHOICE" == "1" ]]; then
        ln -sf /etc/nginx/sites-available/"$SITE" /etc/nginx/sites-enabled/ && msg_ok "Enabled!"
    else
        rm -f /etc/nginx/sites-enabled/"$SITE" && msg_ok "Disabled!"
    fi
    systemctl reload nginx
    press_any; nginx_menu
}

configure_sni() {
    show_banner
    msg_info "Configuring SNI routing in Nginx stream..."
    cat > /etc/nginx/snippets/sni.conf <<'EOF'
stream {
    map $ssl_preread_server_name $backend {
        default 127.0.0.1:10000;
    }
    server {
        listen 443;
        ssl_preread on;
        proxy_pass $backend;
    }
}
EOF
    msg_ok "SNI config written to /etc/nginx/snippets/sni.conf"
    msg_info "Include it in /etc/nginx/nginx.conf manually."
    press_any; nginx_menu
}

# ============================================================
# 5. SSL/TLS CERTIFICATE MANAGER
# ============================================================
ssl_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  SSL/TLS MANAGER${NC}"
    echo -e "  ${CYAN}[1]${NC}  Install Certbot (Let's Encrypt)"
    echo -e "  ${CYAN}[2]${NC}  Issue Certificate"
    echo -e "  ${CYAN}[3]${NC}  Renew All Certificates"
    echo -e "  ${CYAN}[4]${NC}  List Certificates"
    echo -e "  ${CYAN}[5]${NC}  Revoke Certificate"
    echo -e "  ${CYAN}[6]${NC}  Generate Self-Signed Cert"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) apt install -y certbot python3-certbot-nginx && msg_ok "Certbot installed!"; press_any; ssl_menu ;;
        2) issue_cert ;;
        3) certbot renew && msg_ok "Renewed!"; press_any; ssl_menu ;;
        4) certbot certificates; press_any; ssl_menu ;;
        5) revoke_cert ;;
        6) gen_self_signed ;;
        0) main_menu ;;
        *) ssl_menu ;;
    esac
}

issue_cert() {
    show_banner
    echo -ne "  Domain: "; read -r DOMAIN
    echo -ne "  Email: "; read -r EMAIL
    certbot --nginx -d "$DOMAIN" --email "$EMAIL" --agree-tos --no-eff-email
    msg_ok "Certificate issued for $DOMAIN!"
    press_any; ssl_menu
}

revoke_cert() {
    show_banner
    echo -ne "  Domain: "; read -r DOMAIN
    certbot revoke --cert-name "$DOMAIN"
    press_any; ssl_menu
}

gen_self_signed() {
    show_banner
    echo -ne "  Domain/CN: "; read -r DOMAIN
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
        -keyout "/etc/ssl/$DOMAIN.key" \
        -out "/etc/ssl/$DOMAIN.crt" \
        -subj "/C=US/ST=State/L=City/O=Org/CN=$DOMAIN"
    msg_ok "Self-signed cert: /etc/ssl/$DOMAIN.crt"
    press_any; ssl_menu
}

# ============================================================
# 6. FIREWALL & SECURITY
# ============================================================
firewall_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  FIREWALL & SECURITY${NC}"
    echo -e "  ${CYAN}[1]${NC}  UFW Status"
    echo -e "  ${CYAN}[2]${NC}  Enable UFW"
    echo -e "  ${CYAN}[3]${NC}  Open Port"
    echo -e "  ${CYAN}[4]${NC}  Close Port"
    echo -e "  ${CYAN}[5]${NC}  Block IP Address"
    echo -e "  ${CYAN}[6]${NC}  Unblock IP Address"
    echo -e "  ${CYAN}[7]${NC}  List Blocked IPs"
    echo -e "  ${CYAN}[8]${NC}  Install Fail2Ban"
    echo -e "  ${CYAN}[9]${NC}  Fail2Ban Status"
    echo -e "  ${CYAN}[10]${NC} Change SSH Port"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) ufw status verbose; press_any; firewall_menu ;;
        2) ufw --force enable && msg_ok "UFW enabled!"; press_any; firewall_menu ;;
        3) open_port ;;
        4) close_port ;;
        5) block_ip ;;
        6) unblock_ip ;;
        7) iptables -L INPUT -n | grep DROP; press_any; firewall_menu ;;
        8) apt install -y fail2ban && msg_ok "Fail2Ban installed!"; press_any; firewall_menu ;;
        9) fail2ban-client status; press_any; firewall_menu ;;
        10) change_ssh_port ;;
        0) main_menu ;;
        *) firewall_menu ;;
    esac
}

open_port() {
    show_banner
    echo -ne "  Port: "; read -r PORT
    echo -ne "  Protocol (tcp/udp): "; read -r PROTO
    ufw allow "$PORT/$PROTO" && msg_ok "Port $PORT/$PROTO opened!"
    press_any; firewall_menu
}

close_port() {
    show_banner
    echo -ne "  Port: "; read -r PORT
    echo -ne "  Protocol (tcp/udp): "; read -r PROTO
    ufw deny "$PORT/$PROTO" && msg_ok "Port $PORT/$PROTO closed!"
    press_any; firewall_menu
}

block_ip() {
    show_banner
    echo -ne "  IP to block: "; read -r IP
    iptables -A INPUT -s "$IP" -j DROP
    msg_ok "IP $IP blocked!"
    press_any; firewall_menu
}

unblock_ip() {
    show_banner
    echo -ne "  IP to unblock: "; read -r IP
    iptables -D INPUT -s "$IP" -j DROP
    msg_ok "IP $IP unblocked!"
    press_any; firewall_menu
}

change_ssh_port() {
    show_banner
    echo -ne "  New SSH Port: "; read -r PORT
    sed -i "s/^#Port 22/Port $PORT/" /etc/ssh/sshd_config
    sed -i "s/^Port [0-9]*/Port $PORT/" /etc/ssh/sshd_config
    ufw allow "$PORT/tcp"
    systemctl restart sshd
    msg_ok "SSH port changed to $PORT. Reconnect on new port!"
    press_any; firewall_menu
}

# ============================================================
# 7. SYSTEM MONITOR
# ============================================================
system_monitor() {
    show_banner
    echo -e "${WHITE}${BOLD}  SYSTEM MONITOR${NC}\n"
    echo -e "  ${CYAN}━━━━━━ CPU ━━━━━━${NC}"
    top -bn1 | grep "Cpu(s)"
    echo -e "\n  ${CYAN}━━━━━━ MEMORY ━━━━━━${NC}"
    free -h
    echo -e "\n  ${CYAN}━━━━━━ DISK ━━━━━━${NC}"
    df -h
    echo -e "\n  ${CYAN}━━━━━━ NETWORK ━━━━━━${NC}"
    ip -s link show | grep -E "^[0-9]|RX:|TX:" | head -20
    echo -e "\n  ${CYAN}━━━━━━ LOAD ━━━━━━${NC}"
    cat /proc/loadavg
    echo -e "\n  ${CYAN}━━━━━━ TOP PROCESSES ━━━━━━${NC}"
    ps aux --sort=-%cpu | head -8
    press_any; main_menu
}

# ============================================================
# 8. BACKUP & RESTORE
# ============================================================
backup_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  BACKUP & RESTORE${NC}"
    echo -e "  ${CYAN}[1]${NC}  Backup SSH Users"
    echo -e "  ${CYAN}[2]${NC}  Backup Nginx Config"
    echo -e "  ${CYAN}[3]${NC}  Backup Xray Config"
    echo -e "  ${CYAN}[4]${NC}  Full System Backup"
    echo -e "  ${CYAN}[5]${NC}  Restore Backup"
    echo -e "  ${CYAN}[6]${NC}  List Backups"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    BKDIR="/root/backups"; mkdir -p "$BKDIR"
    TS=$(date +%Y%m%d_%H%M%S)
    case $OPT in
        1) cp /etc/passwd "$BKDIR/passwd_$TS.bak"; cp /etc/shadow "$BKDIR/shadow_$TS.bak"; msg_ok "SSH users backed up!"; press_any; backup_menu ;;
        2) tar czf "$BKDIR/nginx_$TS.tar.gz" /etc/nginx/ 2>/dev/null; msg_ok "Nginx config backed up!"; press_any; backup_menu ;;
        3) tar czf "$BKDIR/xray_$TS.tar.gz" /usr/local/etc/xray/ 2>/dev/null; msg_ok "Xray config backed up!"; press_any; backup_menu ;;
        4) tar czf "$BKDIR/full_$TS.tar.gz" /etc /usr/local/etc 2>/dev/null; msg_ok "Full backup done! Saved to $BKDIR"; press_any; backup_menu ;;
        5) restore_backup ;;
        6) ls -lh "$BKDIR"; press_any; backup_menu ;;
        0) main_menu ;;
        *) backup_menu ;;
    esac
}

restore_backup() {
    show_banner
    ls /root/backups/ 2>/dev/null
    echo -ne "  Backup file name: "; read -r FILE
    tar xzf "/root/backups/$FILE" -C / 2>/dev/null && msg_ok "Restored!" || msg_err "Restore failed!"
    press_any; backup_menu
}

# ============================================================
# 9. NETWORK TOOLS
# ============================================================
network_tools_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  NETWORK TOOLS${NC}"
    echo -e "  ${CYAN}[1]${NC}  Ping Host"
    echo -e "  ${CYAN}[2]${NC}  Traceroute"
    echo -e "  ${CYAN}[3]${NC}  DNS Lookup"
    echo -e "  ${CYAN}[4]${NC}  Check Open Ports (nmap)"
    echo -e "  ${CYAN}[5]${NC}  My Public IP"
    echo -e "  ${CYAN}[6]${NC}  Active Connections"
    echo -e "  ${CYAN}[7]${NC}  Network Interfaces"
    echo -e "  ${CYAN}[8]${NC}  Whois Lookup"
    echo -e "  ${CYAN}[9]${NC}  Curl Test URL"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) echo -ne "  Host: "; read -r H; ping -c 4 "$H"; press_any; network_tools_menu ;;
        2) echo -ne "  Host: "; read -r H; traceroute "$H" 2>/dev/null || tracepath "$H"; press_any; network_tools_menu ;;
        3) echo -ne "  Domain: "; read -r H; nslookup "$H"; press_any; network_tools_menu ;;
        4) echo -ne "  Host: "; read -r H; nmap -sV "$H" 2>/dev/null || msg_warn "Install nmap: apt install nmap"; press_any; network_tools_menu ;;
        5) echo -e "  Public IP: $(get_ip)"; press_any; network_tools_menu ;;
        6) ss -tnp; press_any; network_tools_menu ;;
        7) ip addr show; press_any; network_tools_menu ;;
        8) echo -ne "  Domain/IP: "; read -r H; whois "$H" | head -30; press_any; network_tools_menu ;;
        9) echo -ne "  URL: "; read -r U; curl -sI "$U"; press_any; network_tools_menu ;;
        0) main_menu ;;
        *) network_tools_menu ;;
    esac
}

# ============================================================
# 10. SPEEDTEST & BENCHMARK
# ============================================================
speedtest_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  SPEEDTEST & BENCHMARK${NC}"
    echo -e "  ${CYAN}[1]${NC}  Speedtest CLI"
    echo -e "  ${CYAN}[2]${NC}  iPerf3 Server Mode"
    echo -e "  ${CYAN}[3]${NC}  iPerf3 Client Test"
    echo -e "  ${CYAN}[4]${NC}  Disk I/O Benchmark"
    echo -e "  ${CYAN}[5]${NC}  CPU Benchmark (sysbench)"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) curl -s https://raw.githubusercontent.com/sivel/speedtest-cli/master/speedtest.py | python3 -; press_any; speedtest_menu ;;
        2) iperf3 -s & msg_ok "iPerf3 server started on port 5201"; press_any; speedtest_menu ;;
        3) echo -ne "  Server IP: "; read -r S; iperf3 -c "$S"; press_any; speedtest_menu ;;
        4) dd if=/dev/zero of=/tmp/test bs=64k count=16k oflag=direct 2>&1; rm -f /tmp/test; press_any; speedtest_menu ;;
        5) sysbench cpu --cpu-max-prime=20000 run 2>/dev/null || msg_warn "Install: apt install sysbench"; press_any; speedtest_menu ;;
        0) main_menu ;;
        *) speedtest_menu ;;
    esac
}

# ============================================================
# 11. SERVICE MANAGER
# ============================================================
service_manager_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  SERVICE MANAGER${NC}"
    SERVICES=("ssh" "nginx" "xray" "openvpn" "fail2ban" "cron" "ufw")
    echo -e "\n  ${WHITE}Current Status:${NC}"
    for svc in "${SERVICES[@]}"; do
        STATUS=$(systemctl is-active "$svc" 2>/dev/null)
        COLOR="${GREEN}"; [[ "$STATUS" != "active" ]] && COLOR="${RED}"
        printf "  %-15s ${COLOR}%-10s${NC}\n" "$svc" "$STATUS"
    done
    echo -e "\n  ${CYAN}[1]${NC} Start service  ${CYAN}[2]${NC} Stop service  ${CYAN}[3]${NC} Restart  ${CYAN}[4]${NC} Enable  ${CYAN}[5]${NC} Disable"
    echo -ne "  ${WHITE}Action: ${NC}"; read -r ACTION
    echo -ne "  ${WHITE}Service name: ${NC}"; read -r SVC
    case $ACTION in
        1) systemctl start "$SVC" && msg_ok "Started $SVC" ;;
        2) systemctl stop "$SVC" && msg_ok "Stopped $SVC" ;;
        3) systemctl restart "$SVC" && msg_ok "Restarted $SVC" ;;
        4) systemctl enable "$SVC" && msg_ok "Enabled $SVC" ;;
        5) systemctl disable "$SVC" && msg_ok "Disabled $SVC" ;;
    esac
    press_any; main_menu
}

# ============================================================
# 12. SYSTEM UPDATE & CLEANUP
# ============================================================
system_update_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  SYSTEM UPDATE & CLEANUP${NC}"
    echo -e "  ${CYAN}[1]${NC}  Update System Packages"
    echo -e "  ${CYAN}[2]${NC}  Upgrade All Packages"
    echo -e "  ${CYAN}[3]${NC}  Remove Unused Packages"
    echo -e "  ${CYAN}[4]${NC}  Clean APT Cache"
    echo -e "  ${CYAN}[5]${NC}  Clear System Logs"
    echo -e "  ${CYAN}[6]${NC}  Clear Tmp Files"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) apt-get update; press_any; system_update_menu ;;
        2) apt-get upgrade -y; press_any; system_update_menu ;;
        3) apt-get autoremove -y; press_any; system_update_menu ;;
        4) apt-get clean; msg_ok "APT cache cleared!"; press_any; system_update_menu ;;
        5) journalctl --vacuum-time=7d; msg_ok "Logs cleared!"; press_any; system_update_menu ;;
        6) rm -rf /tmp/* 2>/dev/null; msg_ok "Tmp cleared!"; press_any; system_update_menu ;;
        0) main_menu ;;
        *) system_update_menu ;;
    esac
}

# ============================================================
# 13. CRON JOB MANAGER
# ============================================================
cron_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  CRON JOB MANAGER${NC}"
    echo -e "  ${CYAN}[1]${NC}  List Cron Jobs"
    echo -e "  ${CYAN}[2]${NC}  Add Cron Job"
    echo -e "  ${CYAN}[3]${NC}  Edit Crontab"
    echo -e "  ${CYAN}[4]${NC}  Remove All Cron Jobs"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) crontab -l 2>/dev/null || msg_warn "No cron jobs."; press_any; cron_menu ;;
        2) echo -ne "  Cron expression (e.g. 0 * * * * /script.sh): "; read -r JOB; (crontab -l 2>/dev/null; echo "$JOB") | crontab -; msg_ok "Cron job added!"; press_any; cron_menu ;;
        3) crontab -e; cron_menu ;;
        4) crontab -r 2>/dev/null; msg_ok "All cron jobs removed!"; press_any; cron_menu ;;
        0) main_menu ;;
        *) cron_menu ;;
    esac
}

# ============================================================
# 14. LOG VIEWER
# ============================================================
log_viewer_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  LOG VIEWER${NC}"
    echo -e "  ${CYAN}[1]${NC}  System Logs (journalctl)"
    echo -e "  ${CYAN}[2]${NC}  SSH Auth Log"
    echo -e "  ${CYAN}[3]${NC}  Nginx Access Log"
    echo -e "  ${CYAN}[4]${NC}  Nginx Error Log"
    echo -e "  ${CYAN}[5]${NC}  Fail2Ban Log"
    echo -e "  ${CYAN}[6]${NC}  Xray Log"
    echo -e "  ${CYAN}[7]${NC}  Kernel Log (dmesg)"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) journalctl -n 50 --no-pager; press_any; log_viewer_menu ;;
        2) tail -50 /var/log/auth.log 2>/dev/null || tail -50 /var/log/secure 2>/dev/null; press_any; log_viewer_menu ;;
        3) tail -50 /var/log/nginx/access.log 2>/dev/null; press_any; log_viewer_menu ;;
        4) tail -50 /var/log/nginx/error.log 2>/dev/null; press_any; log_viewer_menu ;;
        5) tail -50 /var/log/fail2ban.log 2>/dev/null; press_any; log_viewer_menu ;;
        6) tail -50 /var/log/xray/access.log 2>/dev/null; press_any; log_viewer_menu ;;
        7) dmesg | tail -40; press_any; log_viewer_menu ;;
        0) main_menu ;;
        *) log_viewer_menu ;;
    esac
}

# ============================================================
# 15. REBOOT / SHUTDOWN
# ============================================================
reboot_shutdown_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  REBOOT / SHUTDOWN${NC}"
    echo -e "  ${CYAN}[1]${NC}  Reboot Server"
    echo -e "  ${CYAN}[2]${NC}  Shutdown Server"
    echo -e "  ${CYAN}[3]${NC}  Schedule Reboot"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) echo -ne "  ${YELLOW}Confirm reboot? (y/n): ${NC}"; read -r C; [[ "$C" == "y" ]] && reboot ;;
        2) echo -ne "  ${RED}Confirm shutdown? (y/n): ${NC}"; read -r C; [[ "$C" == "y" ]] && shutdown -h now ;;
        3) echo -ne "  Minutes until reboot: "; read -r M; shutdown -r "$M" && msg_ok "Server will reboot in $M minutes!" ;;
        0) main_menu ;;
        *) reboot_shutdown_menu ;;
    esac
}

# ============================================================
# 16. AUTOMATION ENGINE
# ============================================================
automation_menu() {
    show_banner
    echo -e "${MAGENTA}${BOLD}  ⚡ AUTOMATION ENGINE${NC}"
    echo -e "  ${DIM}Fully automated setup & maintenance tasks${NC}"
    echo
    echo -e "  ${CYAN}[1]${NC}  🚀 One-Click Full Server Setup"
    echo -e "  ${CYAN}[2]${NC}  👥 Bulk Create SSH Users (from file)"
    echo -e "  ${CYAN}[3]${NC}  🗑️  Auto Delete Expired Users"
    echo -e "  ${CYAN}[4]${NC}  📦 Auto Backup Scheduler (cron)"
    echo -e "  ${CYAN}[5]${NC}  🔄 Auto Restart Dead Services (watchdog)"
    echo -e "  ${CYAN}[6]${NC}  🔐 Auto Renew SSL Certificates"
    echo -e "  ${CYAN}[7]${NC}  📊 Daily System Report (email/log)"
    echo -e "  ${CYAN}[8]${NC}  🛡️  Auto Ban Brute-Force IPs"
    echo -e "  ${CYAN}[9]${NC}  💾 Auto Setup Swap Memory"
    echo -e "  ${CYAN}[10]${NC} ⚡ Auto Enable BBR + TCP Optimization"
    echo -e "  ${CYAN}[11]${NC} 📢 Disk Usage Alert (auto-notify)"
    echo -e "  ${CYAN}[12]${NC} 🔧 Install All Essential Tools"
    echo -e "  ${CYAN}[13]${NC} 📋 View Automation Logs"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -e "  ${DIM}─────────────────────────────────────────────────────${NC}"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1)  auto_full_setup ;;
        2)  auto_bulk_ssh_users ;;
        3)  auto_delete_expired ;;
        4)  auto_backup_scheduler ;;
        5)  auto_watchdog ;;
        6)  auto_ssl_renew ;;
        7)  auto_daily_report ;;
        8)  auto_ban_brute_force ;;
        9)  auto_swap_setup ;;
        10) auto_bbr_tcp ;;
        11) auto_disk_alert ;;
        12) auto_install_tools ;;
        13) view_automation_logs ;;
        0)  main_menu ;;
        *)  automation_menu ;;
    esac
}

# ─────────────────────────────────────────────
# [1] ONE-CLICK FULL SERVER SETUP
# ─────────────────────────────────────────────
auto_full_setup() {
    show_banner
    echo -e "${MAGENTA}${BOLD}  🚀 ONE-CLICK FULL SERVER SETUP${NC}"
    echo -e "  ${YELLOW}This will: update system, install Nginx, Xray, Fail2Ban,"
    echo -e "  enable UFW, optimize TCP (BBR), and set up auto-backup.${NC}"
    echo
    echo -ne "  ${WHITE}Proceed? (y/n): ${NC}"; read -r CONFIRM
    [[ "$CONFIRM" != "y" ]] && automation_menu

    local LOG="/var/log/zeqtora_setup.log"
    exec &> >(tee -a "$LOG")

    echo -e "\n${CYAN}[STEP 1/8] Updating system packages...${NC}"
    apt-get update -qq && apt-get upgrade -y -qq
    msg_ok "System updated"

    echo -e "\n${CYAN}[STEP 2/8] Installing essential packages...${NC}"
    apt-get install -y -qq curl wget unzip git nano ufw fail2ban \
        net-tools iptables-persistent vnstat cron logrotate \
        openssl ca-certificates lsof htop ncdu
    msg_ok "Essential packages installed"

    echo -e "\n${CYAN}[STEP 3/8] Installing Nginx...${NC}"
    apt-get install -y -qq nginx
    systemctl enable nginx --now
    msg_ok "Nginx installed and started"

    echo -e "\n${CYAN}[STEP 4/8] Installing Xray-core...${NC}"
    bash <(curl -Ls https://raw.githubusercontent.com/XTLS/Xray-install/main/install-release.sh) @ install -q 2>/dev/null
    msg_ok "Xray installed"

    echo -e "\n${CYAN}[STEP 5/8] Configuring UFW Firewall...${NC}"
    ufw --force reset > /dev/null 2>&1
    ufw default deny incoming > /dev/null 2>&1
    ufw default allow outgoing > /dev/null 2>&1
    ufw allow 22/tcp > /dev/null 2>&1
    ufw allow 80/tcp > /dev/null 2>&1
    ufw allow 443/tcp > /dev/null 2>&1
    ufw --force enable > /dev/null 2>&1
    msg_ok "UFW configured (ports 22, 80, 443 open)"

    echo -e "\n${CYAN}[STEP 6/8] Configuring Fail2Ban...${NC}"
    systemctl enable fail2ban --now
    cat > /etc/fail2ban/jail.local <<'EOF'
[DEFAULT]
bantime  = 3600
findtime = 600
maxretry = 5

[sshd]
enabled = true
port    = ssh
logpath = %(sshd_log)s
EOF
    systemctl restart fail2ban
    msg_ok "Fail2Ban configured"

    echo -e "\n${CYAN}[STEP 7/8] Enabling BBR TCP optimization...${NC}"
    _apply_bbr_sysctl
    msg_ok "BBR + TCP optimizations applied"

    echo -e "\n${CYAN}[STEP 8/8] Setting up auto-backup cron...${NC}"
    mkdir -p /root/backups
    CRON_BACKUP="0 3 * * * tar czf /root/backups/auto_\$(date +\%Y\%m\%d).tar.gz /etc /usr/local/etc 2>/dev/null && find /root/backups -name 'auto_*.tar.gz' -mtime +7 -delete"
    (crontab -l 2>/dev/null | grep -v 'auto_backup'; echo "$CRON_BACKUP") | crontab -
    msg_ok "Auto-backup cron installed (runs daily at 3AM)"

    echo
    echo -e "${GREEN}${BOLD}  ✅ FULL SETUP COMPLETE!${NC}"
    echo -e "  Setup log saved to: ${CYAN}$LOG${NC}"
    echo -e "  Server IP     : ${CYAN}$(get_ip)${NC}"
    echo -e "  Open ports    : 22, 80, 443"
    press_any; automation_menu
}

_apply_bbr_sysctl() {
    cat >> /etc/sysctl.conf <<'EOF'
# Zeqtora TCP Optimizations
net.core.default_qdisc = fq
net.ipv4.tcp_congestion_control = bbr
net.ipv4.tcp_fastopen = 3
net.core.rmem_max = 67108864
net.core.wmem_max = 67108864
net.ipv4.tcp_rmem = 4096 87380 67108864
net.ipv4.tcp_wmem = 4096 65536 67108864
net.ipv4.tcp_mtu_probing = 1
net.ipv4.tcp_tw_reuse = 1
EOF
    sysctl -p > /dev/null 2>&1
}

# ─────────────────────────────────────────────
# [2] BULK CREATE SSH USERS FROM FILE
# ─────────────────────────────────────────────
auto_bulk_ssh_users() {
    show_banner
    echo -e "${WHITE}${BOLD}  👥 BULK SSH USER CREATOR${NC}"
    echo -e "  ${DIM}File format per line: username:password:days${NC}"
    echo -e "  ${DIM}Example: john:pass123:30${NC}"
    echo
    echo -ne "  Path to user list file [/root/users.txt]: "; read -r UFILE
    UFILE=${UFILE:-/root/users.txt}

    if [[ ! -f "$UFILE" ]]; then
        msg_warn "File not found: $UFILE"
        echo -ne "  ${WHITE}Create sample file? (y/n): ${NC}"; read -r C
        if [[ "$C" == "y" ]]; then
            cat > "$UFILE" <<'EOF'
user1:password1:30
user2:password2:30
user3:password3:7
EOF
            msg_ok "Sample file created at $UFILE. Edit it then run again."
        fi
        press_any; automation_menu
        return
    fi

    local CREATED=0 SKIPPED=0
    echo
    while IFS=: read -r UNAME UPASS UDAYS; do
        [[ -z "$UNAME" || "$UNAME" == \#* ]] && continue
        if id "$UNAME" &>/dev/null; then
            msg_warn "Skipped (exists): $UNAME"
            ((SKIPPED++))
        else
            EXPIRY=$(date -d "+${UDAYS:-30} days" +%Y-%m-%d)
            useradd -M -s /bin/false -e "$EXPIRY" "$UNAME"
            echo "$UNAME:$UPASS" | chpasswd
            msg_ok "Created: $UNAME | Pass: $UPASS | Expires: $EXPIRY"
            ((CREATED++))
        fi
    done < "$UFILE"
    echo
    echo -e "  ${GREEN}Done! Created: $CREATED | Skipped: $SKIPPED${NC}"
    press_any; automation_menu
}

# ─────────────────────────────────────────────
# [3] AUTO DELETE EXPIRED USERS
# ─────────────────────────────────────────────
auto_delete_expired() {
    show_banner
    echo -e "${WHITE}${BOLD}  🗑️  AUTO DELETE EXPIRED SSH USERS${NC}"
    echo
    local DELETED=0
    local TODAY; TODAY=$(date +%Y-%m-%d)
    printf "  %-20s %-15s %s\n" "USER" "EXPIRED ON" "ACTION"
    echo -e "  ${DIM}────────────────────────────────────────────${NC}"
    while IFS=: read -r user _ uid _ _ _ shell; do
        [[ $uid -lt 1000 ]] && continue
        [[ "$shell" != "/bin/false" && "$shell" != "/usr/sbin/nologin" ]] && continue
        EXPIRY=$(chage -l "$user" 2>/dev/null | grep "Account expires" | cut -d: -f2 | xargs)
        [[ "$EXPIRY" == "never" || -z "$EXPIRY" ]] && continue
        EXP_DATE=$(date -d "$EXPIRY" +%Y-%m-%d 2>/dev/null) || continue
        if [[ "$EXP_DATE" < "$TODAY" ]]; then
            userdel -r "$user" 2>/dev/null
            printf "  %-20s %-15s ${RED}DELETED${NC}\n" "$user" "$EXP_DATE"
            ((DELETED++))
        fi
    done < /etc/passwd
    echo
    echo -e "  ${GREEN}Total deleted: $DELETED expired users${NC}"

    echo -ne "\n  ${WHITE}Schedule this to run daily? (y/n): ${NC}"; read -r SCHED
    if [[ "$SCHED" == "y" ]]; then
        SCRIPT_PATH=$(readlink -f "$0")
        CRON_LINE="0 0 * * * bash $SCRIPT_PATH --auto-delete-expired >> /var/log/zeqtora_cleanup.log 2>&1"
        (crontab -l 2>/dev/null | grep -v 'auto-delete-expired'; echo "$CRON_LINE") | crontab -
        msg_ok "Daily cleanup cron installed (runs at midnight)"
    fi
    press_any; automation_menu
}

# ─────────────────────────────────────────────
# [4] AUTO BACKUP SCHEDULER
# ─────────────────────────────────────────────
auto_backup_scheduler() {
    show_banner
    echo -e "${WHITE}${BOLD}  📦 AUTO BACKUP SCHEDULER${NC}"
    echo
    echo -e "  ${CYAN}[1]${NC}  Schedule Daily Backup (3 AM)"
    echo -e "  ${CYAN}[2]${NC}  Schedule Weekly Backup (Sunday 2 AM)"
    echo -e "  ${CYAN}[3]${NC}  Set Backup Retention Days"
    echo -e "  ${CYAN}[4]${NC}  View Current Backup Crons"
    echo -e "  ${CYAN}[5]${NC}  Remove Backup Crons"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    mkdir -p /root/backups
    case $OPT in
        1)
            CRON="0 3 * * * tar czf /root/backups/daily_\$(date +\%Y\%m\%d).tar.gz /etc /usr/local/etc 2>/dev/null"
            (crontab -l 2>/dev/null | grep -v 'daily_'; echo "$CRON") | crontab -
            msg_ok "Daily backup scheduled at 3 AM"
            ;;
        2)
            CRON="0 2 * * 0 tar czf /root/backups/weekly_\$(date +\%Y\%m\%d).tar.gz /etc /usr/local/etc 2>/dev/null"
            (crontab -l 2>/dev/null | grep -v 'weekly_'; echo "$CRON") | crontab -
            msg_ok "Weekly backup scheduled (Sunday 2 AM)"
            ;;
        3)
            echo -ne "  Keep backups for how many days? [7]: "; read -r DAYS
            DAYS=${DAYS:-7}
            CRON="30 3 * * * find /root/backups -name '*.tar.gz' -mtime +$DAYS -delete"
            (crontab -l 2>/dev/null | grep -v 'find /root/backups'; echo "$CRON") | crontab -
            msg_ok "Backups older than $DAYS days will be auto-deleted"
            ;;
        4)
            echo -e "\n  ${WHITE}Backup-related cron jobs:${NC}"
            crontab -l 2>/dev/null | grep -E 'backup|backups' || msg_warn "None found"
            ;;
        5)
            crontab -l 2>/dev/null | grep -v -E 'backup|backups' | crontab -
            msg_ok "Backup crons removed"
            ;;
        0) automation_menu; return ;;
    esac
    press_any; auto_backup_scheduler
}

# ─────────────────────────────────────────────
# [5] AUTO WATCHDOG - RESTART DEAD SERVICES
# ─────────────────────────────────────────────
auto_watchdog() {
    show_banner
    echo -e "${WHITE}${BOLD}  🔄 AUTO SERVICE WATCHDOG${NC}"
    echo -e "  ${DIM}Automatically restarts services if they go offline${NC}"
    echo
    echo -ne "  Services to watch (space-separated) [nginx xray ssh fail2ban]: "
    read -r SVCS
    SVCS=${SVCS:-"nginx xray ssh fail2ban"}

    WDOG_SCRIPT="/usr/local/bin/zeqtora_watchdog.sh"
    cat > "$WDOG_SCRIPT" <<EOF
#!/bin/bash
SERVICES="$SVCS"
LOG="/var/log/zeqtora_watchdog.log"
for svc in \$SERVICES; do
    if ! systemctl is-active --quiet "\$svc"; then
        systemctl restart "\$svc"
        echo "[\$(date)] RESTARTED: \$svc" >> "\$LOG"
    fi
done
EOF
    chmod +x "$WDOG_SCRIPT"

    CRON="*/5 * * * * bash $WDOG_SCRIPT"
    (crontab -l 2>/dev/null | grep -v 'zeqtora_watchdog'; echo "$CRON") | crontab -
    msg_ok "Watchdog installed! Monitors: $SVCS"
    msg_info "Runs every 5 minutes. Log: /var/log/zeqtora_watchdog.log"

    echo -ne "\n  ${WHITE}Run watchdog check now? (y/n): ${NC}"; read -r RUN
    if [[ "$RUN" == "y" ]]; then
        echo -e "\n  ${CYAN}Current service status:${NC}"
        for svc in $SVCS; do
            STATUS=$(systemctl is-active "$svc" 2>/dev/null)
            COLOR="${GREEN}"; [[ "$STATUS" != "active" ]] && COLOR="${RED}"
            printf "  %-15s ${COLOR}%s${NC}\n" "$svc" "$STATUS"
        done
        bash "$WDOG_SCRIPT"
        msg_ok "Watchdog check complete!"
    fi
    press_any; automation_menu
}

# ─────────────────────────────────────────────
# [6] AUTO SSL CERTIFICATE RENEWAL
# ─────────────────────────────────────────────
auto_ssl_renew() {
    show_banner
    echo -e "${WHITE}${BOLD}  🔐 AUTO SSL RENEWAL SETUP${NC}"
    echo
    if ! command -v certbot &>/dev/null; then
        msg_warn "Certbot not found. Installing..."
        apt-get install -y certbot python3-certbot-nginx -qq
        msg_ok "Certbot installed"
    fi

    echo -e "  ${CYAN}[1]${NC}  Setup Auto-Renewal Cron (twice daily)"
    echo -e "  ${CYAN}[2]${NC}  Test Renewal (dry-run)"
    echo -e "  ${CYAN}[3]${NC}  Force Renew All Now"
    echo -e "  ${CYAN}[4]${NC}  List Certificate Expiry Dates"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1)
            CRON1="0 */12 * * * certbot renew --quiet --nginx >> /var/log/certbot_renew.log 2>&1"
            (crontab -l 2>/dev/null | grep -v 'certbot renew'; echo "$CRON1") | crontab -
            msg_ok "SSL auto-renewal cron installed (runs every 12 hours)"
            ;;
        2)
            certbot renew --dry-run
            ;;
        3)
            certbot renew --force-renewal --nginx
            msg_ok "All certificates force-renewed!"
            ;;
        4)
            echo -e "\n  ${WHITE}Certificate Expiry:${NC}"
            for cert in /etc/letsencrypt/live/*/cert.pem; do
                DOMAIN=$(echo "$cert" | cut -d/ -f6)
                EXPIRY=$(openssl x509 -enddate -noout -in "$cert" 2>/dev/null | cut -d= -f2)
                printf "  %-30s %s\n" "$DOMAIN" "$EXPIRY"
            done
            ;;
        0) automation_menu; return ;;
    esac
    press_any; auto_ssl_renew
}

# ─────────────────────────────────────────────
# [7] DAILY SYSTEM REPORT
# ─────────────────────────────────────────────
auto_daily_report() {
    show_banner
    echo -e "${WHITE}${BOLD}  📊 DAILY SYSTEM REPORT${NC}"
    echo
    REPORT_SCRIPT="/usr/local/bin/zeqtora_report.sh"
    cat > "$REPORT_SCRIPT" <<'REPORT'
#!/bin/bash
REPORT_LOG="/var/log/zeqtora_daily_report.log"
IP=$(curl -s ifconfig.me 2>/dev/null)
DATE=$(date "+%Y-%m-%d %H:%M:%S")
UPTIME=$(uptime -p)
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}')
MEM=$(free -m | awk '/Mem:/{printf "%.1f%% (%dMB/%dMB)", $3/$2*100, $3, $2}')
DISK=$(df -h / | awk 'NR==2{print $5" ("$3"/"$2")"}' )
ONLINE=$(who | wc -l)
{
echo "=================================================="
echo " ZEQTORA DAILY REPORT  -  $DATE"
echo "=================================================="
echo "  Server IP  : $IP"
echo "  Uptime     : $UPTIME"
echo "  CPU Usage  : ${CPU}%"
echo "  Memory     : $MEM"
echo "  Disk       : $DISK"
echo "  Online     : $ONLINE user(s)"
echo
echo "  -- SSH USERS --"
awk -F: '\''$3>=1000 && ($7=="/bin/false"||$7=="/usr/sbin/nologin") {print "  - "$1}'\''/etc/passwd
echo
echo "  -- SERVICES --"
for s in nginx xray ssh fail2ban; do
    STATUS=$(systemctl is-active "$s" 2>/dev/null)
    echo "  $s: $STATUS"
done
echo "=================================================="
} >> "$REPORT_LOG"
REPORT
    chmod +x "$REPORT_SCRIPT"

    CRON="0 8 * * * bash $REPORT_SCRIPT"
    (crontab -l 2>/dev/null | grep -v 'zeqtora_report'; echo "$CRON") | crontab -
    msg_ok "Daily report scheduled at 8 AM"
    msg_info "Log file: /var/log/zeqtora_daily_report.log"

    echo -ne "\n  ${WHITE}Generate report now? (y/n): ${NC}"; read -r RUN
    if [[ "$RUN" == "y" ]]; then
        bash "$REPORT_SCRIPT"
        echo
        tail -30 /var/log/zeqtora_daily_report.log
    fi
    press_any; automation_menu
}

# ─────────────────────────────────────────────
# [8] AUTO BAN BRUTE-FORCE IPs
# ─────────────────────────────────────────────
auto_ban_brute_force() {
    show_banner
    echo -e "${WHITE}${BOLD}  🛡️  AUTO BRUTE-FORCE BANNER${NC}"
    echo
    echo -ne "  Max failed attempts before ban [5]: "; read -r MAX
    MAX=${MAX:-5}
    echo -ne "  Time window in minutes [10]: "; read -r WINDOW
    WINDOW=${WINDOW:-10}

    BAN_SCRIPT="/usr/local/bin/zeqtora_autoban.sh"
    cat > "$BAN_SCRIPT" <<EOF
#!/bin/bash
MAX=$MAX
WINDOW=$WINDOW
LOG="/var/log/zeqtora_autoban.log"
TIME_LIMIT=\$(date -d "-\${WINDOW} minutes" "+%b %e %H:%M" 2>/dev/null)
declare -A COUNT
while read -r line; do
    IP=\$(echo "\$line" | grep -oE '[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' | head -1)
    [[ -z "\$IP" ]] && continue
    COUNT[\$IP]=\$(( \${COUNT[\$IP]:-0} + 1 ))
done < <(grep "Failed password" /var/log/auth.log 2>/dev/null || \
         grep "Failed password" /var/log/secure 2>/dev/null)
for IP in "\${!COUNT[@]}"; do
    [[ \${COUNT[\$IP]} -ge \$MAX ]] || continue
    if ! iptables -C INPUT -s "\$IP" -j DROP 2>/dev/null; then
        iptables -A INPUT -s "\$IP" -j DROP
        echo "[\$(date)] BANNED: \$IP (\${COUNT[\$IP]} attempts)" >> "\$LOG"
    fi
done
EOF
    chmod +x "$BAN_SCRIPT"

    CRON="*/10 * * * * bash $BAN_SCRIPT"
    (crontab -l 2>/dev/null | grep -v 'zeqtora_autoban'; echo "$CRON") | crontab -
    msg_ok "Auto-ban installed! Bans IPs with >$MAX fails in $WINDOW min"
    msg_info "Runs every 10 minutes. Log: /var/log/zeqtora_autoban.log"

    echo -ne "\n  ${WHITE}Run ban scan now? (y/n): ${NC}"; read -r RUN
    [[ "$RUN" == "y" ]] && bash "$BAN_SCRIPT" && msg_ok "Scan complete! Check /var/log/zeqtora_autoban.log"
    press_any; automation_menu
}

# ─────────────────────────────────────────────
# [9] AUTO SETUP SWAP MEMORY
# ─────────────────────────────────────────────
auto_swap_setup() {
    show_banner
    echo -e "${WHITE}${BOLD}  💾 AUTO SWAP MEMORY SETUP${NC}"
    echo
    CURRENT_SWAP=$(swapon --show 2>/dev/null)
    if [[ -n "$CURRENT_SWAP" ]]; then
        echo -e "  ${YELLOW}Existing swap:${NC}"
        swapon --show
        echo
    else
        echo -e "  ${YELLOW}No swap currently configured.${NC}"
    fi
    echo -ne "  Swap size in GB [2]: "; read -r SWAPGB
    SWAPGB=${SWAPGB:-2}
    local SWAPFILE="/swapfile"

    if [[ -f "$SWAPFILE" ]]; then
        swapoff "$SWAPFILE" 2>/dev/null
        rm -f "$SWAPFILE"
    fi
    fallocate -l "${SWAPGB}G" "$SWAPFILE" || dd if=/dev/zero of="$SWAPFILE" bs=1M count=$((SWAPGB * 1024)) 2>/dev/null
    chmod 600 "$SWAPFILE"
    mkswap "$SWAPFILE" > /dev/null
    swapon "$SWAPFILE"
    grep -q "$SWAPFILE" /etc/fstab || echo "$SWAPFILE none swap sw 0 0" >> /etc/fstab
    sysctl vm.swappiness=10 > /dev/null
    sed -i '/vm.swappiness/d' /etc/sysctl.conf
    echo "vm.swappiness=10" >> /etc/sysctl.conf
    msg_ok "${SWAPGB}GB swap created, enabled, and persisted!"
    echo
    free -h
    press_any; automation_menu
}

# ─────────────────────────────────────────────
# [10] AUTO ENABLE BBR + TCP OPTIMIZATION
# ─────────────────────────────────────────────
auto_bbr_tcp() {
    show_banner
    echo -e "${WHITE}${BOLD}  ⚡ BBR + TCP OPTIMIZATION${NC}"
    echo
    CURRENT=$(sysctl net.ipv4.tcp_congestion_control 2>/dev/null | awk '{print $3}')
    echo -e "  Current TCP CC: ${CYAN}$CURRENT${NC}"
    echo
    msg_info "Applying BBR and performance sysctl tweaks..."

    # Remove old zeqtora block if exists
    sed -i '/# Zeqtora TCP/,/tcp_tw_reuse/d' /etc/sysctl.conf 2>/dev/null

    _apply_bbr_sysctl

    NEW=$(sysctl net.ipv4.tcp_congestion_control 2>/dev/null | awk '{print $3}')
    echo
    msg_ok "BBR enabled! TCP CC is now: ${GREEN}$NEW${NC}"
    echo
    echo -e "  ${WHITE}Applied optimizations:${NC}"
    echo -e "  • TCP BBR congestion control"
    echo -e "  • TCP Fast Open"
    echo -e "  • Socket buffer maximums (64MB)"
    echo -e "  • MTU probing"
    echo -e "  • TCP TIME-WAIT reuse"
    press_any; automation_menu
}

# ─────────────────────────────────────────────
# [11] DISK USAGE ALERT
# ─────────────────────────────────────────────
auto_disk_alert() {
    show_banner
    echo -e "${WHITE}${BOLD}  📢 DISK USAGE ALERT${NC}"
    echo -e "  ${DIM}Logs an alert when disk usage exceeds threshold${NC}"
    echo
    echo -ne "  Alert threshold % [80]: "; read -r THRESHOLD
    THRESHOLD=${THRESHOLD:-80}

    ALERT_SCRIPT="/usr/local/bin/zeqtora_diskalert.sh"
    cat > "$ALERT_SCRIPT" <<EOF
#!/bin/bash
THRESH=$THRESHOLD
LOG="/var/log/zeqtora_diskalert.log"
USAGE=\$(df / | awk 'NR==2{print \$5}' | tr -d '%')
if [[ \$USAGE -ge \$THRESH ]]; then
    echo "[\$(date)] ⚠ DISK ALERT: /  is at \${USAGE}% (threshold: \${THRESH}%)" >> "\$LOG"
    echo "[\$(date)] ⚠ DISK ALERT: /  is at \${USAGE}% (threshold: \${THRESH}%)"
fi
EOF
    chmod +x "$ALERT_SCRIPT"

    CRON="0 * * * * bash $ALERT_SCRIPT"
    (crontab -l 2>/dev/null | grep -v 'zeqtora_diskalert'; echo "$CRON") | crontab -
    msg_ok "Disk alert installed! Threshold: ${THRESHOLD}%. Checks every hour."
    msg_info "Alert log: /var/log/zeqtora_diskalert.log"

    echo -ne "\n  ${WHITE}Run disk check now? (y/n): ${NC}"; read -r RUN
    [[ "$RUN" == "y" ]] && bash "$ALERT_SCRIPT" || echo -e "  Current usage: $(df -h / | awk 'NR==2{print $5}')"
    press_any; automation_menu
}

# ─────────────────────────────────────────────
# [12] INSTALL ALL ESSENTIAL TOOLS
# ─────────────────────────────────────────────
auto_install_tools() {
    show_banner
    echo -e "${WHITE}${BOLD}  🔧 INSTALL ALL ESSENTIAL TOOLS${NC}"
    echo
    echo -e "  ${DIM}Will install:${NC}"
    echo -e "  curl wget git nano vim htop ncdu net-tools iptables-persistent"
    echo -e "  vnstat cron logrotate ufw fail2ban openssl ca-certificates"
    echo -e "  lsof unzip zip tar gzip nmap iperf3 mtr dnsutils whois"
    echo -e "  python3 python3-pip socat jq screen tmux"
    echo
    echo -ne "  ${WHITE}Proceed? (y/n): ${NC}"; read -r C
    [[ "$C" != "y" ]] && automation_menu && return

    msg_info "Updating package lists..."
    apt-get update -qq

    local TOOLS=(
        curl wget git nano vim htop ncdu net-tools iptables-persistent
        vnstat cron logrotate ufw fail2ban openssl ca-certificates
        lsof unzip zip tar gzip nmap iperf3 mtr dnsutils whois
        python3 python3-pip socat jq screen tmux
    )

    local INSTALLED=0 FAILED=0
    for tool in "${TOOLS[@]}"; do
        if apt-get install -y -qq "$tool" &>/dev/null; then
            msg_ok "Installed: $tool"
            ((INSTALLED++))
        else
            msg_warn "Failed/skip: $tool"
            ((FAILED++))
        fi
    done
    echo
    echo -e "  ${GREEN}✅ Done! Installed: $INSTALLED | Failed/skipped: $FAILED${NC}"
    press_any; automation_menu
}

# ─────────────────────────────────────────────
# [13] VIEW AUTOMATION LOGS
# ─────────────────────────────────────────────
view_automation_logs() {
    show_banner
    echo -e "${WHITE}${BOLD}  📋 AUTOMATION LOGS${NC}"
    echo
    echo -e "  ${CYAN}[1]${NC}  Watchdog Log"
    echo -e "  ${CYAN}[2]${NC}  Auto-Ban Log"
    echo -e "  ${CYAN}[3]${NC}  Daily Report Log"
    echo -e "  ${CYAN}[4]${NC}  Disk Alert Log"
    echo -e "  ${CYAN}[5]${NC}  SSL Renewal Log"
    echo -e "  ${CYAN}[6]${NC}  Full Setup Log"
    echo -e "  ${CYAN}[7]${NC}  Cleanup Log"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) tail -40 /var/log/zeqtora_watchdog.log 2>/dev/null || msg_warn "No log yet." ;;
        2) tail -40 /var/log/zeqtora_autoban.log 2>/dev/null || msg_warn "No log yet." ;;
        3) tail -40 /var/log/zeqtora_daily_report.log 2>/dev/null || msg_warn "No log yet." ;;
        4) tail -40 /var/log/zeqtora_diskalert.log 2>/dev/null || msg_warn "No log yet." ;;
        5) tail -40 /var/log/certbot_renew.log 2>/dev/null || msg_warn "No log yet." ;;
        6) tail -60 /var/log/zeqtora_setup.log 2>/dev/null || msg_warn "No log yet." ;;
        7) tail -40 /var/log/zeqtora_cleanup.log 2>/dev/null || msg_warn "No log yet." ;;
        0) automation_menu; return ;;
    esac
    press_any; view_automation_logs
}

# ============================================================
# 17. 🔐 SSH STEALTH (TLS / SNI / WEBSOCKET)
# ============================================================
stealth_ssh_menu() {
    show_banner
    echo -e "${WHITE}${BOLD}  🔐 SSH STEALTH MANAGEMENT${NC}"
    echo -e "  ${DIM}Stealth ports: 442 (TLS) | 109/143 (SSH) | 88 (WS)${NC}"
    echo
    echo -e "  ${CYAN}[1]${NC}  🚀 One-Click Stealth Setup (Stunnel + Dropbear + WS)"
    echo -e "  ${CYAN}[2]${NC}  Install Dropbear only"
    echo -e "  ${CYAN}[3]${NC}  Install Stunnel5 only (TLS/SNI)"
    echo -e "  ${CYAN}[4]${NC}  Install WebSocket Proxy only"
    echo -e "  ${CYAN}[5]${NC}  Check Service Status"
    echo -e "  ${CYAN}[6]${NC}  Restart Stealth Services"
    echo -e "  ${RED}[0]${NC}  Back"
    echo -ne "  ${WHITE}Select: ${NC}"; read -r OPT
    case $OPT in
        1) install_stealth_all ;;
        2) install_dropbear ;;
        3) install_stunnel ;;
        4) install_ws_proxy ;;
        5) check_stealth_status ;;
        6) systemctl restart stunnel4 dropbear ws-proxy 2>/dev/null; msg_ok "Services restarted!"; press_any; stealth_ssh_menu ;;
        0) main_menu ;;
        *) stealth_ssh_menu ;;
    esac
}

install_stealth_all() {
    show_banner
    msg_info "Installing all Stealth components..."
    install_dropbear silent
    install_stunnel silent
    install_ws_proxy silent
    
    # Open ports
    ufw allow 109/tcp > /dev/null 2>&1
    ufw allow 143/tcp > /dev/null 2>&1
    ufw allow 442/tcp > /dev/null 2>&1
    ufw allow 88/tcp  > /dev/null 2>&1
    
    msg_ok "All Stealth SSH services installed and ports opened!"
    echo -e "\n  ${WHITE}Active Ports:${NC}"
    echo -e "  SSH (Dropbear) : ${CYAN}109, 143${NC}"
    echo -e "  SSH over TLS   : ${CYAN}442${NC} (SNI ready)"
    echo -e "  WebSocket (WS) : ${CYAN}88${NC}"
    press_any; stealth_ssh_menu
}

install_dropbear() {
    [[ "$1" != "silent" ]] && show_banner && msg_info "Installing Dropbear..."
    apt-get update -qq && apt-get install -y dropbear -qq
    # Configure Dropbear
    cat > /etc/default/dropbear <<EOF
NO_START=0
DROPBEAR_PORT=143
DROPBEAR_EXTRA_ARGS="-p 109"
DROPBEAR_BANNER="/etc/ssh/banner"
DROPBEAR_RECEIVE_WINDOW=65536
EOF
    # Ensure banner exists
    [[ ! -f /etc/ssh/banner ]] && echo "Welcome to Zeqtora Private Server" > /etc/ssh/banner
    systemctl enable dropbear --now
    systemctl restart dropbear
    [[ "$1" != "silent" ]] && msg_ok "Dropbear installed on ports 109, 143" && press_any && stealth_ssh_menu
}

install_stunnel() {
    [[ "$1" != "silent" ]] && show_banner && msg_info "Installing Stunnel5..."
    apt-get update -qq && apt-get install -y stunnel4 -qq
    local IP; IP=$(get_ip)
    
    # Config Stunnel (Fowards 442 to Dropbear 143)
    cat > /etc/stunnel/stunnel.conf <<EOF
pid = /var/run/stunnel.pid
cert = /etc/zeqtora/ssl/cert.pem
key = /etc/zeqtora/ssl/key.pem
client = no
socket = a:SO_REUSEADDR=1
socket = l:TCP_NODELAY=1
socket = r:TCP_NODELAY=1

[ssh-tls]
accept = 442
connect = 127.0.0.1:143
EOF
    # Enable stunnel service
    sed -i 's/ENABLED=0/ENABLED=1/g' /etc/default/stunnel4
    systemctl enable stunnel4 --now
    systemctl restart stunnel4
    [[ "$1" != "silent" ]] && msg_ok "Stunnel5 installed on port 442 (SNI supported)" && press_any && stealth_ssh_menu
}

install_ws_proxy() {
    [[ "$1" != "silent" ]] && show_banner && msg_info "Installing WebSocket Proxy (Python)..."
    apt-get update -qq && apt-get install -y python3 -qq
    
    # Download/Create Proxy Script
    cat > /usr/local/bin/ws-proxy.py <<'EOF'
import socket, threading, select

# Config
LISTENING_ADDR = '0.0.0.0'
LISTENING_PORT = 88
TARGET_ADDR = '127.0.0.1'
TARGET_PORT = 143 # Forward to Dropbear

def handler(client_socket):
    try:
        data = client_socket.recv(1024).decode('utf-8')
        if "Upgrade: websocket" in data:
            client_socket.send(b"HTTP/1.1 101 Switching Protocols\r\nUpgrade: websocket\r\nConnection: Upgrade\r\n\r\n")
            target_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            target_socket.connect((TARGET_ADDR, TARGET_PORT))
            
            sockets = [client_socket, target_socket]
            while True:
                r, w, e = select.select(sockets, [], [])
                if client_socket in r:
                    data = client_socket.recv(4096)
                    if not data: break
                    target_socket.send(data)
                if target_socket in r:
                    data = target_socket.recv(4096)
                    if not data: break
                    client_socket.send(data)
        else:
            client_socket.close()
    except:
        pass

server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
server.bind((LISTENING_ADDR, LISTENING_PORT))
server.listen(100)

while True:
    client, addr = server.accept()
    threading.Thread(target=handler, args=(client,)).start()
EOF
    chmod +x /usr/local/bin/ws-proxy.py
    
    # Create Systemd Service
    cat > /etc/systemd/system/ws-proxy.service <<EOF
[Unit]
Description=WebSocket SSH Proxy
After=network.target

[Service]
ExecStart=/usr/bin/python3 /usr/local/bin/ws-proxy.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOF
    systemctl daemon-reload
    systemctl enable ws-proxy --now
    systemctl restart ws-proxy
    [[ "$1" != "silent" ]] && msg_ok "WebSocket Proxy installed on port 88" && press_any && stealth_ssh_menu
}

check_stealth_status() {
    show_banner
    echo -e "${WHITE}${BOLD}  🕵️ STEALTH SSH STATUS${NC}\n"
    systemctl is-active --quiet dropbear && echo -e "  Dropbear   : ${GREEN}Active${NC}" || echo -e "  Dropbear   : ${RED}Inactive${NC}"
    systemctl is-active --quiet stunnel4 && echo -e "  Stunnel5   : ${GREEN}Active${NC}" || echo -e "  Stunnel5   : ${RED}Inactive${NC}"
    systemctl is-active --quiet ws-proxy && echo -e "  WS Proxy   : ${GREEN}Active${NC}" || echo -e "  WS Proxy   : ${RED}Inactive${NC}"
    echo
    echo -e "  ${WHITE}Listening Ports:${NC}"
    ss -tnlp | grep -E '109|143|442|88' || echo "  None"
    press_any; stealth_ssh_menu
}

# ============================================================
# ENTRY POINT
# ============================================================
main_menu
