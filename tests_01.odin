/*
Leetcode 1791. Find Center of Star Graph

There is an undirected star graph consisting of n nodes labeled from 1 to n. 
A star graph is a graph where there is one center node and exactly n - 1 edges 
that connect the center node with every other node.

You are given a 2D integer array edges where each edges[i] = [ui, vi] indicates 
that there is an edge between the nodes ui and vi. Return the center of the 
given star graph.

Example 01:
    Input: edges = [[1,2],[2,3],[4,2]]
    Output: 2

Example 02:
    Input: edges = [[1,2],[5,1],[1,3],[1,4]]
    Output: 1
*/

package test

import "core:fmt"
import "core:slice"
print :: fmt.println

main :: proc() {
    print(find_center_01({{1,2},{2,3},{4,2}}))
    print(find_center_01({{1,2},{5,1},{1,3},{1,4}}))
    
    // OUTPUT:
    // 2
    // 1
}


// simple, 'first way I thought of' solution
// Average Time in Debug Build:      170 ns
// Average Time in Optimized Build:   24 ns
find_center_00 :: proc(l: [][]int) -> int {
    first_slice := l[0]
    res := 0
    
    outer: for val in first_slice {
        for i in 0 ..< len(l) {
            if slice.contains(l[i], val) {
                if i == len(l) - 1 { 
                    res = val
                    break outer 
                }
            } else {
                continue
            }
        }
    }

    return res
}

// better, more efficient solution
// only tests first two slices
// Average Time in Debug Build:      71 ns
// Average Time in Optimized Build:  23 ns
find_center_01 :: proc(l: [][]int) -> int {
    a := l[0]
    b := l[1]

    if a[0] == b[0] || a[0] == b[1] {
        return a[0]
    }
    
    return a[1]
}

/*
test.find_center_01:
    push rax                          ; Save rax (8 bytes) on the stack

    test rsi, rsi                     ; Check if length (rsi) is zero
    je .LBB4_1                        ; If zero, jump to bounds check error

    cmp rsi, 1                        ; Check if length is 1
    je .LBB4_14                       ; If so, jump to bounds check error

    mov rcx, QWORD PTR [rdi + 8]     ; Load length of second edge into rcx
    test rcx, rcx                    ; Check if second edge length is zero
    je .LBB4_5                        ; If so, jump to bounds check error

    mov rsi, QWORD PTR [rdi + 24]    ; Load length of first edge into rsi
    test rsi, rsi                    ; Check if first edge length is zero
    je .LBB4_7                        ; If so, jump to bounds check error

    mov rdx, QWORD PTR [rdi]         ; Load pointer to first edge into rdx
    mov rdi, QWORD PTR [rdi + 16]    ; Load pointer to second edge into rdi

    mov rax, QWORD PTR [rdx]         ; Load first value of first edge into rax
    cmp rax, QWORD PTR [rdi]         ; Compare with first value of second edge
    je .LBB4_13                       ; If equal, it's the center — return

    cmp rsi, 1                        ; Check if first edge has only one element
    je .LBB4_15                       ; If so, jump to bounds check error

    cmp rax, QWORD PTR [rdi + 8]     ; Compare with second value of second edge
    je .LBB4_13                       ; If equal, it's the center — return

    cmp rcx, 1                        ; Check if second edge has only one element
    je .LBB4_16                       ; If so, jump to bounds check error

    mov rax, QWORD PTR [rdx + 8]     ; Load second value of first edge into rax

.LBB4_13:
    pop rcx                          ; Restore rcx from stack
    ret                              ; Return with center value in rax

.LBB4_1:
    mov edi, 11                      ; Set error line number
    mov esi, 12                      ; Set error column number
    jmp .LBB4_2                      ; Jump to bounds check handler

.LBB4_14:
    mov edx, 1                       ; Set error index
    mov ecx, 1                       ; Set error length
    mov edi, 12                      ; Set error line
    mov esi, 12                      ; Set error column
    call runtime.bounds_check_error.handle_error-0 ; Trigger bounds check error

.LBB4_5:
    mov edi, 14                      ; Set error line
    mov esi, 10                      ; Set error column
    jmp .LBB4_2                      ; Jump to bounds check handler

.LBB4_7:
    mov edi, 14                      ; Set error line
    mov esi, 18                      ; Set error column

.LBB4_2:
    xor edx, edx                     ; Clear edx
    xor ecx, ecx                     ; Clear ecx
    call runtime.bounds_check_error.handle_error-0 ; Trigger bounds check error

.LBB4_15:
    mov edx, 1                       ; Set error index
    mov ecx, 1                       ; Set error length
    mov edi, 14                      ; Set error line
    mov esi, 34                      ; Set error column
    call runtime.bounds_check_error.handle_error-0 ; Trigger bounds check error

.LBB4_16:
    mov edx, 1                       ; Set error index
    mov ecx, 1                       ; Set error length
    mov edi, 18                      ; Set error line
    mov esi, 14                      ; Set error column
    call runtime.bounds_check_error.handle_error-0 ; Trigger bounds check error

*/
