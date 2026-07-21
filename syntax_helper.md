# SYNTAX HELPER — C · C++ · Python
> `<Space>h` για να το ανοίξεις | `q` για να το κλείσεις
> `/keyword` για αναζήτηση μέσα στο αρχείο

---

## C

### Βασική Δομή
```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char *argv[]) {
    // κώδικας
    return 0;
}
```

### Τύποι Δεδομένων
```c
char c = 'A';              // 1 byte  (-128 to 127)
unsigned char uc = 255;    // 1 byte  (0 to 255)
short s = 32767;           // 2 bytes
int i = 42;                // 4 bytes
unsigned int ui = 42u;     // 4 bytes (μόνο θετικοί)
long l = 100000L;          // 4-8 bytes
long long ll = 100000LL;   // 8 bytes
float f = 3.14f;           // 4 bytes
double d = 3.14159;        // 8 bytes
_Bool b = 1;               // 0 ή 1 (C99+)

// Μέγεθος τύπου
sizeof(int)                // => 4
sizeof(arr) / sizeof(arr[0])  // Μέγεθος array
```

### Printf / Scanf Format Specifiers
```c
%d    // int
%u    // unsigned int
%ld   // long
%lld  // long long
%f    // float/double (printf)
%lf   // double (scanf)
%.2f  // 2 δεκαδικά
%e    // Scientific notation
%c    // char
%s    // string
%p    // pointer (διεύθυνση)
%x    // hex
%o    // octal
%%    // literal %
%5d   // πλάτος 5 χαρακτήρες
%-5d  // left-aligned
%05d  // zero-padded

printf("Name: %s, Age: %d\n", name, age);
scanf("%d %s", &num, str);  // &num για μεταβλητές, χωρίς & για arrays/strings
```

### Conditionals
```c
if (x > 0) {
    // ...
} else if (x == 0) {
    // ...
} else {
    // ...
}

// Ternary
int max = (a > b) ? a : b;

// Switch
switch (choice) {
    case 1:
        printf("Ένα\n");
        break;
    case 2:
    case 3:
        printf("Δύο ή Τρία\n");
        break;
    default:
        printf("Άλλο\n");
}
```

### Loops
```c
// For
for (int i = 0; i < n; i++) { }

// While
while (condition) { }

// Do-while (τρέχει τουλάχιστον 1 φορά)
do {
    // ...
} while (condition);

break;      // Έξοδος από loop
continue;   // Επόμενο iteration
```

### Συναρτήσεις
```c
// Δήλωση (prototype) — πριν τη main
int add(int a, int b);

// Ορισμός
int add(int a, int b) {
    return a + b;
}

// Void — δεν επιστρέφει τίποτα
void greet(const char *name) {
    printf("Hello %s\n", name);
}

// Static — ορατή μόνο στο αρχείο
static int helper(int x) { return x * 2; }
```

### Arrays
```c
int arr[5] = {1, 2, 3, 4, 5};
int zeros[100] = {0};             // Όλα μηδέν
int matrix[3][3] = {{1,2,3}, {4,5,6}, {7,8,9}};

arr[0] = 10;                      // Πρόσβαση
int len = sizeof(arr) / sizeof(arr[0]);  // Μέγεθος

// Πέρασμα σε function (πάντα ως pointer)
void printArr(int *arr, int size) {
    for (int i = 0; i < size; i++)
        printf("%d ", arr[i]);
}
```

### Strings (char arrays)
```c
char str1[] = "Hello";            // Αυτόματο μέγεθος (6 με \0)
char str2[50] = "World";
char str3[50];

strlen(str1);                      // Μήκος (χωρίς \0)
strcpy(str3, str1);                // Αντιγραφή
strncpy(str3, str1, 49);           // Ασφαλής αντιγραφή
strcat(str1, str2);                // Συνένωση (ΠΡΟΣΟΧΗ: χώρος!)
strncat(str3, str2, 49);           // Ασφαλής συνένωση
strcmp(str1, str2);                 // Σύγκριση (0 = ίδια)
strncmp(str1, str2, 3);            // Σύγκριση N χαρακτήρων
strchr(str1, 'l');                  // Βρες χαρακτήρα
strstr(str1, "llo");               // Βρες substring
sprintf(str3, "%s %s", str1, str2); // Format σε string
```

### Pointers ⚡
```c
int x = 42;
int *p = &x;          // p δείχνει στο x

*p = 100;              // Dereference: αλλάζει το x σε 100
printf("%p\n", p);     // Εκτύπωση διεύθυνσης
printf("%d\n", *p);    // Εκτύπωση τιμής (100)

// Null pointer
int *q = NULL;
if (q != NULL) { *q = 5; }

// Pointer σε array
int arr[] = {10, 20, 30};
int *pa = arr;          // arr ΗΔΗ είναι pointer στο πρώτο στοιχείο
pa[1];                  // => 20
*(pa + 2);              // => 30 (pointer arithmetic)

// Pointer σε pointer
int **pp = &p;
**pp = 200;             // Αλλάζει το x σε 200

// Pointer σε function
int (*func_ptr)(int, int) = &add;
int result = func_ptr(3, 4);   // => 7

// Const pointers
const int *p1 = &x;    // Δεν αλλάζει η τιμή (*p1 = 5 ❌)
int *const p2 = &x;    // Δεν αλλάζει η διεύθυνση (p2 = &y ❌)
const int *const p3 = &x;  // Τίποτα δεν αλλάζει
```

### Dynamic Memory (malloc/free)
```c
// Ένα στοιχείο
int *p = (int *)malloc(sizeof(int));
*p = 42;
free(p);
p = NULL;   // ΠΑΝΤΑ μετά από free

// Array
int *arr = (int *)malloc(n * sizeof(int));
if (arr == NULL) { /* αποτυχία */ }
for (int i = 0; i < n; i++) arr[i] = i;
free(arr);

// Calloc — αρχικοποιεί σε 0
int *arr2 = (int *)calloc(n, sizeof(int));

// Realloc — αλλαγή μεγέθους
arr = (int *)realloc(arr, 2 * n * sizeof(int));

// 2D array δυναμικά
int **mat = (int **)malloc(rows * sizeof(int *));
for (int i = 0; i < rows; i++)
    mat[i] = (int *)malloc(cols * sizeof(int));
// Free αντίστροφα
for (int i = 0; i < rows; i++) free(mat[i]);
free(mat);
```

### Structs
```c
struct Point {
    int x;
    int y;
};

struct Point p1 = {10, 20};
p1.x = 30;

// Typedef — πιο καθαρό
typedef struct {
    char name[50];
    int age;
} Person;

Person p = {"Nikos", 25};

// Pointer σε struct
Person *pp = &p;
pp->age = 26;           // arrow operator (αντί (*pp).age)

// Struct σε function
void printPerson(const Person *p) {
    printf("%s, %d\n", p->name, p->age);
}
```

### Enums & Typedef
```c
enum Color { RED, GREEN, BLUE };        // 0, 1, 2
enum Color c = GREEN;

enum Status { OK = 200, NOT_FOUND = 404, ERROR = 500 };

typedef unsigned long ulong;
typedef int (*MathFunc)(int, int);       // Function pointer type
```

### File I/O
```c
FILE *f = fopen("data.txt", "r");   // r, w, a, rb, wb
if (f == NULL) { perror("Error"); return 1; }

// Ανάγνωση
char line[256];
while (fgets(line, sizeof(line), f)) {
    printf("%s", line);
}

// Εγγραφή
FILE *out = fopen("out.txt", "w");
fprintf(out, "Value: %d\n", 42);

fclose(f);
fclose(out);

// Binary
fwrite(arr, sizeof(int), n, f);
fread(arr, sizeof(int), n, f);
```

### Preprocessor
```c
#define PI 3.14159
#define MAX(a, b) ((a) > (b) ? (a) : (b))
#define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))

#ifdef DEBUG
    printf("Debug mode\n");
#endif

#ifndef HEADER_H
#define HEADER_H
// header content
#endif
```

---

## C++

### Βασική Δομή
```cpp
#include <iostream>
#include <string>
#include <vector>
using namespace std;  // ή std::cout, std::string κλπ

int main() {
    cout << "Hello" << endl;
    return 0;
}
```

### Ό,τι έχει η C + Επιπλέον Τύποι
```cpp
bool flag = true;                  // true / false
string name = "Nikos";             // C++ string (όχι char[])
auto x = 42;                       // Αυτόματος τύπος (C++11)
```

### Input/Output
```cpp
cout << "Name: " << name << ", Age: " << age << endl;
cout << fixed << setprecision(2) << 3.14159 << endl;  // 3.14

cin >> x;                           // Ανάγνωση (μέχρι space)
getline(cin, str);                  // Ολόκληρη γραμμή

cerr << "Error!" << endl;           // Standard error
```

### Strings (std::string)
```cpp
string s = "Hello";
s.length();  s.size();              // Μήκος
s.empty();                          // Κενό;
s += " World";                      // Συνένωση
s.append(" !!!");                   // Συνένωση
s.substr(0, 5);                     // "Hello"
s.find("World");                    // Θέση (string::npos αν δεν βρει)
s.replace(0, 5, "Hi");             // Αντικατάσταση
s.insert(2, "XY");                  // Εισαγωγή
s.erase(2, 3);                      // Διαγραφή
s.compare("other");                 // 0 αν ίδια
s[0];                               // Πρόσβαση σε χαρακτήρα
s.c_str();                          // Μετατροπή σε C string
to_string(42);                      // int → string
stoi("42");                         // string → int
stof("3.14");                       // string → float
```

### References (αντί pointers)
```cpp
int x = 10;
int &ref = x;     // ref ΕΙΝΑΙ το x (alias)
ref = 20;          // x γίνεται 20

// Σε functions — αποφυγή copy
void modify(int &val) { val *= 2; }
modify(x);  // x γίνεται 40

// Const reference — read-only, χωρίς copy
void print(const string &s) { cout << s; }
```

### Pointers (ίδια με C + smart pointers)
```cpp
// Raw pointers — ίδια με C
int *p = new int(42);
delete p;

int *arr = new int[10];
delete[] arr;

// Smart Pointers (C++11) — ΠΡΟΤΙΜΗΣΕ ΑΥΤΑ
#include <memory>

// unique_ptr — ένας owner
unique_ptr<int> up = make_unique<int>(42);
cout << *up << endl;
// Αυτόματο delete, δεν γίνεται copy

// shared_ptr — πολλοί owners
shared_ptr<int> sp1 = make_shared<int>(42);
shared_ptr<int> sp2 = sp1;   // reference count = 2
// Delete όταν count = 0

// weak_ptr — δεν αυξάνει count
weak_ptr<int> wp = sp1;
if (auto locked = wp.lock()) { cout << *locked; }
```

### Vectors (δυναμικό array)
```cpp
#include <vector>

vector<int> v;
vector<int> v2(10, 0);            // 10 στοιχεία, όλα 0
vector<int> v3 = {1, 2, 3, 4, 5};

v.push_back(42);                   // Πρόσθεσε στο τέλος
v.pop_back();                      // Αφαίρεσε τελευταίο
v.size();                          // Μέγεθος
v.empty();                         // Κενό;
v[0];                              // Πρόσβαση (χωρίς bounds check)
v.at(0);                           // Πρόσβαση (με bounds check)
v.front();  v.back();              // Πρώτο / τελευταίο
v.clear();                         // Άδειασε
v.insert(v.begin() + 1, 99);      // Εισαγωγή στη θέση 1
v.erase(v.begin() + 1);           // Διαγραφή θέσης 1

// Iteration
for (int i = 0; i < v.size(); i++) { cout << v[i]; }
for (int x : v) { cout << x; }                       // Range-based
for (const auto &x : v) { cout << x; }               // Χωρίς copy
```

### Containers (STL)
```cpp
#include <map>
#include <unordered_map>
#include <set>
#include <queue>
#include <stack>

// Map (sorted by key)
map<string, int> m;
m["age"] = 25;
m.insert({"name_len", 5});
m.count("age");                    // 1 αν υπάρχει
m.erase("age");
for (auto &[key, val] : m) { cout << key << ": " << val; }

// Unordered map (hash — πιο γρήγορο)
unordered_map<string, int> um;

// Set (μοναδικά, sorted)
set<int> s = {3, 1, 4, 1};        // {1, 3, 4}
s.insert(2);
s.count(3);                        // 1 αν υπάρχει
s.erase(3);

// Queue (FIFO)
queue<int> q;
q.push(1); q.push(2);
q.front();                         // 1
q.pop();                           // Αφαιρεί το 1

// Stack (LIFO)
stack<int> st;
st.push(1); st.push(2);
st.top();                          // 2
st.pop();                          // Αφαιρεί το 2

// Priority Queue (max heap)
priority_queue<int> pq;
pq.push(3); pq.push(1); pq.push(4);
pq.top();                          // 4
// Min heap:
priority_queue<int, vector<int>, greater<int>> min_pq;
```

### Classes
```cpp
class Rectangle {
private:                           // Μόνο μέσα στην κλάση
    double width, height;

public:                            // Ορατά από παντού
    // Constructor
    Rectangle(double w, double h) : width(w), height(h) {}

    // Default constructor
    Rectangle() : width(0), height(0) {}

    // Destructor
    ~Rectangle() { /* cleanup */ }

    // Methods
    double area() const { return width * height; }       // const = δεν αλλάζει data
    double perimeter() const { return 2 * (width + height); }

    // Getters / Setters
    double getWidth() const { return width; }
    void setWidth(double w) { if (w > 0) width = w; }

    // Operator overloading
    bool operator==(const Rectangle &other) const {
        return width == other.width && height == other.height;
    }

    // Friend — πρόσβαση σε private
    friend ostream& operator<<(ostream &os, const Rectangle &r);
};

// Ορισμός friend εκτός κλάσης
ostream& operator<<(ostream &os, const Rectangle &r) {
    os << r.width << "x" << r.height;
    return os;
}

// Χρήση
Rectangle r(5, 3);
cout << r.area() << endl;
cout << r << endl;                 // 5x3
```

### Κληρονομικότητα (Inheritance)
```cpp
class Shape {
protected:
    string color;
public:
    Shape(string c) : color(c) {}
    virtual double area() const = 0;    // Pure virtual (abstract)
    virtual ~Shape() {}                  // Virtual destructor!
    string getColor() const { return color; }
};

class Circle : public Shape {
    double radius;
public:
    Circle(double r, string c) : Shape(c), radius(r) {}
    double area() const override { return 3.14159 * radius * radius; }
};

class Square : public Shape {
    double side;
public:
    Square(double s, string c) : Shape(c), side(s) {}
    double area() const override { return side * side; }
};

// Polymorphism
Shape *s = new Circle(5, "red");
cout << s->area() << endl;        // Καλεί Circle::area()
delete s;

// Με smart pointers (καλύτερα)
unique_ptr<Shape> s2 = make_unique<Square>(4, "blue");
```

### Templates
```cpp
// Function template
template <typename T>
T maximum(T a, T b) {
    return (a > b) ? a : b;
}
maximum(3, 5);                     // int
maximum(3.14, 2.71);              // double

// Class template
template <typename T>
class Stack {
    vector<T> data;
public:
    void push(const T &val) { data.push_back(val); }
    T pop() { T val = data.back(); data.pop_back(); return val; }
    bool empty() const { return data.empty(); }
};
Stack<int> intStack;
Stack<string> strStack;
```

### Exceptions
```cpp
try {
    if (denominator == 0)
        throw runtime_error("Division by zero!");
    result = numerator / denominator;
} catch (const runtime_error &e) {
    cerr << "Error: " << e.what() << endl;
} catch (const exception &e) {
    cerr << "Generic: " << e.what() << endl;
} catch (...) {
    cerr << "Unknown error" << endl;
}
```

### Lambda Functions (C++11)
```cpp
auto add = [](int a, int b) { return a + b; };
cout << add(3, 4) << endl;

// Capture μεταβλητών
int x = 10;
auto f1 = [x]() { return x; };           // By value (copy)
auto f2 = [&x]() { x++; };               // By reference
auto f3 = [=]() { return x; };           // Όλα by value
auto f4 = [&]() { x++; };                // Όλα by reference

// Σε STL algorithms
vector<int> v = {3, 1, 4, 1, 5};
sort(v.begin(), v.end());                             // Αύξουσα
sort(v.begin(), v.end(), greater<int>());             // Φθίνουσα
sort(v.begin(), v.end(), [](int a, int b) { return a > b; });

// Χρήσιμα algorithms
#include <algorithm>
auto it = find(v.begin(), v.end(), 4);    // Βρες στοιχείο
int cnt = count(v.begin(), v.end(), 1);   // Μέτρα εμφανίσεις
bool exists = any_of(v.begin(), v.end(), [](int x) { return x > 4; });
```

### File I/O (C++ style)
```cpp
#include <fstream>

// Εγγραφή
ofstream out("data.txt");
out << "Hello " << 42 << endl;
out.close();

// Ανάγνωση
ifstream in("data.txt");
string line;
while (getline(in, line)) {
    cout << line << endl;
}
in.close();

// Check αν άνοιξε
if (!in.is_open()) { cerr << "Failed!" << endl; }
```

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
