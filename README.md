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

XRDP is installed by default for Plasma X11 remote login on TCP 3389. Set
`-e workstation_enable_rdp=false` to skip it. To install your optional assets,
see [examples/config](examples/config/) and pass
`-e "workstation_config_dir=$HOME/workstation-profile"`. The source path is
on the Ansible controller. Ghostty config is installed with the shared palette.
Set `workstation_enable_ghostty=true` to install the same third-party Debian
package used by the original workstation playbook.

Both profiles include OpenVPN, L2TP/IPsec, and WireGuard client tools.
Set `workstation_enable_l2tp=false` or `workstation_enable_wireguard_tools=false`
to skip the corresponding packages.
Import VPN profiles locally after deployment.

Use `-e workstation_desktop=true` for the desktop profile, which adds KRDC
and a 60-second XRDP disconnected-session timeout. The default VM profile
retains disconnected sessions indefinitely. KRDC can also be enabled separately with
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

XRDP listens on TCP 3389 for both profiles. The previous KRdp server is removed.
Log out of the local console before connecting via XRDP as the same user.
Automatic console logout is not configured.

### Manual session reset

Run `sudo /opt/scripts/logout-all-sessions` over SSH to terminate all sessions
of your SSH account, including the console, XRDP and SSH itself. An administrator
can target another account by passing its username as the sole argument.
This forcibly closes applications and can lose unsaved work. The script only
runs when explicitly invoked.
