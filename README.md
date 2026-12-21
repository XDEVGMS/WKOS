![](https://i.imgur.com/waxVImv.png)

WebKeyOS - Sistema operativo de escritorio web para plataformas de baja potencin.
Ej: Raspberry Pi 4B, Raspberry Pi Zero W, Orange Pi, tiny VPS en lightsail o ramnode, testeado en Debian Linux) y Portables USB Key's

Hecho con ❤️ por el equipo de XDEV Team, Nayeli, Kenai y ZKS.

-Kernel v3.1.9 LTS (Stable)

-Web UI v4.1.5

-LauncherOTA v2.1

![](https://i.imgur.com/waxVImv.png)

-WKOSServ Subservicios

-WKOSApps Aplicaciones web

-WKOSGames juegos web

-WKOSLng

-WKOSBg video Login

![](https://i.imgur.com/waxVImv.png)


Linux (armv6 / v7, arm64 and amd64)

*(e.g. Raspberry Pi 4B, Raspberry Pi Zero W, Orange Pi, tiny VPS on lightsail or ramnode, only tested with Debian based Linux)*

Install the latest version of Raspberry Pi OS / Armbian / Debian on an SD card / boot drive and boot it up. After setup and initialization is done, connect to it via SSH or use the Terminal App on your desktop to enter the following command

Install WKOS from the Terminal for General

```bash
wget -O install_wkos.sh https://raw.githubusercontent.com/XDEVGMS/WKOS/refs/heads/main/Install/install_wkos.sh && bash install_wkos.sh
```

Install WKOS from the Terminal for Orange Pi

```bash
wget -O install_wkos_orpi.sh https://raw.githubusercontent.com/XDEVGMS/WKOS/refs/heads/main/Install/install_wkos_orpi.sh && bash install_wkos_orpi.sh
```

Update Launcher WKOS from the Terminal for General

```bash
wget -O install_wkos_orpi.sh https://raw.githubusercontent.com/XDEVGMS/WKOS/refs/heads/main/Install/install_wkos_orpi.sh && bash install_wkos_orpi.sh
```

Uninstall WKOS from the terminal

```bash
wget -O uninstall_wkos.sh https://raw.githubusercontent.com/XDEVGMS/WKOS/refs/heads/main/Install/uninstall_wkos.sh && bash uninstall_wkos.sh
```

![](https://i.imgur.com/waxVImv.png)


## Kernel Tensor 3.0.5 features / Ver. 3.X.X LTS

Items marked **[New]** were added recently.

| Area | Features |
|---|---|
| **Desktop** | Web desktop with floating windows, searchable launcher and quick settings<br>Light and dark themes<br>Touch friendly mobile interface that can be added to your home screen<br>**[New]** Guided Setup for new installations: server name, disks, users and file sharing |
| **Storage and File Sharing** | Local disks (ext4, NTFS, exFAT, FAT32) and remote file systems (WebDAV, SMB, SFTP, FTP, S3)<br>File servers: WebDAV, SFTP, FTP, TFTP, Syncthing and a basic HTTP directory server for legacy devices<br>Share by link, with signed in users, with a group or with particular people<br>Software RAID with mdadm on Linux, per user storage quotas, version history and trash<br>**[New]** Redesigned File Manager<br>**[New]** Built-in SMB server (experimental): Windows and macOS file sharing with no Samba install, including Previous Versions and Time Machine<br>**[New]** Read / write access list for each drive, and a *Shared with me* drive<br>**[New]** Drive: a file-first cloud drive workspace, for those who do not need a desktop<br>**[New]** Sync Server for nightly phone photo backup |
| **Office, PDF and Mail** | **[New]** Docs, Sheets and Slides: save to Word, Excel and PowerPoint files, open the older Office and OpenDocument formats and export PDF<br>**[New]** PDF viewer and PDF Editor<br>**[New]** Mail: IMAP / SMTP client with Google and Microsoft sign-in, undo and scheduled sending, labels and snooze<br>**[New]** Calendar with CalDAV sync, Reminders, Chatspace and MeetRoom video meetings<br>Notes and Web Builder |
| **Media** | Musicify, Movie, Photo and Camera<br>WKCast turns a TV, projector or spare tablet into a receiver<br>**[New]** Codec-aware video playback with HLS, embedded subtitles and scrub-bar previews in Movie<br>Audio Studio and FFmpeg Factory<br>**[New]** Cine Studio and Pixel Studio (with a RAW editor) |
| **AI** | **[New]** AI Chat for any OpenAI or Anthropic compatible model, local or cloud<br>**[New]** AGI Forge turns a plain description into a script<br>**[New]** Model pricing, quota and usage tracking for admins |
| **Makers and Developers** | **[New]** 3D Modeler, 3D Viewer and Gerber Viewer<br>**[New]** Code Studio and GitApp (no `git` install needed)<br>AGI: server side JavaScript (ECMA5) scripting with libraries for files, databases, images, archives, HTTP, SQLite, Git, mail and AI<br>WebApps in HTML and JavaScript, serverless endpoints and scheduled tasks<br>Terminal and SQLite Admin<br>Subservices (binaries behind a reverse proxy) still work but are **deprecated**; use a WebApp or a Container App for new projects |
| **Containers and Cluster** | **[New]** Manage Docker containers, images and compose stacks<br>**[New]** Container Apps: publish any web server on the WebKeyOS port for users to pin to their desktop<br>**[New]** Cluster: join several WebKeyOS servers into one, with a shared and replicated `cluster:/` drive and jobs that run on the best node)) |
| **Networking and Security** | mDNS and SSDP discovery, UPnP port forwarding, Wi-Fi management (wpa_supplicant or nmcli) and realtime network statistics<br>Static web server with a personal homepage for each user<br>Users and permission groups, OAuth, LDAP, auto login tokens<br>IP white / blacklist, exponential login timeout, HTTPS with your own certificate |

## Minimum requirements

| | |
|---|---|
| Minimum | 512 MB memory and 1.5 GB storage (e.g. Raspberry Pi Zero W) |
| Recommended | 4 GB memory or more (e.g. Raspberry Pi 4 / 5 or an x86 mini PC) |
| Operating system | Debian based Linux (Debian, Ubuntu, Raspberry Pi OS, Armbian), Windows or macOS. Some hardware features are Linux only |
| Optional | ffmpeg (media transcoding), mdadm (RAID), nmcli or wpa_supplicant (Wi-Fi), Docker (containers) |
| Client | Any modern browser on a computer, tablet or phone |


## Start the WebKeyOS Platform

### Supported Startup Parameters

The following startup parameters are supported Tensor (v3.0.5). Run `./webkeyos -h` for the list of your build.

<details>
<summary>Show all startup parameters</summary>

```
  -allow_autologin
      Allow RESTFUL login redirection that allow machines like billboards to login to the system on boot (default true)
  -allow_iot
      Deprecated and ignored: IoT support has been removed
  -allow_mdns
      Enable MDNS service. Allow device to be scanned by nearby WKOS Hosts (default true)
  -allow_pkg_install
      Allow the system to install package using Advanced Package Tool (aka apt or apt-get) (default true)
  -allow_ssdp
      Enable SSDP service, disable this if you do not want your device to be scanned by Windows's Network Neighborhood Page (default true)
  -allow_upnp
      Enable uPNP service, recommended for host under NAT router
  -wkcast_turn
      Enable the built-in WKCast TURN relay so WebRTC screen share works over the Internet / behind NAT (default true)
  -wkcast_turn_port int
      Listening port (UDP and TCP) for the built-in WKCast TURN relay (default 3478)
  -wkcast_turn_publicip string
      Public IP or hostname advertised by the WKCast TURN relay. Leave empty to auto-detect the outbound interface address (set this when the host is behind NAT)
  -wkcast_turn_tls
      Also serve TURN-over-TLS (TURNS) so screen share traverses restrictive firewalls that only allow outbound TLS. Uses the system TLS certificate (-cert/-key); a no-op when no certificate can be loaded (default true)
  -wkcast_turn_tls_port int
      Listening TCP port for the WKCast TURN-over-TLS (TURNS) relay. Set to 443 to share the standard HTTPS port for maximum firewall traversal (default 5349)
  -beta_scan
      Allow compatibility to WKOS Online Clusters
  -bufffile_size int
      Maxmium buffer file size (in MB) for buffer required file system abstractions (default 25)
  -buffpool_size int
      Maxmium buffer pool size (in MB) for buffer required file system abstractions (default 1024)
  -cert string
      TLS certificate file (.crt) (default "localhost.crt")
  -console
      Enable the debugging console.
  -dir_list
      Enable directory listing (default true)
  -disable_cluster
      Disable the cluster features (joining, the cluster:/ drive, cluster jobs and their settings pages)
  -disable_http
      Disable HTTP server, require tls=true
  -disable_ip_resolver
      Disable IP resolving if the system is running under reverse proxy environment
  -disable_subservice
      Disable subservices completely
  -enable_buffpool
      Enable buffer pool for buffer required file system abstractions (default true)
  -enable_docker
      Enable Docker container/compose management if Docker is detected on host (default true)
  -enable_hwman
      Enable hardware management functions in system (default true)
  -enable_pwman
      Enable power management of the host system (default true)
  -force_mac string
      Force MAC address to be used for discovery services. If not set, it will use the first NIC
  -gzip
      Enable gzip compress on file server (default true)
  -homepage
      Enable user homepage. Accessible via /www/{username}/ (default true)
  -host string
      Listening host for HTTP server
  -hostname string
      Default name for this host (default "My WKOS")
  -iobuf int
      Amount of buffer memory for IO operations (default 1024)
  -key string
      TLS key file (.key) (default "localhost.key")
  -log_format string
      Console log output format: text or json (default "text")
  -logging
      Enable logging to file for debug purpose (default true)
  -max_upload_size int
      Maxmium upload size in MB. Must not exceed the available ram on your system (default 8192)
  -ntt int
      Nightly tasks execution time. Default 3 = 3 am in the morning (default 3)
  -port int
      Listening port for HTTP server (default 8080)
  -public_reg
      Enable public register interface for account creation
  -root string
      User root directories (default "./files/")
  -session_key string
      Session key, must be 16, 24 or 32 bytes long (AES-128, AES-192 or AES-256). Leave empty for auto generated.
  -skip_mdadm_reload
      Skip mdadm reload config during startup, might result in werid RAID device ID in some Linux distro
  -smb_capture string
      Write a debug capture and trace log of the SMB server to this folder. Holds file names, for an admin only
  -storage_config string
      File location of the storage config file (default "./system/storage.json")
  -tls
      Enable TLS on HTTP serving (HTTPS Mode)
  -tls_port int
      Listening port for HTTPS server (default 8443)
  -tmp string
      Temporary storage, can be access via tmp:/. A tmp/ folder will be created in this path. Recommend fast storage devices like SSD (default "./")
  -tmp_time int
      Time before tmp file will be deleted in seconds. Default 86400 seconds = 24 hours (default 86400)
  -upload_async
      Enable file upload buffering to run in async mode (Faster upload, require RAM >= 8GB)
  -upload_buf int
      Upload buffer memory in MB. Any file larger than this size will be buffered to disk (slower). (default 25)
  -uuid string
      System UUID for clustering and distributed computing. Only need to config once for first time startup. Leave empty for auto generation.
  -version
      Show system build version
  -wlan_interface_name string
      The default wireless interface for connecting to an AP (default "wlan0")
  -wpa_supplicant_config string
      Path for the wpa_supplicant config (default "/etc/wpa_supplicant/wpa_supplicant.conf")
```

</details>

Example

```
//Starting WKOS online with standard web port
./webkeyos -port 80

//Use https instead of http
./webkeyos -tls=true -tls_port 443 -key mykey.key -cert mycert.crt -disable_http=true

//Start both HTTPS and HTTP server on two different port
./webkeyos -port 80 -tls=true -key mykey.key -cert mycert.crt -tls_port 443

//Change max upload size to 25MB
./webkeyos -max_upload_size 25
```

### WebKeyOS LauncherOTA

Launcher is required for performing OTA updates in webkeyos so you don't need to ssh into your host every time you need to update WebKeyOS. You can install it via the installation script or install it manually. See more in the following repository. 

```
//Example link download LauncherOTA
https://github.com/XDEVGMS/WKOS/releases/download/main/launcherOTA_linux_
```
### Storage Configuration

Visit System Settings > Disk & Storage > System Storage Pools, click **Add drive** and follow the on screen steps.

- Name: Name of the drive in WebKeyOS (e.g. Movie Storage)
- Drive ID: Unique, ASCII only and without spaces. Files on the drive are found at `id:/` (e.g. `movie:/`)
- Protocol / file system: The disk format of a local disk, or SMB, WebDAV, FTP, SFTP or S3 for a remote one
- Path or server address: The mounting path of a local disk **in the host OS**, or the address of the remote server. Examples
  - Local disk (ntfs / ext4 etc): /media/storage1
  - WebDAV: https://example.com/webdav/storage
  - FTP / SFTP: 192.168.1.220:2022
  - SMB: 192.168.0.110/MyShare
    (Where "MyShare" is one of the shares inside File Explorer if you visit \\\\192.168.0.110\)
- Username and password: Your account on the remote server (network drives only)
- Folder layout
  - One shared folder: everyone who can use the drive sees the same files
  - A folder for each user: each user only sees their own folder
- Read only drive: Nobody can change files on this drive

Local disks can also be mounted by WebKeyOS (mount device, mount point and mount at startup). Leave these out if you already mount the disk with /etc/fstab. A disk required by the WebKeyOS -root option cannot be auto mounted.

Who can use a drive is set by its access list: a level for each permission group, plus a default access level for everyone else.

### File Servers

If you want to share files from WebKeyOS, there are many ways you can do it. 

- Share: Right click a file in File Manager and click Share. Files shared with you appear under *Shared with me*.
- User Accounts: Create user account for a user who want to access your file and limit the scope of file access with permission groups and drive access lists
- Network File Servers: Create a single shared user in a permission group with limited access settings and enable network file server in System Settings > Networks & Connections > File Servers > SMB / WebDAV / SFTP / FTP. Follow the on-screen guide to setup the access mode.
- Legacy Browser Server: Share files to legacy devices via basic HTTP and Basic Auth. You can enable it in System Settings > Networks & Connections > File Servers > Directory Server. You can login with your current WebKeyOS user credentials.


