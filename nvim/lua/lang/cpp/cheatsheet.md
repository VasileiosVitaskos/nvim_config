# C++ cheatsheet
> `q` closes · `/word` searches · `<Space>r` run · `<Space>R` run with arguments · `<Space>b` build or check · `<Space>h` this sheet

## In this config

| What | How |
| :- | :- |
| LSP | clangd, with clang-tidy checks |
| Format on save | clang-format |
| Extra linter | cppcheck, when it is installed |
| Build `<Space>b` | `g++ -std=c++23 -Wall -Wextra -Wpedantic -g -O0 -fsanitize=address,undefined` |
| Run `<Space>r` | build, then run in the terminal on the right |
| Project flags | `compile_commands.json` or `compile_flags.txt` (for example `-std=c++23`) |

Snippets (type the prefix, pick it from the menu, `Tab` jumps to the next field):
`main`, `mainargs`, `incs`, `cout`, `cerr`, `print`, `vec`, `forr`, `for`, `if`, `cls`, `st`, `uptr`, `sptr`, `lam`, `sort`, `sortby`, `sum`, `umap`, `tpl`, `ns`, `readlines`, `timer`, `pybind`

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
