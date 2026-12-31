* Golden Axe (Sega System 16B): Demonstracoes: cinco entradas ($ECCD = 0 a 4)
* $00798 a $007C9
    move.b  #$0,$eccd.w                                 ; 00798 numero_da_demo
    bra.w   loc_00B22                                   ; 0079E
    move.b  #$1,$eccd.w                                 ; 007A2 numero_da_demo
    bra.w   loc_00B22                                   ; 007A8
    move.b  #$2,$eccd.w                                 ; 007AC numero_da_demo
    bra.w   loc_00B22                                   ; 007B2
    move.b  #$3,$eccd.w                                 ; 007B6 numero_da_demo
    bra.w   loc_00B22                                   ; 007BC
    move.b  #$4,$eccd.w                                 ; 007C0 numero_da_demo
    bra.w   loc_00B22                                   ; 007C6
