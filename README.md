# 🇧🇩 Bhasha (ভাষা) - The Programming Language

Welcome to **Bhasha**, a custom-built programming language compiler developed using **Lex (Flex)** and **Yacc (Bison)**. This language allows you to write programs using a syntax heavily inspired by Bengali terminology!

Bhasha is designed for educational purposes, helping programmers understand the inner workings of compilers and interpreters while having fun coding with localized keywords.

---

## 🌟 Unique Features
- **Bengali-Inspired Keywords**: Use words like `jodi` (if), `ghuro` (loop), `kaj` (function), and `dekhao` (print).
- **Built-in Math Library**: Standard arithmetic, trigonometry (`sin`, `cos`, `tan`), logarithms (`log`, `ln`), exponential functions (`pow`), and a new `random(min, max)` generator!
- **Control Flow**: Complete control flow with `if/else`, `switch/case`, `while` loop, and custom `for` loop (`ghuro`).
- **Memory Management**: Variables are declared intuitively and stored in an internal memory array accessible globally.

---

## ⚙️ Architecture & Flow Diagram

The Bhasha compiler uses Lex to tokenize the input and Yacc to parse and interpret the syntax tree on the fly. 

```mermaid
flowchart TD
    A([Source Code - input.txt]) --> B[Lexical Analyzer - Flex]
    B -->|Tokens: IF, WHILE, NUM...| C[Syntax Analyzer & Interpreter - Bison]
    C -->|Grammar Rules Matched| D{Action Executed}
    D -->|Evaluate Expression| E[Math/Logic Operations]
    D -->|Store/Retrieve| F[(Internal Variable Store)]
    D -->|Print| G[/Console Output/]
    E --> C
    F --> C
```

---

## 🔄 Program Lifecycle (State Diagram)

When a Bhasha program runs, it follows a structured lifecycle from variable initialization to termination.

```mermaid
stateDiagram-v2
    [*] --> Initialization: Parser Starts (shuru_kaj)
    Initialization --> Parsing
    
    state Parsing {
        [*] --> ReadToken
        ReadToken --> VariableDeclaration: 'var :'
        ReadToken --> Execution: Expressions/Control Flow
        ReadToken --> FunctionCall: 'dak'
        VariableDeclaration --> StoreMemory
        Execution --> MathCalculation
        MathCalculation --> UpdateMemory
        UpdateMemory --> ReadToken
        StoreMemory --> ReadToken
    }
    
    Parsing --> Termination: End of File ('<==')
    Termination --> [*]
```

---

## 📖 Syntax Guide & Examples

### Program Structure
Every Bhasha program must start with `shuru_kaj :` and the main block is enclosed in `==>` and `<==`.

```text
shuru_kaj :
==>
   !! Your code goes here !!
<==
```

### Variables and Data Types
Declare variables using `var : type name`.
```text
var : int a #
var : string name #
name = "Bhasha" #
a = 15 #
```

### Arithmetic Operations
Use Bengali keywords for arithmetic!
- `jog` (+)
- `biyog` (-)
- `gun` (*)
- `vag` (/)
- `mod` (%)

```text
var : int c = a jog 5 #
var : int rand_num = random(1, 100) #
var : int absolute_val = abs(0 biyog 50) #
```

### Conditions (jodi / othoba_jodi / nahole)
```text
jodi [a > 10]
{
    dekhao("Greater than 10") #
}
othoba_jodi [a == 10]
{
    dekhao("Exactly 10") #
}
nahole
{
    dekhao("Less than 10") #
}
```

### Loops (ghuro / jotokhon)
```text
!! For loop !!
var : int i #
ghuro [i = 1 : i <= 5 : i++]
{
    dekhao("Iteration: " @i) #
}

!! While loop !!
var : int j = 0 #
jotokhon [j < 5]
{
    j++ #
}
```

---

## 🚀 How to Build and Run

To compile and execute a Bhasha program, you need `flex`, `bison`, and `gcc` installed on your machine.

1. **Clean & Build**:
   Use the provided `Makefile` to generate the compiler executable.
   ```bash
   make
   ```
   *(Or run manually:)*
   ```bash
   bison -d 2007001.y
   flex 2007001.l
   gcc -o bhasha lex.yy.c 2007001.tab.c
   ```

2. **Run**:
   Write your program in `input.txt` and execute the compiler. The results will be stored in `output.txt` or printed to the console.
   ```bash
   ./bhasha.exe
   ```

---
**Enjoy coding in Bhasha! 🇧🇩**
