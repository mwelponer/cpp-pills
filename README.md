# C++ pills

Small, runnable C++ examples—each pill is a standalone program. The actual code lives under [`pills/`](pills/). Notes in [`docs/notes.md`](docs/notes.md).

## Build & Run (CLI)

From the repo root:

```bash
cmake -S . -B build
cmake --build build
./build/01_basics_hello
```

To build a single pill instead of everything, pass its target name (<topic_folder>_<source_name>, e.g., 03_arrays_arrays or 01_basics_headers):

```Bash
cmake --build build --target 01_basics_headers
```


## Build & Debug (e.g. VS Code)
Open any pill file and run the default build task (CMake: build active pill):

- Configures CMake and builds just the active pill (or its parent target for nested files—e.g., headers/log.cpp builds 01_basics_headers).
- Outputs the binary to build/<target> and updates the build/active-pill symlink to point to it.

Other available tasks:

- Build & Debug active pill — builds and launches build/active-pill under the debugger.
- CMake: build all pills — builds every target in the repo.
- Build C++ File — legacy single-file clang++ task; does not link multi-file pills (headers, references, classes, static).

## Adding a Pill
- Single-file pill: Drop a new .cpp directly into a topic folder (e.g., pills/01_basics/). CMake picks it up automatically via CONFIGURE_DEPENDS on the next build.
- Multi-file pill: Place the files in a subdirectory under a topic folder and register it with add_multifile_pill in the root CMakeLists.txt.





## Pills

### 01 Basics

- [hello.cpp](pills/01_basics/hello.cpp) — print to stdout
- [variables.cpp](pills/01_basics/variables.cpp) — declare and print a variable
- [functions.cpp](pills/01_basics/functions.cpp) — a function and its call
- [loops.cpp](pills/01_basics/loops.cpp) — `for` and `while`
- [headers](pills/01_basics/headers/headers.cpp) — a header plus a second `.cpp` (`01_basics_headers`)

### 02 Pointers

- [pointers.cpp](pills/02_pointers/pointers.cpp) — address-of, dereference, arithmetic. Notes: [Pointers](docs/notes.md#pointers)
- [references](pills/02_pointers/references/references.cpp) — pass by value vs reference, across two translation units (`02_pointers_references`). Notes: [References](docs/notes.md#references)

### 03 Arrays

- [arrays.cpp](pills/03_arrays/arrays.cpp) — stack arrays and `std::array`. Notes: [Arrays](docs/notes.md#arrays)
- [arrayToFunction.cpp](pills/03_arrays/arrayToFunction.cpp) — pass an array into a function
- [arrayFromFunction.cpp](pills/03_arrays/arrayFromFunction.cpp) — return a pointer to a static array
- [multidimensionalArrays.cpp](pills/03_arrays/multidimensionalArrays.cpp) — 2D and 3D arrays. Notes: [Multidimensional arrays](docs/notes.md#multidimensional-arrays)
- [dynamicArray.cpp](pills/03_arrays/dynamicArray.cpp) — `std::vector`. Notes: [Dynamic arrays](docs/notes.md#dynamic-arrays)

### 04 Classes

- [classes](pills/04_classes/classes/classes.cpp) — constructor, methods, and a separate `Something` translation unit (`04_classes_classes`). Notes: [Objects and classes](docs/notes.md#objects-and-classes)
- [structs.cpp](pills/04_classes/structs.cpp) — a struct with a method (`structs.h` sits beside it). Notes: [Classes vs. structs](docs/notes.md#classes-vs-structs)
- [instantiateObjects.cpp](pills/04_classes/instantiateObjects.cpp) — objects on the stack and the heap
- [thisOperator.cpp](pills/04_classes/thisOperator.cpp) — `this`. Notes: [The this keyword](docs/notes.md#the-this-keyword)
- [arrowOperator.cpp](pills/04_classes/arrowOperator.cpp) — `.` vs `->`. Notes: [The arrow operator](docs/notes.md#the-arrow-operator)
- [operatorOverloading.cpp](pills/04_classes/operatorOverloading.cpp). Notes: [Operator overloading](docs/notes.md#operator-overloading)
- [copyConstructor.cpp](pills/04_classes/copyConstructor.cpp). Notes: [The rule of five](docs/notes.md#the-rule-of-five-in-c)
- [implicitConversion.cpp](pills/04_classes/implicitConversion.cpp). Notes: [Implicit conversion](docs/notes.md#implicit-conversion)
- [interfaces.cpp](pills/04_classes/interfaces.cpp) — pure virtual functions. Notes: [Interfaces](docs/notes.md#interfaces-abstract-classes)
- [virtualFunctions.cpp](pills/04_classes/virtualFunctions.cpp). Notes: [Virtual functions](docs/notes.md#virtual-functions-for-overriding)
- [virtualDestructors.cpp](pills/04_classes/virtualDestructors.cpp). Notes: [Virtual destructors](docs/notes.md#virtual-destructors)
- [singleton.cpp](pills/04_classes/singleton.cpp). Notes: [Singleton](docs/notes.md#singleton)

### 05 Language

- [static](pills/05_language/static/main.cpp) — internal linkage across two `.cpp` files (`05_language_static`). Notes: [Static keyword](docs/notes.md#static-keyword)
- [staticInClasses.cpp](pills/05_language/staticInClasses.cpp) — static members
- [enum.cpp](pills/05_language/enum.cpp). Notes: [Enums](docs/notes.md#enums)
- [const.cpp](pills/05_language/const.cpp). Notes: [Const](docs/notes.md#const)
- [ternaryOperator.cpp](pills/05_language/ternaryOperator.cpp). Notes: [The ternary operator](docs/notes.md#the-ternary-operator)
- [strings.cpp](pills/05_language/strings.cpp) — C strings and `std::string`. Notes: [Strings](docs/notes.md#strings)
- [newKeyword.cpp](pills/05_language/newKeyword.cpp) — `new` and `delete`. Notes: [Memory management](docs/notes.md#memory-management)

### 06 Modern C++

- [smartPointers.cpp](pills/06_modern/smartPointers.cpp) — `unique_ptr`, `shared_ptr`, `weak_ptr`. Notes: [Smart pointers](docs/notes.md#smart-pointers)
- [templates.cpp](pills/06_modern/templates.cpp). Notes: [Templates](docs/notes.md#templates)
- [functionPointers.cpp](pills/06_modern/functionPointers.cpp). Notes: [Function pointers](docs/notes.md#function-pointers)
- [lambdas.cpp](pills/06_modern/lambdas.cpp). Notes: [Lambdas](docs/notes.md#lambdas)
- [sorting.cpp](pills/06_modern/sorting.cpp) — `std::sort`. Notes: [Sorting](docs/notes.md#sorting-with-stdsort)

### 07 Memory

- [typePunning.cpp](pills/07_memory/typePunning.cpp). Notes: [Type punning](docs/notes.md#type-punning)
- [union.cpp](pills/07_memory/union.cpp). Notes: [Union](docs/notes.md#union)
- [casting.cpp](pills/07_memory/casting.cpp) — `static_cast`, `dynamic_cast`, `reinterpret_cast`, `const_cast`. Notes: [Casting](docs/notes.md#casting-in-c)

### 08 Concurrency

- [threads.cpp](pills/08_concurrency/threads.cpp) — `std::thread`. Notes: [Threads](docs/notes.md#threads)


## Notes without a pill

These sections are write-ups only.

- [Static and dynamic libraries](docs/notes.md#static-and-dynamic-libraries)
- [Macros](docs/notes.md#macros)
- [Namespace](docs/notes.md#namespace)
- [lvalues and rvalues](docs/notes.md#lvalues-and-rvalues)
- [Logical operators](docs/notes.md#logical-operators)
- [Bitwise operators](docs/notes.md#bitwise-operators)
- [Standard input](docs/notes.md#standard-input)
- [Input file stream](docs/notes.md#input-file-stream)
- [Iterators](docs/notes.md#iterators), 
- [`<algorithm>`](docs/notes.md#the-algorithm-header), 
- [Containers](docs/notes.md#standard-containers) (`deque`, `stack`, `queue`, `set`, `map`, `priority_queue`, `list`, `tuple`, `pair`)
- [Custom data structures](docs/notes.md#custom-data-structures) (binary tree, trie, linked list).
