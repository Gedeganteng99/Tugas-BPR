.text
.globl main
main:
    li   $t0, 18          # operand pertama (pseudo-instruksi)
    li   $t1, 7           # operand kedua (pseudo-instruksi)
    add  $t2, $t0, $t1    # R: t2 = t0 + t1 = 25
    sub  $t3, $t0, $t1    # R: t3 = t0 - t1 = 11
    and  $t4, $t0, $t1    # R: t4 = 18 AND 7 = 2
    or   $t5, $t0, $t1    # R: t5 = 18 OR 7 = 23
    slt  $t6, $t1, $t0    # R: t6 = 1 karena 7 < 18
    li   $v0, 10           # pseudo: kode layanan keluar
    syscall                # hentikan program
