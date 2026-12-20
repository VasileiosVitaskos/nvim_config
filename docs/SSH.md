# SSH guide

From zero to `git push` and remote servers. Works the same on Pop!_OS, Ubuntu and WSL.

```text
 your machine                                 the other side
 ┌──────────────────────┐                     ┌──────────────────────┐
 │ ~/.ssh/id_ed25519     │  private key: stays │                      │
 │ ~/.ssh/id_ed25519.pub │ ──── copy ────────> │ ~/.ssh/authorized_keys│  (server)
 │                       │ ──── paste ───────> │ GitHub > Settings >   │  (GitHub)
 └──────────────────────┘                     │ SSH keys              │
                                              └──────────────────────┘
```

The private key never leaves your machine. You only ever copy the `.pub` file.

## 1. Make a key (once per machine)

```bash
ssh-keygen -t ed25519 -C "your.name@company.com"
```

Press Enter for the default path. Choose a passphrase: if the laptop is lost, the key is still
locked. You get two files: `~/.ssh/id_ed25519` (private) and `~/.ssh/id_ed25519.pub` (public).

Permissions must be strict, or SSH refuses the key:

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

## 2. Type the passphrase once per session

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
ssh-add -l                      # lists the keys the agent holds
```

On Pop!_OS the desktop keyring usually does this for you. On WSL, add these lines to
`~/.bashrc` so the agent starts with each terminal:

```bash
if [ -z "$SSH_AUTH_SOCK" ]; then
  eval "$(ssh-agent -s)" >/dev/null
  ssh-add -q ~/.ssh/id_ed25519 2>/dev/null
fi
```

## 3. GitHub

```bash
cat ~/.ssh/id_ed25519.pub       # copy the whole line
```

GitHub > Settings > SSH and GPG keys > New SSH key > paste. Then test:

```bash
ssh -T git@github.com
# Hi <user>! You've successfully authenticated, but GitHub does not provide shell access.
```

Clone with the SSH address (`git@github.com:owner/repo.git`), not the https one. An existing
clone can switch:

```bash
git remote -v
git remote set-url origin git@github.com:owner/repo.git
```

## 4. A server

```bash
ssh-copy-id user@server.example.com          # copies your .pub into the server's authorized_keys
ssh user@server.example.com                  # now without password
```

No `ssh-copy-id`? Do it by hand:

```bash
cat ~/.ssh/id_ed25519.pub | ssh user@server 'mkdir -p ~/.ssh && chmod 700 ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys'
```

## 5. ~/.ssh/config: short names for long commands

```sshconfig
Host *
    AddKeysToAgent yes
    ServerAliveInterval 60
    ServerAliveCountMax 3

Host github.com
    User git
    IdentityFile ~/.ssh/id_ed25519

Host work
    HostName server.example.com
    User vitasko
    Port 22
    IdentityFile ~/.ssh/id_ed25519

Host cluster
    HostName login.cluster.example.edu
    User vitasko
    ProxyJump work
```

Now `ssh work`, `scp file work:/tmp/`, `rsync -av dir/ cluster:dir/` all work. `ProxyJump`
goes through `work` first, for machines you can reach only from inside a network.

```bash
chmod 600 ~/.ssh/config
```

## 6. Two GitHub accounts on one machine (personal and work)

```bash
ssh-keygen -t ed25519 -C "work" -f ~/.ssh/id_ed25519_work
```

```sshconfig
Host github-work
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_work
    IdentitiesOnly yes
```

Clone work repos as `git@github-work:company/repo.git`.

## 7. Moving files

| Command | What |
| :- | :- |
| `scp file work:/tmp/` | copy a file to the server |
| `scp work:/var/log/app.log .` | copy a file from the server |
| `scp -r dir work:~/` | copy a folder |
| `rsync -avP dir/ work:dir/` | sync a folder, shows progress, resumes, sends only what changed |
| `rsync -avP --delete dir/ work:dir/` | exact mirror (careful: deletes extra files on the other side) |
| `sftp work` | interactive: `ls`, `get`, `put`, `cd` |

## 8. Tunnels

| Command | What |
| :- | :- |
| `ssh -L 8888:localhost:8888 work` | a Jupyter on the server opens on your laptop at `localhost:8888` |
| `ssh -L 5433:db.internal:5432 work` | a database inside the network, reachable at `localhost:5433` |
| `ssh -R 9000:localhost:3000 work` | the server reaches your local port 3000 at its port 9000 |
| `ssh -D 1080 work` | SOCKS proxy: point the browser at `localhost:1080` |
| `ssh -N -f -L ...` | tunnel only, in the background |

## 9. Long jobs on a server

A closed laptop kills the SSH session and everything started in it. Use `tmux`:

```bash
ssh work
tmux new -s run          # start a session
./long_job.sh            # start the work
# Ctrl-b then d          # detach: the job keeps running
tmux attach -t run       # later, from anywhere
```

`nohup ./long_job.sh > out.log 2>&1 &` does the same without tmux.

## 10. WSL notes

* WSL and Windows have separate `~/.ssh` folders. Make the key inside WSL; Windows apps
  (VS Code on Windows, Git Bash) use `C:\Users\<you>\.ssh`.
* Do not keep keys under `/mnt/c/...`: Windows files show permissions as 777 and SSH refuses them.
* To use one key in both, copy it from WSL to Windows, not the other way around.

## 11. When it does not work

```bash
ssh -v work              # shows every step; -vvv for more
```

| Message | Usual cause |
| :- | :- |
| `Permission denied (publickey)` | wrong key, `.pub` not on the server, or bad permissions on `~/.ssh` |
| `UNPROTECTED PRIVATE KEY FILE` | `chmod 600 ~/.ssh/id_ed25519` |
| `REMOTE HOST IDENTIFICATION HAS CHANGED` | the server was reinstalled, or something is in between. Ask the admin first, then `ssh-keygen -R host` |
| `Connection timed out` | firewall, VPN needed, wrong host or port |
| `Connection refused` | no SSH server running on that port |
| hangs after login | `ServerAliveInterval 60` in `~/.ssh/config` |

On the server side, `sudo journalctl -u ssh -f` (or `/var/log/auth.log`) shows why a login was refused.
