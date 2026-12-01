{
  config,
  lib,
  pkgs,
  systemSettings,
  inputs,
  ...
}:

{
  # Enable AppImage support
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # Allow unfree packages and specific insecure packages
  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [
      "the_electron_version"
      "electron-36.9.5"
    ];
  };

  # Enable nix-ld to use Nix packages as dynamic libraries
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      openssl
      curl
    ];
  };

  # Nix store optimisations
  nix = {
    optimise = {
      automatic = true;
      dates = "weekly";
      persistent = true;
    };
  };

  # System packages
  environment.systemPackages = with pkgs; [
    ########### Errored

    #inputs.kathara.packages."${systemSettings.system}".default # Network emulator
    #kdePackages.xwaylandvideobridge # Xwayland bridge
    #owl # Owl library

    ############ Disabled programs ( Mostly for gaining space )

    # hakuneko # Manga Downloader
    # android-studio # Android IDE
    # heroic # Game client
    # dia # Diagram editor
    # lutris # Game client
    # jetbrains.idea # IDE
    # vscode # Code editor

    ########### Testing

    blender
    material-maker
    umu-launcher

    ########### Temporary

    ########### Essentials

    pkg-config # Package configuration
    openssl # SSL library
    cups # Printing support
    cups-filters # Printing support
    system-config-printer # Printing support
    zip # Archive manager
    udisks # Disk manager
    wl-clip-persist # Clipboard manager
    wl-clipboard # Clipboard manager
    cliphist # Clipboard manager
    hyprlock # Screen locker
    hyprland # Window manager
    zsh # Shell
    dunst # Notification manager
    pipewire # Audio server
    jack2 # Audio server
    pipewire.jack # Audio server
    wireplumber # Audio server
    pavucontrol # Audio control
    neovim # Text editor
    alacritty # Term. emulator
    git # Version manager
    awww # Wallpaper manager
    qimgv # Image viewer
    fastfetch # System fetch
    btop # System monitor
    p7zip # Archive manager
    unrar # Archive manager
    unzip # Archive manager
    ueberzugpp # Terminal Image viewer
    wev # Input event viewer
    mupdf # PDF viewer
    polkit # Authorization manager
    polkit_gnome # Authorization manager
    upower # Power management
    brightnessctl # Brightness control

    ########### Languages

    (pkgs.jdk.override { enableJavaFX = true; }) # Java
    biome # JavaScript/TypeScript linter
    pnpm # Node.js package manager
    R # R language
    nodejs_22 # Node.js
    rustfmt # Rust
    rustc # Rust
    rust-analyzer # Rust language server
    leptosfmt # Leptos utility
    cargo # Rust
    gcc # C
    libgcc # C
    clang-tools # C++
    cmake # C++
    conan # C++ package manager
    lcov # C++ code coverage
    php # PHP
    (pkgs.python3.withPackages (python-pkgs: [
      # Python
      python-pkgs.pandas
      python-pkgs.requests
      python-pkgs.setuptools
      python-pkgs.toml
    ]))
    typescript # TypeScript
    typescript-language-server # TypeScript
    polyml # ML
    nil # Nix Language Server
    nixd # Nix Language Server

    ########### Dependencies/Libraries

    vcpkg # C++ package manager
    vcpkg-tool # C++ package manager
    bind # DNS server
    fuse # Filesystem in Userspace
    libmtp # MTP support
    simple-mtpfs # MTP support
    hyprland-qtutils # Hyprland Qt support
    hyprland-qt-support # Hyprland Qt support
    libnotify # Notification library
    glib # C library
    kdePackages.qtdeclarative
    libinput # Input library
    alsa-lib
    alsa-utils # Audio utilities
    webkitgtk_6_0 # Webkit
    dxvk # DirectX to Vulkan translation layer
    doxygen # Documentation generator
    alsa-ucm-conf # ALSA UCM configuration
    sof-firmware # Sound Open Firmware
    qt5.qtdeclarative
    qt5.qtmultimedia
    kdePackages.qtmultimedia
    qt5.qtquickcontrols # Qt5 libraries
    xwayland # Xwayland support
    wayback-x11 # Xwayland support
    qt5.qtgraphicaleffects # Qt5 libraries
    qt5.qtwayland # Qt5 libraries
    git-credential-oauth # Git credential helper
    xdg-desktop-portal # Desktop utilities
    xdg-desktop-portal-wlr # Desktop utilities
    pkgs.kdePackages.xdg-desktop-portal-kde # Desktop utilities
    xdg-desktop-portal-gtk # Desktop utilities
    xdg-desktop-portal-hyprland # Desktop utilities
    xhost # Xorg utility
    hyprland-protocols # Hyprland protocols
    wlroots # Wayland compositor
    poppler # PDF library
    poppler-utils # PDF library
    winetricks # Wine utility
    wineWow64Packages.waylandFull # Wine utility

    ########### Utility / Quality of Life / Useful Commands

    hfst # HFS+ support
    hfsprogs # HFS+ support
    playerctl # Media controller
    swappy # Screenshot annotation tool
    traceroute # Network diagnostic
    xdg-utils # Desktop utilities
    grim # Screenshot tool
    ripgrep # Text searcher
    woeusb # Windows USB creator
    nix-du # Disk usage analyzer
    exiftool # EXIF metadata editor
    fd # Find utility
    glow # Markdown previewer
    slurp # Screen Region selector
    file # File type checker
    tree # Directory tree
    cifs-utils # CIFS utilities
    valgrind # Memory debugging
    testdisk # Data recovery
    nixfmt # Nix formatter
    zoxide # Directory jumper
    entr # Code runner
    jc # JSON parser
    jq # JSON parser
    bc # Calculator
    sipsak # SIP tester
    pjsip # SIP library
    fzf # Fuzzy File Finder
    protonup-ng # Proton updater
    nmap # Network scanner
    bash-completion # Terminal completion
    bat # Cat clone
    tesseract # Image OCR
    ocrmypdf # PDF OCR
    exfatprogs # Exfat utilities
    exfat # Exfat utilities
    dysk # Disk usage analyzer
    pastel # Color utility

    ########### Programs & Apps

    inputs.lucidadl.packages.${pkgs.stdenv.hostPlatform.system}.default
    z-library-desktop # Ebook downloader
    feishin # Navidrome client
    wf-recorder # Screen recorder
    whatsapp-electron # WhatsApp client
    prismlauncher # Minecraft client
    powertop # Power management
    gimp3 # Image editor
    localsend # File transfer app
    inkscape # Vector graphics editor
    calibre # Ebook manager
    inputs.zen-browser.packages."${systemSettings.system}".default # Browser
    qdirstat # Disk usage analyzer
    quickshell # Widget and bar application
    gparted # Partition manager
    telegram-desktop # Messaging app
    font-manager # Font viewer
    yazi # Terminal file manager
    muse-sounds-manager # Muse Sounds Manager
    geogebra # Math tool
    docker # Container manager
    steam # Game client
    vlc # Media player
    zed-editor # IDE
    obs-studio # Media creator / Streaming software
    mongosh # MongoDB shell
    rofi # App launcher
    obsidian # Note taking app
    cider-2 # Apple Music client
    godot
    libreoffice-qt-stable # Office suite
    qbittorrent # Torrent client
    zoom-us # Video conferencing
    postman # API client
    kcc # Kindle Comic Converter
    wireshark # Network protocol analyzer
    zotero # Reference manager
    drawio # Diagram editor
    discord-canary # Discord client
    musescore # Music notation software
    kdePackages.kdenlive # Video editor
    carla # Audio plugin host
    pdfsam-basic # PDF editor
    (pkgs.zathura.override {
      plugins = with pkgs.zathuraPkgs; [
        zathura_pdf_mupdf
        zathura_pdf_poppler
      ];
    }) # PDF viewer
  ];
}
