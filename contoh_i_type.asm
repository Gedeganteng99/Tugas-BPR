.text
.globl main
main:
    addi $t0, $zero, 1    # I: pencacah mulai dari 1
    addi $t1, $zero, 5    # I: batas pencacah = 5
    addi $t2, $zero, 0    # I: jumlah awal = 0
loop:
    add  $t2, $t2, $t0    # R: jumlah += pencacah
    addi $t0, $t0, 1      # I: pencacah += 1
    slti $t3, $t1, $t0    # I: t3=1 jika batas < pencacah
    beq  $t3, $zero, loop # I: ulangi selama pencacah <= 5
    li   $v0, 10           # pseudo: kode layanan keluar
    syscall                # hentikan program
