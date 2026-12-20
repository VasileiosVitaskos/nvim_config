# C cheatsheet
> `q` closes · `/word` searches · `<Space>r` run · `<Space>R` run with arguments · `<Space>b` build or check · `<Space>h` this sheet

## In this config

| What | How |
| :- | :- |
| LSP: autocomplete, go to definition, errors | clangd, with clang-tidy checks |
| Format on save | clang-format (a `.clang-format` file in the project sets the style) |
| Extra linter | cppcheck, when it is installed |
| Build `<Space>b` | `gcc -std=c17 -Wall -Wextra -Wpedantic -g -O0 -fsanitize=address,undefined` |
| Run `<Space>r` | build, then run in the terminal on the right |
| Project flags | `compile_commands.json` (`bear -- make`, or CMake with `-DCMAKE_EXPORT_COMPILE_COMMANDS=ON`) or `compile_flags.txt`, one flag per line |
| Switch .c / .h | `<Space>lo` |

Snippets (type the prefix, pick it from the menu, `Tab` jumps to the next field):
`main`, `mainargs`, `inc`, `incl`, `incs`, `guard`, `for`, `forr`, `while`, `do`, `if`, `ife`, `sw`, `st`, `en`, `fn`, `mal`, `cal`, `real`, `fopen`, `readlines`, `pf`, `pe`, `len`, `minmax`, `cmp`, `qsort`, `dbg`, `timer`, `arena`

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
