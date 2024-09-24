.global main
.text

main:

enter $0, $0

# save arguments into registers
  movq 8(%rsi), %r12  # op = argv[0]
  movq 16(%rsi), %r13 # arg1 = argv[1]
  movq 24(%rsi), %r14 # arg2 = argv[2]

# Convert arg1 and arg2 to int by atol

  movq %r13, %rdi
  call atoi
  movq %rax, %r13

  movq %r14, %rdi
  call atoi
  movq %rax, %r14

# Convert the operation
  movzbl 0(%r12), %r15

# Compare the operation 
  cmp $'+', %r15
  je add

  cmp $'-', %r15
  je sub

  cmp $'*', %r15
  je mul

  cmp $'/', %r15
  je div


# check validity of operation char
  movq $op_error_msg, %rdi
  mov $0, %al
  call printf
  jmp end 

# Do the operation
add:
  addq %r14, %r13
  jmp print

sub:
  subq %r14, %r13
  jmp print

mul:
  imulq %r14, %r13
  jmp print

div:
  testq %r14, %r14
  jz zero
  movq %r13, %rax
  cqo
  idivq %r14
  movq %rax, %r13
  jmp print

# Give error if zero division
zero:
  movq $zero_error, %rdi
  mov $0, %al
  call printf
  jmp end

print:
  movq $format, %rdi
  movq %r13, %rsi
  mov $0, %al
  call printf

# the end
end:
  leave
  ret

.data

format:
  .asciz "%Id\n"
op_error_msg:
  .asciz "Unknown operation provided\n"
zero_error:
  .asciz "Zero Division unavalable.\n"
