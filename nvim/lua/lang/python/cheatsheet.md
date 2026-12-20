# Python cheatsheet
> `q` closes · `/word` searches · `<Space>r` run · `<Space>R` run with arguments · `<Space>b` build or check · `<Space>h` this sheet

## In this config

| What | How |
| :- | :- |
| LSP | basedpyright (completion, hover, go to definition) and ruff (lint) |
| Format on save | ruff: sort imports, then format |
| Interpreter | the nearest `.venv` above the file, otherwise `python3` |
| Check `<Space>b` | `python -m py_compile` |
| Run `<Space>r` | `python -u file.py` in the terminal on the right |
| Type checking | off by default; turn it on per project with a `pyrightconfig.json`: `{"typeCheckingMode": "standard"}` |

Snippets (type the prefix, pick it from the menu, `Tab` jumps to the next field):
`main`, `ifmain`, `shebang`, `def`, `cls`, `dc`, `args`, `open`, `lines`, `try`, `np`, `pd`, `plt`, `timer`, `enum`, `zip`, `path`, `csv`, `json`, `run`, `log`, `pdb`

---
## PYTHON

### Βασική Δομή
```python
#!/usr/bin/env python3

def main():
    print("Hello World")

if __name__ == "__main__":
    main()
```

### Τύποι Δεδομένων
```python
x = 42                  # int (απεριόριστο μέγεθος!)
y = 3.14                # float
z = 2 + 3j              # complex
name = "Nikos"          # str
flag = True             # bool
nothing = None          # NoneType

type(x)                 # <class 'int'>
isinstance(x, int)      # True

# Μετατροπές
int("42")       str(42)       float("3.14")
bool(0)  # False     bool(1)  # True
list("abc")  # ['a', 'b', 'c']
```

### Strings
```python
s = "Hello World"
s = 'Hello World'
s = """Multi
line string"""
s = f"Name: {name}, Age: {age}"    # f-string (ΠΡΟΤΙΜΗΣΕ)

# Methods
s.upper()    s.lower()    s.title()    s.strip()
s.split()    s.split(",")
" ".join(["a", "b", "c"])           # "a b c"
s.replace("old", "new")
s.startswith("He")   s.endswith("ld")
s.find("World")                     # 6 (-1 αν δεν βρει)
s.count("l")                        # 3
s.isdigit()  s.isalpha()  s.isalnum()

# Slicing
s[0]         # 'H'
s[-1]        # 'd'
s[0:5]       # 'Hello'
s[6:]        # 'World'
s[::-1]      # Αντιστροφή

# Formatting
f"{3.14159:.2f}"                    # '3.14'
f"{42:05d}"                         # '00042'
f"{name:>20}"                       # Right-aligned
f"{name:<20}"                       # Left-aligned
```

### Lists
```python
lst = [1, 2, 3, 4, 5]
lst = list(range(10))               # [0, 1, ..., 9]

lst.append(6)                       # Πρόσθεσε στο τέλος
lst.insert(0, 99)                   # Εισαγωγή στη θέση 0
lst.extend([7, 8])                  # Πρόσθεσε πολλά
lst.pop()                           # Αφαίρεσε τελευταίο
lst.pop(0)                          # Αφαίρεσε πρώτο
lst.remove(3)                       # Αφαίρεσε τιμή (πρώτο match)
lst.sort()                          # Ταξινόμηση in-place
lst.sort(reverse=True)              # Φθίνουσα
sorted(lst)                         # Νέα sorted λίστα
lst.reverse()                       # Αντιστροφή
lst.index(3)                        # Θέση στοιχείου
lst.count(3)                        # Πόσες φορές
len(lst)                            # Μήκος
3 in lst                            # True/False

# Slicing
lst[1:4]     lst[::2]     lst[::-1]

# List comprehension
squares = [x**2 for x in range(10)]
evens = [x for x in range(20) if x % 2 == 0]
matrix = [[0]*cols for _ in range(rows)]

# Unpacking
a, b, c = [1, 2, 3]
first, *rest = [1, 2, 3, 4]        # first=1, rest=[2,3,4]
```

### Dictionaries
```python
d = {"name": "Nikos", "age": 25}
d = dict(name="Nikos", age=25)

d["name"]                           # "Nikos" (KeyError αν δεν υπάρχει)
d.get("name", "default")            # "Nikos" (default αν δεν υπάρχει)
d["email"] = "n@mail.com"           # Πρόσθεσε/Άλλαξε
del d["age"]                        # Διαγραφή
d.pop("age", None)                  # Διαγραφή (safe)

d.keys()     d.values()     d.items()
"name" in d                         # True
len(d)

for key, val in d.items():
    print(f"{key}: {val}")

# Dict comprehension
squares = {x: x**2 for x in range(5)}

# Merge (Python 3.9+)
merged = d1 | d2
```

### Tuples & Sets
```python
# Tuple (αμετάβλητο)
t = (1, 2, 3)
t = 1, 2, 3                        # Χωρίς παρενθέσεις
a, b, c = t                        # Unpacking
t[0]                                # Πρόσβαση
# ΔΕΝ αλλάζει: t[0] = 99 ❌

# Set (μοναδικά, χωρίς σειρά)
s = {1, 2, 3, 3}                   # {1, 2, 3}
s = set([1, 2, 2, 3])

s.add(4)          s.remove(3)      # KeyError αν δεν υπάρχει
s.discard(3)                        # Χωρίς error
s.union(s2)        s | s2
s.intersection(s2) s & s2
s.difference(s2)   s - s2
```

### Conditionals
```python
if x > 0:
    print("Θετικό")
elif x == 0:
    print("Μηδέν")
else:
    print("Αρνητικό")

# One-liner
result = "θετικό" if x > 0 else "αρνητικό"

# Walrus operator (Python 3.8+)
if (n := len(data)) > 10:
    print(f"Πολλά: {n}")

# Match (Python 3.10+)
match command:
    case "quit":
        exit()
    case "hello":
        print("Hi!")
    case _:
        print("Unknown")
```

### Loops
```python
for i in range(10):                 # 0 to 9
for i in range(2, 10):             # 2 to 9
for i in range(0, 10, 2):          # 0, 2, 4, 6, 8

for item in lst:
    print(item)

for i, item in enumerate(lst):     # Index + τιμή
    print(f"{i}: {item}")

for a, b in zip(lst1, lst2):       # Παράλληλο loop
    print(a, b)

while condition:
    # ...
    break       # Έξοδος
    continue    # Επόμενο

# Else σε loop (τρέχει αν ΔΕΝ έγινε break)
for x in lst:
    if x == target:
        break
else:
    print("Δεν βρέθηκε")
```

### Συναρτήσεις
```python
def greet(name, greeting="Hello"):
    """Docstring: περιγραφή."""
    return f"{greeting}, {name}!"

# Κλήση
greet("Nikos")                      # "Hello, Nikos!"
greet("Nikos", greeting="Hi")       # "Hi, Nikos!"

# *args — μεταβλητός αριθμός arguments
def total(*nums):
    return sum(nums)
total(1, 2, 3)                      # 6

# **kwargs — keyword arguments
def info(**kwargs):
    for k, v in kwargs.items():
        print(f"{k}: {v}")
info(name="Nikos", age=25)

# Type hints (documentation, δεν επιβάλλεται)
def add(a: int, b: int) -> int:
    return a + b

# Lambda
square = lambda x: x ** 2
sorted(lst, key=lambda x: x["age"])
```

### Classes
```python
class Animal:
    # Class variable (κοινό για όλα τα instances)
    kingdom = "Animalia"

    def __init__(self, name, sound):
        # Instance variables
        self.name = name           # Public
        self._sound = sound        # Private (convention)

    def speak(self):
        return f"{self.name}: {self._sound}!"

    def __str__(self):             # print() / str()
        return f"Animal({self.name})"

    def __repr__(self):            # Debug representation
        return f"Animal('{self.name}', '{self._sound}')"

    def __eq__(self, other):       # Σύγκριση ==
        return self.name == other.name

    @property                      # Getter
    def sound(self):
        return self._sound

    @sound.setter                  # Setter
    def sound(self, value):
        self._sound = value

    @staticmethod                  # Χωρίς self
    def is_animal():
        return True

    @classmethod                   # Πρόσβαση σε class vars
    def get_kingdom(cls):
        return cls.kingdom

# Κληρονομικότητα
class Dog(Animal):
    def __init__(self, name, breed):
        super().__init__(name, "Woof")
        self.breed = breed

    def speak(self):               # Override
        return f"{self.name} ({self.breed}): {self._sound}!"

# Χρήση
dog = Dog("Rex", "Labrador")
print(dog.speak())                 # "Rex (Labrador): Woof!"
print(isinstance(dog, Animal))     # True
```

### Error Handling
```python
try:
    result = 10 / 0
except ZeroDivisionError as e:
    print(f"Error: {e}")
except (TypeError, ValueError) as e:
    print(f"Type/Value error: {e}")
except Exception as e:
    print(f"Generic: {e}")
else:
    print("Χωρίς error!")          # Τρέχει αν δεν υπήρξε error
finally:
    print("Τρέχει ΠΑΝΤΑ")

# Raise
raise ValueError("Λάθος τιμή!")

# Custom Exception
class MyError(Exception):
    pass
```

### File I/O
```python
# Ανάγνωση
with open("file.txt", "r") as f:
    content = f.read()             # Όλο το αρχείο
    # ή
    lines = f.readlines()          # Λίστα γραμμών
    # ή
    for line in f:                 # Γραμμή-γραμμή (memory efficient)
        print(line.strip())

# Εγγραφή
with open("file.txt", "w") as f:  # w = overwrite, a = append
    f.write("Hello\n")
    f.writelines(["line1\n", "line2\n"])

# JSON
import json
with open("data.json", "r") as f:
    data = json.load(f)
with open("data.json", "w") as f:
    json.dump(data, f, indent=2)

# CSV
import csv
with open("data.csv", "r") as f:
    reader = csv.DictReader(f)
    for row in reader:
        print(row["name"])
```

### Χρήσιμα Built-in
```python
len()    type()    isinstance()    id()
range()  enumerate()  zip()
map(func, iterable)
filter(func, iterable)
any(iterable)   all(iterable)
min()  max()  sum()  abs()  round()
sorted(lst, key=..., reverse=True)
reversed()

# Comprehensions
[x for x in range(10)]            # List
{x for x in range(10)}            # Set
{x: x**2 for x in range(10)}     # Dict
(x for x in range(10))            # Generator
```

### Modules
```python
import os
import sys
from pathlib import Path
from collections import defaultdict, Counter, deque
from itertools import chain, product, permutations
from functools import lru_cache, reduce
from typing import List, Dict, Optional, Tuple

# Χρήσιμα os/sys
os.path.exists("file.txt")
os.listdir(".")
os.makedirs("a/b/c", exist_ok=True)
sys.argv                           # Command line arguments
Path("dir/file.txt").stem          # "file"
Path("dir/file.txt").suffix        # ".txt"
```

### Decorators
```python
def timer(func):
    import time
    def wrapper(*args, **kwargs):
        start = time.time()
        result = func(*args, **kwargs)
        print(f"{func.__name__}: {time.time() - start:.2f}s")
        return result
    return wrapper

@timer
def slow_function():
    import time
    time.sleep(1)

# Με functools (σωστό)
from functools import wraps
def my_decorator(func):
    @wraps(func)
    def wrapper(*args, **kwargs):
        print("Before")
        result = func(*args, **kwargs)
        print("After")
        return result
    return wrapper
```

---

## QUICK REFERENCE

### Compile & Run
```bash
# C
gcc main.c -o main -Wall -Wextra && ./main
gcc -g main.c -o main              # Με debug symbols

# C++
g++ -std=c++17 main.cpp -o main && ./main
g++ -std=c++20 main.cpp -o main    # C++20

# Python
python3 script.py
python3 -m venv env && source env/bin/activate
pip install package
pip freeze > requirements.txt
pip install -r requirements.txt
```

### Common Patterns
```
# Swap (C/C++)          # Swap (Python)
int tmp = a;            a, b = b, a
a = b;
b = tmp;

# Min/Max (C)           # Min/Max (Python)
(a < b) ? a : b         min(a, b)
(a > b) ? a : b         max(a, b)

# Array length (C)      # List length (Python)
sizeof(a)/sizeof(a[0])  len(lst)
```
