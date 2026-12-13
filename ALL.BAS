DECLARE SUB Spiel ()
10      CLS
        COLOR 15
        SCREEN 8
        PLAY "mbl4cl8cccl6p8dp8cp6dp6l1e"
        PRINT
        PRINT "                          DANIELGAMES PRSENTIERT:"
        COLOR 4: PRINT "                      ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ"
        PRINT : PRINT : COLOR 1: SLEEP 2
        PRINT "                  ษอออออ  ษออออป  ษอออออ  ษอออออ  ษออป                 "
        PRINT "                 ศออออป  ฬออออผ  ฬอออ    ฬอออ    บ   บ          "
        PRINT "                  อออออผ  ส       ศอออออ  ศอออออ  ศออผ              "
        SLEEP 1
        COLOR 14: PRINT
        PRINT "                      - Secret of Colors -"
        SLEEP 1: PRINT
        COLOR 10
        LOCATE 17, 1
        PRINT "       Version 1.1 by Danielgames "
        COLOR 4
        LOCATE 17, 36
        PRINT " UNERLAUBTES KOPIEREN NICHT GESTATTET!"
        LOCATE 23, 1: COLOR 11: PRINT "  *    *    *    *    *    *    *    *    *    *    *    *    *    *    *    *"
        b% = 1
        cf% = 1
        a% = 1
15      COLOR cf%
        IF a% = 81 GOTO 20
        IF b% = 81 THEN LOCATE 21, a%: aa$ = "a" ELSE LOCATE 20, b%
        PRINT "Û"
        cf% = cf% + 1
        IF aa$ = "a" THEN a% = a% + 1 ELSE b% = b% + 1
        IF cf% > 15 THEN cf% = 1
        GOTO 15
20      FOR i% = 1 TO 80
        COLOR 3
        IF i% = 80 THEN LOCATE 13, 80: PRINT " ": LOCATE 15, 80: PRINT " ": GOTO 25
        LOCATE 13, i%
        PRINT " "
        COLOR 5: LOCATE 15, i%: PRINT " "
        FOR pause = 1 TO 200
        NEXT pause
        NEXT i%

25      DO: LOOP WHILE INKEY$ = ""
        CALL Spiel
        GOTO 10

SUB Spiel
        CLS
        l1% = 3
        l2% = 3
        wiederh = 0
        sb2% = 20
        sh2% = 18
        schiffb% = 60
        schiffh% = 18
        '---------------------------------------------------------- Men
        PRINT
        COLOR 1: PRINT "                       SPEED   - Secret of Colors -"
        PRINT "                   ออออออออออออออออออออออออออออออออออออออออ"
        PRINT
        COLOR 2: PRINT
        PRINT "                          Spieler 1, dein Name?>"
        PRINT
        PRINT "                          Spieler 2, dein Name?>"
        COLOR 5: PRINT
        PRINT ""
        COLOR 14: PRINT
        PRINT "                                     MEN"
        PRINT "                                 ๎๎๎๎๎๎๎๎๎๎๎๎"
        PRINT : COLOR 12
        PRINT "                      [s] fr Start         [h] fr Hilfe"
        PRINT "                      [i] fr Info          [e] fr Ende"
        LOCATE 6, 49: COLOR 2: INPUT " ", sp1$
        LOCATE 8, 49: COLOR 2: INPUT " ", sp2$
30      start$ = INKEY$
        SELECT CASE start$
        CASE CHR$(115): CLS : GOTO 100
        CASE CHR$(101): END
        END SELECT
        GOTO 30
        '---------------------------------------------------------- Hilfe
Hilfe:  CLS
        COLOR 6: PRINT
        PRINT "                            Hilfe"
        PRINT "                        ๎๎๎๎๎๎๎๎๎๎๎๎๎"
        COLOR 11: PRINT
        RETURN
'-------------------------------------------------------- Paneels
100     RANDOMIZE TIMER
        hohe% = INT(RND * 15) + 1
        breite% = INT(RND * 80) + 1
        farbe% = INT(RND * 15) + 1
        IF wiederh = 0 THEN wieder% = INT(RND * 600) + 300
        LOCATE hohe%, breite%
        COLOR farbe%: PRINT "Û"
        wiederh = wiederh + 1
        IF wiederh <> wieder% GOTO 100
        GOSUB Anzeige
'--------------------------------------------------------- Steuerung
200     COLOR 3: LOCATE schiffh%, schiffb%: PRINT ""
        COLOR 5: LOCATE sh2%, sb2%: PRINT ""
        hhh$ = INKEY$
        SELECT CASE hhh$
        CASE CHR$(27): GOTO 900
        CASE CHR$(101): GOSUB l: sh2% = sh2% - 1: GOSUB u: GOTO 200
        CASE CHR$(102): GOSUB l: sb2% = sb2% + 1: GOSUB u: GOTO 200
        CASE CHR$(115): GOSUB l: sb2% = sb2% - 1: GOSUB u: GOTO 200
        CASE CHR$(100): GOSUB l: sh2% = sh2% + 1: GOSUB u: GOTO 200
        CASE CHR$(0) + "H": GOSUB l: schiffh% = schiffh% - 1: GOSUB u: GOTO 200
        CASE CHR$(0) + "P": GOSUB l: schiffh% = schiffh% + 1: GOSUB u: GOTO 200
        CASE CHR$(0) + "K": GOSUB l: schiffb% = schiffb% - 1: GOSUB u: GOTO 200
        CASE CHR$(0) + "M": GOSUB l: schiffb% = schiffb% + 1: GOSUB u: GOTO 200
        END SELECT
        GOTO 200
'-------------------------------------------------------------- Subs
u:      IF schiffh% = 0 THEN schiffh% = schiffh% + 1
        IF schiffh% = 19 THEN schiffh% = schiffh% - 1
        IF schiffb% = 0 THEN schiffb% = schiffb% + 1
        IF schiffb% = 81 THEN schiffb% = schiffb% - 1
        IF sh2% = 0 THEN sh2% = sh2% + 1
        IF sh2% = 19 THEN sh2% = sh2% - 1
        IF sb2% = 0 THEN sb2% = sb2% + 1
        IF sb2% = 81 THEN sb2% = sb2% - 1
        RETURN
l:      LOCATE schiffh%, schiffb%: PRINT " "
        LOCATE sh2%, sb2%: PRINT " "
        RETURN
        '------------------------------------------------------------ Anzeige
Anzeige:
        LOCATE 19, 1
        COLOR 15
        PRINT "อออออออออออออออออออออออออออออออออออออออหออออออออออออออออออออออออออออออออออออออออ"
        COLOR 1
        LOCATE 20, 17: PRINT sp2$
        LOCATE 20, 57: PRINT sp1$
        COLOR 4
        LOCATE 22, 7: PRINT "Punkte: "; p2%
        LOCATE 22, 47: PRINT "Punkte: "; p1%
        COLOR 14
        LOCATE 23, 7: PRINT "Leben : "; l2%
        LOCATE 23, 47: PRINT "Leben : "; l1%
        COLOR 15
        LOCATE 20, 40: PRINT "บ"
        LOCATE 21, 40: PRINT "บ"
        LOCATE 22, 40: PRINT "บ"
        LOCATE 23, 40: PRINT "บ"
        RETURN
900     CLS
        PRINT
        COLOR 13
        PRINT "                                  GAME OVER"
        PRINT "                           "
        COLOR 3: PRINT
        PRINT
        PRINT "                      Punktezahl von "; sp1$; ": "; p1%
        PRINT
        PRINT "                      Punktezahl von "; sp2$; ": "; p2%
        COLOR 4: PRINT
        IF p1% > p2% THEN PRINT "                        "; sp1$; " hat Gewonnen!"
        IF p1% < p2% THEN PRINT "                        "; sp2$; " hat Gewonnen!"
        IF p1% = p2% THEN PRINT "                             Unentschieden!"
        PRINT
        COLOR 5: PRINT
        PRINT "                  [e] fr Ende     [s] fr Neustart"
950     ende$ = INKEY$
        SELECT CASE ende$
        CASE CHR$(101): END
        CASE CHR$(115): GOTO 1000
        END SELECT
        GOTO 950
1000    END SUB

