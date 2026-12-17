.intel_syntax noprefix

.section __TEXT,__text,regular,pure_instructions
.globl _main
.extern _printf

_main:
    push rbp
    mov rbp, rsp
    sub rsp, 16

    # Exercise arithmetic, comparisons, conditional branches, and addressing.
    mov eax, 7
    imul eax, 6
    cmp eax, 42
    jne failure

    lea rdi, [rip + success_message]
    xor eax, eax
    call _printf
    xor eax, eax
    leave
    ret

failure:
    lea rdi, [rip + failure_message]
    xor eax, eax
    call _printf
    mov eax, 1
    leave
    ret

.section __TEXT,__cstring,cstring_literals
success_message:
    .asciz "Assembly test passed: 7 * 6 = 42\\n"
failure_message:
    .asciz "Assembly test failed\\n"
