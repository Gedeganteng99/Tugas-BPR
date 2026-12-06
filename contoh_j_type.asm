.text
.globl main
main:
    addi $t0, $zero, 3    # mulai dengan tiga putaran
    addi $t1, $zero, 0    # nilai hasil pengurangan
ulang:
    addi $t1, $t1, 2      # tambah dua setiap putaran
    addi $t0, $t0, -1     # kurangi sisa putaran
    bne  $t0, $zero, ulang# I: branch kembali jika belum nol
    j    selesai          # J: lompat tanpa syarat
    addi $t1, $zero, 99   # tidak dijalankan setelah j
selesai:
    li   $v0, 10           # pseudo: kode layanan keluar
    syscall                # hentikan program
