# Assembly Projects

A collection of 32-bit x86 assembly language projects and experiments developed using MASM and the Irvine32 library.

The repository currently includes a modular Student Budget Management console application. Its assembly source is separated into modules for login, expense handling, budget operations, file persistence, and the main menu.

## Student Budget Management

A menu-driven console program for recording expenses and tracking a student's budget.

### Features

- Login flow with predefined user accounts.
- Username and password validation with limited attempts.
- Add named expenses with positive-amount validation.
- Display recorded expenses.
- Set and view the total budget.
- Calculate total expenses and remaining budget.
- Reset budget and expense data.
- Save application data to a file and load it on startup.

### Source modules

| File | Responsibility |
|---|---|
| main.asm | Main menu and coordination of modules. |
| login.asm | Login procedure and credential checks. |
| expense.asm | Adding and displaying expense records. |
| budget.asm | Viewing, setting, and resetting budget values. |
| filehandling.asm | Saving and loading application data. |
| budget.txt | Data file used by the application. |

## Tools and Requirements

- 32-bit x86 Assembly
- MASM (Microsoft Macro Assembler)
- Irvine32 library
- Visual Studio with a compatible MASM toolchain

Irvine32 is an external dependency and is not included in this repository. Configure its include and library paths in your development environment before building.

## Getting Started

1. Clone or download this repository.
2. Open StudentBudgetManagement.slnx in a compatible Visual Studio installation.
3. Confirm that MASM build customization is installed and Irvine32 paths are configured.
4. Build the project for the supported 32-bit target.
5. Run it from the configured Visual Studio environment.

## Repository Structure

~~~text
Assembly_Projects/
├── StudentBudgetManagement.slnx
└── StudentBudgetManagement/
    ├── StudentBudgetManagement.vcxproj
    ├── main.asm
    ├── login.asm
    ├── expense.asm
    ├── budget.asm
    ├── filehandling.asm
    └── budget.txt
~~~

## Concepts Practiced

- Registers and memory operands.
- Procedures and modular assembly design.
- Conditional jumps and loops.
- Stack-based parameter passing.
- Arrays and strings.
- Console input/output through Irvine32.
- File creation, reading, writing, and closing.

## Notes

This is an educational project. The repository also contains Visual Studio-generated files and build output. Do not use the sample login credentials or this program to store real credentials or financial information.

## Author

Muhammad Usman — https://github.com/maan-hacker

---

Learning low-level programming one procedure at a time.
