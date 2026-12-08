# Debian workstation

Ansible role and local playbook for Debian 13 with KDE Plasma, Fish, and Vim.
The role applies the shared left panel, clock, browser launcher, accent color,
and terminal palette. Plasma uses its packaged wallpaper by default. Settings
are visible after signing out and back in. The playbook does not reboot the VM.

## Work VM

Run from the checkout as the account that will use the desktop.

```sh
sudo apt update
sudo apt install ansible acl
ansible-playbook -i localhost, -K workstation.yml
```

Add `-e workstation_enable_rdp=true` to install and start xrdp for Plasma X11,
or omit that option for the standard desktop. To install your optional assets,
see [examples/config](examples/config/) and pass
`-e "workstation_config_dir=$HOME/workstation-profile"`. The source path is
on the Ansible controller. Ghostty config is installed with the shared palette.
Set `workstation_enable_ghostty=true` to install the same third-party Debian
package used by the original workstation playbook.

Plasma NetworkManager includes OpenVPN and native WireGuard support. Set
`workstation_enable_l2tp=true` for L2TP/IPsec support or
`workstation_enable_wireguard_tools=true` for the WireGuard CLI.
Import VPN profiles locally after deployment.

For a full desktop with the KRDC client, xrdp server, OpenVPN, L2TP/IPsec,
and WireGuard command-line tools, use `-e workstation_desktop=true`.
The desktop flag defaults to false. KRDC can also be enabled separately with
`-e workstation_enable_rdp_client=true`.

LocalSend is installed by default from its official Debian release on amd64
and arm64. Set `workstation_enable_localsend=false` to skip it.

Midnight Commander (`mc`) is installed with a charcoal and purple 256-color
skin matching the workstation terminal palette.

## Homelab controller

Add this repo as a Git role in your current Ansible role requirements, pin its
version to a commit or tag, and set its installed role name to `workstation`.
Apply the role from the existing home playbook and pass
`workstation_user` if the desktop account differs from the SSH account.
Keep the home profile in the private homelab checkout and point
`workstation_config_dir` at its absolute path on the controller.

The role manages desktop configuration only. Manage SSH credentials, Git identity,
work account enrollment, and organization-specific software separately. Use
`workstation_extra_packages` for additional Debian packages.

### Remote desktop

With `workstation_desktop=true`, two RDP servers are installed:

- KRdp on TCP 3389 shares the existing Plasma Wayland console.
- XRDP on TCP 3390 starts a separate Plasma X11 session when the console is logged out.

After deployment, sign in locally to Plasma Wayland, open System Settings →
Remote Desktop, add an RDP username and password, enable autostart on login,
and enable the server. KRdp stores its credentials in the user's wallet;
this step is performed in the graphical session. Automatic console login
is not enabled. KRdp cannot provide access before the local user signs in.

For a VM with XRDP only, use `workstation_enable_rdp=true` and leave
`workstation_desktop=false`; XRDP listens on TCP 3389. To test console
sharing on a VM, use the desktop flag. Avoid starting an XRDP session while
the same user has an open console session. Locking the screen does not log out.
