source /usr/share/cachyos-fish-config/cachyos-config.fish
oh-my-posh init fish --config ~/material.omp.json | source
# overwrite greeting
# potentially disabling fastfetch function fish_greeting # smth smth
#end
oh-my-posh init fish | source

if status is-login; or status is-interactive
    if type -q gnome-keyring-daemon
        gnome-keyring-daemon --start --components=secrets,ssh | while read line
            set -l item (string split "=" $line)
            if test (count $item) -eq 2
                set -gx $item[1] $item[2]
            end
        end
    end
end

# Autostart 9router
fish_add_path "$HOME/.local/bin"

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# APP SHORTCUTS

# google docs
function docs
    nohup helium-browser "https://docs.google.com/document/u/1/?tgif=d" >/dev/null 2>&1 &
    disown
end

# chatgpt
function gpt
    nohup helium-browser "https://chatgpt.com" >/dev/null 2>&1 &
    disown
end

# google drive
function drive
    nohup helium-browser "https://drive.google.com/drive/my-drive?hl=ID" >/dev/null 2>&1 &
    disown
end

# google classroom
function classroom
    nohup helium-browser "https://classroom.google.com/u/1/" >/dev/null 2>&1 &
    disown
end

# github
function github
    nohup helium-browser "https://github.com/" >/dev/null 2>&1 &
    disown
end

# youtube
function yt
    nohup helium-browser "https://youtube.com/" >/dev/null 2>&1 &
    disown
end

# figma
function figma
    nohup helium-browser "https://www.figma.com/files/team/1060894060228597026/recents-and-sharing/recently-viewed?fuid=1060894054406811435" >/dev/null 2>&1 &
    disown
end

# 9router dashboard
function 9rd
    nohup helium-browser "http://localhost:20128" >/dev/null 2>&1 &
    disown
end

# dashboard mhs
function mhs
    nohup helium-browser "https://mhs.amikom.ac.id" >/dev/null 2>&1 &
    disown
end

# websearch
function websearch
    if test "$argv[1]" = -u
        if test (count $argv) -lt 2
            echo "Penggunaan: websearch -u <url>"
            return 1
        end

        nohup helium-browser "$argv[2]" >/dev/null 2>&1 &

    else if test "$argv[1]" = -k
        if test (count $argv) -lt 2
            echo "Penggunaan: websearch -k <keyword>"
            return 1
        end

        set -l keyword (string join ' ' $argv[2..-1])
        set -l url "https://www.google.com/search?q="(string escape --style=url "$keyword")

        nohup helium-browser "$url" >/dev/null 2>&1 &

    else
        nohup helium-browser >/dev/null 2>&1 &
    end

    disown
end

# localhost
function localhost --description "Open localhost in browser"
    set -l port 80

    if test (count $argv) -ge 2; and test "$argv[1]" = -p
        set port $argv[2]
    end

    nohup helium-browser "http://localhost:$port" >/dev/null 2>&1 &
    disown
end

# spotify
function spotify
    nohup flatpak run com.spotify.Client >/dev/null 2>&1 &
    disown
end

# google keep | notes
function notes
    nohup helium-browser "https://keep.google.com/u/0/?ec=wgc-keep-hero-goto#home" >/dev/null 2>&1 &
    disown
end

# nmcli
function con
    switch $argv[1]
        case -r rescan
            nmcli device wifi rescan
            and nmcli device wifi list

        case -l list
            nmcli device wifi list

        case -u up
            if test (count $argv) -lt 2
                echo "Penggunaan: con -u <nama-koneksi>"
                return 1
            end
            nmcli connection up "$argv[2]"

        case -d down
            if test (count $argv) -lt 2
                echo "Penggunaan: con -d <nama-koneksi>"
                return 1
            end
            nmcli connection down "$argv[2]"

        case '*'
            echo "Penggunaan: con [opsi]"
            echo ""
            echo "Opsi:"
            echo "  -r, rescan     Rescan jaringan"
            echo "  -l, list       List jaringan tersedia"
            echo "  -u, up         Connect ke jaringan"
            echo "  -d, down       Disconnect dari jaringan"
            return 1
    end
end

# fish config
function nvf
    nvim ~/.config/fish/config.fish
end

# reload fish config
function sf
    source ~/.config/fish/config.fish
end

# mendeley
function mendeley
    nohup helium-browser "https://www.mendeley.com/reference-manager/library/all-references" >/dev/null 2>&1 &
    disown
end

# alias
if status is-interactive
    alias dps 'docker ps'
    alias dcu 'sudo docker compose up'
    alias dcd 'sudo docker compose down'
    alias dcr 'sudo docker compose restart'
    alias dcb 'sudo docker compose build'
    alias dcud 'sudo docker compose up -d'
    alias dcudb 'sudo docker compose up -d --build'
    alias dl 'docker logs -f'
    alias di 'docker images'
    alias dip 'docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' '
    alias dk 'docker kill'
    alias cat ccat
    alias nv nvim
    alias nv. 'nvim .'
    alias merge ec
end

# cheatsheet
function cheatsheet
    set -l tampilkan_semua false

    if test (count $argv) -eq 0
        set tampilkan_semua true
    end

    # Bantuan
    if contains -- -h $argv
        echo "=== BANTUAN CHEATSHEET ==="
        echo ""
        echo "cheatsheet : Menampilkan semua kategori"
        echo "cheatsheet -shortcut : Menampilkan shortcut"
        echo "cheatsheet -docker : Menampilkan alias Docker"
        echo "cheatsheet -nvim : Menampilkan keybind Neovim"
        echo "cheatsheet -find : Menampilkan perintah pencarian file"
        echo "cheatsheet -kitty : Menampilkan keybind kitty"
        echo "cheatsheet -cline : workflows cline"
        echo "cheatsheet -helium : keybind helium"
        echo "cheatsheet -merge : keybind merge editor"
        echo "cheatsheet -h : Menampilkan bantuan"
        return
    end

    # Validasi argumen
    for arg in $argv
        if not contains -- $arg -shortcut -docker -nvim -find -h -kitty -helium -cline -merge
            echo "Opsi tidak dikenal: $arg"
            echo "Gunakan 'cheatsheet -h' untuk melihat bantuan."
            return 1
        end
    end

    # Shortcut
    if test "$tampilkan_semua" = true; or contains -- -shortcut $argv
        echo "=== SHORTCUT ==="
        echo ""
        echo "docs : Google Docs"
        echo "gpt : ChatGPT Web"
        echo "drive : Google Drive"
        echo "classroom : Google Classroom"
        echo "github : GitHub"
        echo "yt : YouTube"
        echo "figma : Figma"
        echo "9rd : Dashboard 9router"
        echo "mhs : dashboard mhs amikom"
        echo "websearch : Membuka Helium Browser"
        echo "localhost -p {port}: Membuka localhost sesuai port"
        echo "spotify : spotify"
        echo "notes : google keep"
        echo "con : nmcli quick control"
        echo "nvf : config fish"
        echo "sf : reload config fish"
        echo "mendeley : mendeley web"
        echo "merge : merge editor TUI (easy conflict)"
        echo ""
    end

    # Docker
    if test "$tampilkan_semua" = true; or contains -- -docker $argv
        echo "=== ALIAS DOCKER ==="
        echo ""
        echo "dps : docker ps"
        echo "dcu : sudo docker compose up"
        echo "dcd : sudo docker compose down"
        echo "dcr : sudo docker compose restart"
        echo "dcb : sudo docker compose build"
        echo "dcud : sudo docker compose up -d"
        echo "dcudb : sudo docker compose up -d --build"
        echo "dl : docker logs -f"
        echo "di : docker images"
        echo "dip : docker inspect ip address"
        echo "dk : docker kill"
        echo ""
    end

    # Neovim
    if test "$tampilkan_semua" = true; or contains -- -nvim $argv
        echo "=== KEYBIND / PERINTAH NEOVIM ==="
        echo ""
        echo "/keyword (mode command) : Mencari kata ke bawah"
        echo "?keyword (mode command) : Mencari kata ke atas"
        echo "e <file> (mode command) : Membuka file"
        echo "e <path-to-file/file> : Membuka file di folder lain"
        echo "Shift + L/H : Berpindah tab"
        echo "gg : Menuju baris pertama"
        echo "Shift + G : Menuju baris terakhir"
        echo "Double Space : Pencarian file global"
        echo "Space + e : Buka/tutup sidebar"
        echo "Space + ft : Membuka terminal"
        echo "Ctrl + d (mode terminal) : Menutup terminal"
        echo "Space + sg : Pencarian teks global"
        echo "Space + bd : Menutup buffer"
        echo "cd <path> (mode command) : Pindah direktori"
        echo "u : undo"
        echo "ctrl + r : redo"
        echo "shift + i : insert di awal baris"
        echo "shift + o : insert baris baru diatas"
        echo "o : insert baris baru dibawah"
        echo "shift + j : pindahkan baris dibawah ke baris kursor"
        echo "w : awal baris selanjutnya"
        echo "0 : awal baris (indent termasuk)"
        echo "shift + 4 : akhir baris"
        echo "^ : awal baris (tidak termasuk indent)"
        echo "yy : copy 1 baris"
        echo "dd : delete 1 baris"
        echo "c (visual mode) : ganti kata"
        echo "ctrl + v : visual mode multi line"
        echo "n : next keyword (search mode)"
        echo "# : previous keywprd (search mode)"
        echo "ctrl + h : toggle kursor ke sidebar"
        echo ""
        echo "=== ALIAS ==="
        echo "nv. : nvim dir saat ini"
        echo "nv <path> : nvim ke path tertentu"
        echo ""
    end

    # Find
    if test "$tampilkan_semua" = true; or contains -- -find $argv
        echo "=== PERINTAH PENCARIAN FILE ==="
        echo ""
        echo "find . -name <file> : Mencari file (peka huruf besar/kecil)"
        echo "find . -iname <file> : Mencari file (tidak peka huruf besar/kecil)"
        echo "find . -type f : Hanya mencari file"
        echo "find . -type d : Hanya mencari direktori"
        echo "find /home : Mencari di dalam direktori home/folder lain tergantung argumen"
        echo ""
    end

    # kitty
    if test "$tampilkan_semua" = true; or contains -- -kitty $argv
        echo "=== KEYBIND KITTY ==="
        echo ""
        echo "ctrl + Shift + w : Close tab"
        echo "ctrl + l : clear terminal"
        echo ""
    end

    # helium
    if test "$tampilkan_semua" = true; or contains -- -helium $argv
        echo "=== KEYBIND HELIUM ==="
        echo ""
        echo "ctrl + t : new tab"
        echo "ctrl + l : edit url"
        echo ""
    end

    # cline
    if test "$tampilkan_semua" = true; or contains -- -cline $argv
        echo "=== CLINE WORKFLOWS ==="
        echo ""
        echo "/approve-edit : setujui edit"
        echo "/approve-plan : setujui plan"
        echo "/approve-fix : setujui perbaikan"
        echo "/ignore-context : no context"
        echo "/start-planning : awal planning"
        echo "/triage : review recap"
        echo ""
    end

    # merge editor
    if test "$tampilkan_semua" = true; or contains -- -merge $argv
        echo "=== EASY CONFLICT KEYBIND ==="
        echo ""
        echo "n : next conflict"
        echo "p : previous conflict"
        echo "h : pilih ours"
        echo "l : pilih theirs"
        echo "o : apply ours"
        echo "t : apply theirs"
        echo "b : apply both"
        echo "r : apply base"
        echo "w : simpan"
        echo "q : quit"
        echo "u : undo"
        echo ""
    end
end
