# CHEATSHEET — Neovim · Git · Linux
> `<Space>kn` για να το ανοίξεις | `q` για να το κλείσεις

---

## NEOVIM

### Modes
| Key | Mode |
|-----|------|
| `i` | Insert (πριν τον cursor) |
| `a` | Insert (μετά τον cursor) |
| `I` | Insert (αρχή γραμμής) |
| `A` | Insert (τέλος γραμμής) |
| `o` | Νέα γραμμή κάτω + Insert |
| `O` | Νέα γραμμή πάνω + Insert |
| `v` | Visual mode |
| `V` | Visual Line |
| `Ctrl+v` | Visual Block |
| `R` | Replace mode |
| `Esc` / `Ctrl+[` | Normal mode |

### Navigation
| Key | Action |
|-----|--------|
| `h j k l` | ← ↓ ↑ → |
| `w` | Επόμενη λέξη (αρχή) |
| `b` | Προηγούμενη λέξη (αρχή) |
| `e` | Τέλος λέξης |
| `0` | Αρχή γραμμής |
| `^` | Πρώτος non-blank χαρακτήρας |
| `$` | Τέλος γραμμής |
| `gg` | Αρχή αρχείου |
| `G` | Τέλος αρχείου |
| `{number}G` | Πήγαινε στη γραμμή {number} |
| `{` / `}` | Προηγούμενη / επόμενη παράγραφος |
| `%` | Αντίστοιχο bracket |
| `Ctrl+d` | Μισή σελίδα κάτω |
| `Ctrl+u` | Μισή σελίδα πάνω |
| `Ctrl+f` | Ολόκληρη σελίδα κάτω |
| `Ctrl+b` | Ολόκληρη σελίδα πάνω |
| `zz` | Κέντραρε τον cursor |
| `zt` | Cursor στην κορυφή |
| `zb` | Cursor στο κάτω μέρος |
| `H` / `M` / `L` | Cursor πάνω / μέση / κάτω οθόνης |

### Search & Find
| Key | Action |
|-----|--------|
| `/pattern` | Αναζήτηση προς τα κάτω |
| `?pattern` | Αναζήτηση προς τα πάνω |
| `n` / `N` | Επόμενο / προηγούμενο match |
| `*` | Αναζήτηση λέξη κάτω από cursor (εμπρός) |
| `#` | Αναζήτηση λέξη κάτω από cursor (πίσω) |
| `f{char}` | Πήγαινε στον χαρακτήρα (γραμμή) |
| `F{char}` | Πήγαινε στον χαρακτήρα (πίσω) |
| `t{char}` | Πήγαινε πριν τον χαρακτήρα |
| `;` / `,` | Επανάληψη f/t εμπρός / πίσω |

### Edit — Operators
| Key | Action |
|-----|--------|
| `d` | Delete (+ motion) |
| `dd` | Delete γραμμή |
| `D` | Delete μέχρι τέλος γραμμής |
| `c` | Change (delete + insert) |
| `cc` | Change ολόκληρη γραμμή |
| `C` | Change μέχρι τέλος γραμμής |
| `y` | Yank (copy) |
| `yy` | Yank γραμμή |
| `Y` | Yank γραμμή |
| `p` | Paste μετά |
| `P` | Paste πριν |
| `x` | Διαγραφή χαρακτήρα |
| `r{char}` | Αντικατάσταση χαρακτήρα |
| `~` | Toggle κεφαλαίο/μικρό |
| `J` | Ένωση γραμμής με την επόμενη |
| `.` | Επανάληψη τελευταίας ενέργειας |
| `u` | Undo |
| `Ctrl+r` | Redo |

### Text Objects (μετά από d/c/y/v)
| Key | Target |
|-----|--------|
| `iw` / `aw` | inner / a word |
| `i"` / `a"` | μέσα σε " / μαζί με " |
| `i'` / `a'` | μέσα σε ' / μαζί με ' |
| `i)` / `a)` | μέσα σε () / μαζί με () |
| `i]` / `a]` | μέσα σε [] / μαζί με [] |
| `i}` / `a}` | μέσα σε {} / μαζί με {} |
| `it` / `at` | μέσα σε HTML tag / μαζί με tag |
| `ip` / `ap` | inner / a paragraph |
| `is` / `as` | inner / a sentence |

### Windows & Tabs
| Key | Action |
|-----|--------|
| `:sp` | Horizontal split |
| `:vsp` | Vertical split |
| `Ctrl+w h/j/k/l` | Μετακίνηση μεταξύ windows |
| `Ctrl+w =` | Ίσο μέγεθος σε όλα |
| `Ctrl+w _` | Maximize ύψος |
| `Ctrl+w \|` | Maximize πλάτος |
| `Ctrl+w q` | Κλείσιμο window |
| `Ctrl+w o` | Κλείσε τα υπόλοιπα |
| `:tabnew` | Νέο tab |
| `gt` / `gT` | Επόμενο / προηγούμενο tab |

### Buffers
| Key | Action |
|-----|--------|
| `:e file` | Άνοιξε αρχείο |
| `:bn` / `:bp` | Επόμενο / προηγούμενο buffer |
| `:bd` | Κλείσε buffer |
| `:ls` | Λίστα buffers |
| `:b {name}` | Πήγαινε σε buffer |

### Macros & Registers
| Key | Action |
|-----|--------|
| `q{letter}` | Ξεκίνα εγγραφή macro |
| `q` | Σταμάτα εγγραφή |
| `@{letter}` | Εκτέλεσε macro |
| `@@` | Επανάληψη τελευταίου macro |
| `"{letter}y` | Yank σε register |
| `"{letter}p` | Paste από register |
| `"+y` | Yank στο system clipboard |
| `"+p` | Paste από system clipboard |

### Marks
| Key | Action |
|-----|--------|
| `m{letter}` | Θέσε mark |
| `'{letter}` | Πήγαινε στη γραμμή του mark |
| `` `{letter} `` | Πήγαινε στην ακριβή θέση |
| `:marks` | Δες όλα τα marks |

### Command Mode Essentials
| Command | Action |
|---------|--------|
| `:w` | Save |
| `:q` | Quit |
| `:wq` / `ZZ` | Save & quit |
| `:q!` / `ZQ` | Quit χωρίς save |
| `:wa` | Save all |
| `:qa` | Quit all |
| `:%s/old/new/g` | Find & replace (όλο το αρχείο) |
| `:%s/old/new/gc` | Find & replace με confirm |
| `:noh` | Καθάρισε search highlight |
| `:set nu` | Αριθμοί γραμμών |
| `:set rnu` | Relative αριθμοί |
| `:term` | Άνοιξε terminal |
| `:!cmd` | Τρέξε external command |
| `:r !cmd` | Insert output εντολής |
| `:%!cmd` | Φίλτραρε buffer μέσω cmd |

### Folding
| Key | Action |
|-----|--------|
| `za` | Toggle fold |
| `zo` / `zc` | Open / close fold |
| `zR` / `zM` | Open / close all folds |

---

## GIT

### Setup & Config
```
git config --global user.name "Name"
git config --global user.email "email"
git config --global core.editor "nvim"
git config --list
```

### Βασικές Εντολές
```
git init                          # Αρχικοποίηση repo
git clone <url>                   # Κλωνοποίηση repo
git status                        # Κατάσταση αρχείων
git add <file>                    # Stage αρχείο
git add .                         # Stage όλα
git commit -m "msg"               # Commit
git commit -am "msg"              # Add tracked + commit
git commit --amend                # Τροποποίηση τελευταίου commit
```

### Branches
```
git branch                        # Λίστα branches
git branch <name>                 # Δημιουργία branch
git checkout <branch>             # Αλλαγή branch
git checkout -b <branch>          # Δημιουργία + αλλαγή
git switch <branch>               # Αλλαγή (νέο syntax)
git switch -c <branch>            # Δημιουργία + αλλαγή (νέο)
git branch -d <branch>            # Διαγραφή branch (merged)
git branch -D <branch>            # Διαγραφή branch (force)
git merge <branch>                # Merge branch στο current
git rebase <branch>               # Rebase πάνω σε branch
git rebase -i HEAD~N              # Interactive rebase (N commits)
```

### Remote
```
git remote -v                     # Δες remotes
git remote add origin <url>       # Πρόσθεσε remote
git push origin <branch>          # Push σε remote
git push -u origin <branch>       # Push + set upstream
git pull                          # Fetch + merge
git fetch                         # Fetch χωρίς merge
git push --force-with-lease       # Safe force push
```

### History & Diff
```
git log                           # Ιστορικό commits
git log --oneline                 # Compact log
git log --oneline --graph --all   # Γράφημα branches
git diff                          # Unstaged αλλαγές
git diff --staged                 # Staged αλλαγές
git diff branch1..branch2         # Diff μεταξύ branches
git show <commit>                 # Δες commit details
git blame <file>                  # Ποιος έγραψε κάθε γραμμή
```

### Undo & Fix
```
git restore <file>                # Undo unstaged αλλαγές
git restore --staged <file>       # Unstage αρχείο
git reset HEAD~1                  # Undo τελευταίο commit (keep changes)
git reset --hard HEAD~1           # Undo τελευταίο commit (delete changes)
git revert <commit>               # Αντίστροφο commit (safe)
git clean -fd                     # Διαγραφή untracked αρχείων
```

### Stash
```
git stash                         # Αποθήκευση αλλαγών
git stash pop                     # Επαναφορά + διαγραφή stash
git stash list                    # Λίστα stashes
git stash apply                   # Επαναφορά χωρίς διαγραφή
git stash drop                    # Διαγραφή stash
git stash show -p                 # Δες τι έχει μέσα
```

### Tags
```
git tag v1.0                      # Lightweight tag
git tag -a v1.0 -m "msg"         # Annotated tag
git push origin --tags            # Push tags
git tag -d v1.0                   # Διαγραφή tag
```

### Cherry-pick & Bisect
```
git cherry-pick <commit>          # Εφάρμοσε commit σε τρέχον branch
git bisect start                  # Βρες buggy commit
git bisect good <commit>          # Σημείωσε καλό
git bisect bad <commit>           # Σημείωσε κακό
git bisect reset                  # Τέλος bisect
```

---

## LINUX

### Πλοήγηση & Αρχεία
```
pwd                               # Τρέχον directory
ls                                # Λίστα αρχείων
ls -la                            # Λεπτομερής λίστα + hidden
ls -lh                            # Human-readable μεγέθη
cd <dir>                          # Αλλαγή directory
cd ..                             # Πίσω ένα επίπεδο
cd ~                              # Home directory
cd -                              # Προηγούμενο directory
mkdir <dir>                       # Δημιουργία φακέλου
mkdir -p a/b/c                    # Δημιουργία nested φακέλων
touch <file>                      # Δημιουργία αρχείου
cp <src> <dst>                    # Αντιγραφή
cp -r <dir> <dst>                 # Αντιγραφή φακέλου
mv <src> <dst>                    # Μετακίνηση / μετονομασία
rm <file>                         # Διαγραφή αρχείου
rm -rf <dir>                      # Διαγραφή φακέλου (force)
ln -s <target> <link>             # Symbolic link
```

### Ανάγνωση Αρχείων
```
cat <file>                        # Εμφάνιση αρχείου
less <file>                       # Scrollable ανάγνωση
head -n 20 <file>                 # Πρώτες 20 γραμμές
tail -n 20 <file>                 # Τελευταίες 20 γραμμές
tail -f <file>                    # Follow (live logs)
wc -l <file>                      # Μέτρα γραμμές
```

### Αναζήτηση
```
find . -name "*.txt"              # Βρες αρχεία με pattern
find . -type d -name "src"        # Βρες φακέλους
find . -mtime -1                  # Αρχεία τελευταίας μέρας
find . -size +100M                # Αρχεία > 100MB
grep "pattern" <file>             # Αναζήτηση μέσα σε αρχείο
grep -r "pattern" <dir>           # Recursive αναζήτηση
grep -rn "pattern" .              # + αριθμοί γραμμών
grep -ri "pattern" .              # Case-insensitive
which <cmd>                       # Θέση εντολής
locate <file>                     # Γρήγορη αναζήτηση (db)
```

### Permissions
```
chmod 755 <file>                  # rwxr-xr-x
chmod +x <file>                   # Πρόσθεσε execute
chmod -R 644 <dir>                # Recursive
chown user:group <file>           # Αλλαγή owner
```

### Processes
```
ps aux                            # Όλα τα processes
ps aux | grep <name>              # Φιλτράρισμα
top / htop                        # Live processes
kill <pid>                        # Τερματισμός process
kill -9 <pid>                     # Force kill
killall <name>                    # Kill by name
jobs                              # Background jobs
fg / bg                           # Foreground / background
Ctrl+Z                            # Suspend process
<cmd> &                           # Τρέξε στο background
nohup <cmd> &                     # Τρέξε και μετά το logout
```

### Disk & Memory
```
df -h                             # Disk usage
du -sh <dir>                      # Μέγεθος φακέλου
du -sh * | sort -h                # Μέγεθος ανά item (sorted)
free -h                           # RAM usage
```

### Δίκτυο
```
ping <host>                       # Test σύνδεσης
curl <url>                        # HTTP request
wget <url>                        # Download αρχείου
ss -tulnp                         # Ανοιχτά ports
ip addr                           # IP addresses
ssh user@host                     # SSH σύνδεση
scp file user@host:/path          # Αντιγραφή μέσω SSH
rsync -avz src/ dst/              # Sync αρχείων
```

### Pipes & Redirection
```
cmd > file                        # Output σε αρχείο (overwrite)
cmd >> file                       # Output σε αρχείο (append)
cmd 2>&1                          # Stderr σε stdout
cmd1 | cmd2                       # Pipe output
cmd | tee file                    # Output + αρχείο
cmd | sort                        # Ταξινόμηση
cmd | uniq                        # Αφαίρεση duplicates
cmd | xargs <cmd>                 # Χρήση output ως arguments
```

### Archives & Compression
```
tar -czf archive.tar.gz <dir>     # Δημιουργία .tar.gz
tar -xzf archive.tar.gz           # Εξαγωγή .tar.gz
tar -xjf archive.tar.bz2          # Εξαγωγή .tar.bz2
zip -r archive.zip <dir>          # Δημιουργία zip
unzip archive.zip                 # Εξαγωγή zip
```

### System
```
uname -a                          # System info
whoami                            # Τρέχον user
hostname                          # Hostname
uptime                            # Χρόνος λειτουργίας
date                              # Ημερομηνία / ώρα
history                           # Ιστορικό εντολών
alias ll='ls -la'                 # Δημιουργία alias
sudo !!                           # Τρέξε ξανά με sudo
Ctrl+r                            # Αναζήτηση στο history
```

### Package Management (apt)
```
sudo apt update                   # Ενημέρωση λίστας
sudo apt upgrade                  # Αναβάθμιση πακέτων
sudo apt install <pkg>            # Εγκατάσταση
sudo apt remove <pkg>             # Αφαίρεση
sudo apt autoremove               # Καθαρισμός
apt search <pkg>                  # Αναζήτηση πακέτου
```

### Systemd Services
```
systemctl status <service>        # Κατάσταση service
systemctl start <service>         # Εκκίνηση
systemctl stop <service>          # Σταμάτημα
systemctl restart <service>       # Επανεκκίνηση
systemctl enable <service>        # Αυτόματη εκκίνηση
systemctl disable <service>       # Απενεργοποίηση
journalctl -u <service> -f        # Live logs service
```
