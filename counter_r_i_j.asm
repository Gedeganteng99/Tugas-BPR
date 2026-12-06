.data
pesan: .asciiz "Jumlah 1 sampai 5 = "
.text
.globl main
main:
    addi $t0, $zero, 1    # pencacah i = 1
    addi $t1, $zero, 5    # batas = 5
    addi $s0, $zero, 0    # jumlah = 0
loop:
    addu $s0, $s0, $t0    # R: jumlah += i
    addi $t0, $t0, 1      # I: i += 1
    slti $t2, $t1, $t0    # I: t2=1 jika 5 < i
    beq  $t2, $zero, loop # I: ulangi jika i <= 5
    jal  tampilkan        # J: panggil subrutin cetak
    j    keluar           # J: lewati badan subrutin
tampilkan:
    li   $v0, 4            # pseudo: layanan cetak string
    la   $a0, pesan        # pseudo: alamat pesan
    syscall                # cetak teks
    li   $v0, 1            # pseudo: layanan cetak bilangan
    move $a0, $s0          # pseudo: argumen = jumlah
    syscall                # cetak 15
    jr   $ra               # R: kembali ke instruksi setelah jal
keluar:
    li   $v0, 10           # pseudo: layanan keluar
    syscall                # hentikan program
