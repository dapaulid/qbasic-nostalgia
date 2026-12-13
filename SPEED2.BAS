DECLARE SUB tot (heldh%, heldl%, leben%)
DECLARE SUB rahmen ()
DECLARE SUB titel (level%)

        CALL titel(level%)
start:  punkte% = 0: bonus% = 0: leben% = 2
neu:    feindz% = 0: bruchteil% = 0: heldl% = 40: heldh% = 17: feindh% = 2: feindl% = 40: zeit% = 200
        CALL rahmen
        COLOR 11: LOCATE 19, 11: PRINT zeit%
        COLOR 10: LOCATE 20, 11: PRINT punkte%: COLOR 4: LOCATE 21, 11: PRINT bonus%
        GOSUB kristl
       
steuerung:
        DO: COLOR 14: LOCATE heldh%, heldl%: PRINT CHR$(2)
        COLOR 2: LOCATE feindh%, feindl%: PRINT CHR$(2)
        COLOR farbe%: LOCATE kristh%, kristl%: PRINT CHR$(4)
        SELECT CASE INKEY$
        CASE CHR$(0) + "H": LOCATE heldh%, heldl%: PRINT " ": heldh% = heldh% - 1: GOSUB sicherung
        CASE CHR$(0) + "P": LOCATE heldh%, heldl%: PRINT " ": heldh% = heldh% + 1: GOSUB sicherung
        CASE CHR$(0) + "K": LOCATE heldh%, heldl%: PRINT " ": heldl% = heldl% - 1: GOSUB sicherung
        CASE CHR$(0) + "M": LOCATE heldh%, heldl%: PRINT " ": heldl% = heldl% + 1: GOSUB sicherung
        CASE CHR$(27): GOTO esc
        END SELECT: bruchteil% = bruchteil% + 1: feindz% = feindz% + 1
        IF bruchteil% = 150 THEN zeit% = zeit% - 1: GOSUB minus: bruchteil% = 0 ELSE
        IF feindz% = level% THEN GOSUB feind: feindz% = 0
        LOOP

sicherung:
        IF heldh% = 5 AND heldl% = 1 THEN heldl% = 79 ELSE IF heldh% = 5 AND heldl% = 80 THEN heldl% = 2
        IF heldh% = 14 AND heldl% = 1 THEN heldl% = 79 ELSE IF heldh% = 14 AND heldl% = 80 THEN heldl% = 2
        IF heldh% < 2 THEN heldh% = 2 ELSE IF heldh% > 17 THEN heldh% = 17
        IF heldl% < 2 THEN heldl% = 2 ELSE IF heldl% > 79 THEN heldl% = 79
        IF heldh% = kristh% AND heldl% = kristl% THEN GOSUB wert
        RETURN

minus:
        COLOR 11: LOCATE 19, 11: PRINT zeit%: IF zeit% = 0 THEN CALL tot(heldh%, heldl%, leben%): GOSUB leben: GOTO start
        COLOR 10: LOCATE 20, 11: PRINT punkte%: COLOR 4: LOCATE 21, 11: PRINT bonus%: COLOR 14: LOCATE 22, 11: PRINT leben%
        RETURN

feind:
        RANDOMIZE TIMER: richtung% = INT(RND * 2) + 1
        IF heldh% = feindh% AND heldl% = feindl% THEN CALL tot(heldh%, heldl%, leben%): GOSUB leben: GOTO start ELSE
richt:  SELECT CASE richtung%
        CASE 1: IF heldl% = feindl% THEN richtung% = 2: GOTO richt
                LOCATE feindh%, feindl%: PRINT " "
                IF heldl% < feindl% THEN feindl% = feindl% - 1: GOTO sicherf
                IF feindl% < heldl% THEN feindl% = feindl% + 1: GOTO sicherf
        CASE 2: IF heldh% = feindh% THEN richtung% = 1: GOTO richt
                LOCATE feindh%, feindl%: PRINT " "
                IF heldh% < feindh% THEN feindh% = feindh% - 1: GOTO sicherf
                IF feindh% < heldh% THEN feindh% = feindh% + 1: GOTO sicherf
        END SELECT
sicherf:
        IF heldh% = feindh% AND heldl% = feindl% THEN CALL tot(heldh%, heldl%, leben%): GOSUB leben: GOTO start ELSE
        IF feindh% = 5 AND feindl% = 1 THEN feindl% = 79 ELSE IF feindh% = 5 AND feindl% = 80 THEN feindl% = 2
        IF feindh% = 14 AND feindl% = 1 THEN feindl% = 79 ELSE IF feindh% = 14 AND feindl% = 80 THEN feindl% = 2
        IF feindh% < 2 THEN feindh% = 2 ELSE IF feindh% > 17 THEN feindh% = 17
        IF feindl% < 2 THEN feindl% = 2 ELSE IF feindl% > 79 THEN feindl% = 79
        RETURN

kristl:
        RANDOMIZE TIMER: kristal% = INT(RND * 25) + 1: kristh% = INT(RND * 16) + 2: kristl% = INT(RND * 78) + 2
        IF kristh% = heldh% OR kristh% = feindh% THEN GOSUB kristl
        IF kristl% = heldl% OR kristl% = feindl% THEN GOSUB kristl
        SELECT CASE kristal%
        CASE 1, 2, 3, 4, 10: farbe% = 1: CASE 5, 6, 7, 11: farbe% = 2
        CASE 8, 9, 12: farbe% = 3: CASE 13: farbe% = 4
        CASE 14, 15: farbe% = 5: CASE 16, 17, 18: farbe% = 6
        CASE 19, 20: farbe% = 7: CASE 21, 22, 23, 25: farbe% = 14
        CASE 24: farbe% = 10
        END SELECT: RETURN

wert:
        FOR sound1% = 440 TO 1000 STEP 80
        SOUND sound1%, 500 / 1000
        NEXT sound1%
        SELECT CASE farbe%
        CASE 1: punkte% = punkte% + 5
        CASE 2: punkte% = punkte% + 10
        CASE 3: punkte% = punkte% + 50
        CASE 4: punkte% = punkte% + 100
        CASE 5: violett% = violett% + 10: punkte% = punkte% + violett%
        CASE 6: RANDOMIZE TIMER: zufallsp% = INT(RND * 30) + 30: punkte% = punkte% + zufallsp%
        CASE 7: IF bonus% = 0 THEN bonus% = 10 ELSE bonus% = bonus% * 2: IF bonus% = 2560 THEN bonus% = 0: leben% = leben% + 1
        CASE 14: zeit% = zeit% + 50
        CASE 10: leben% = leben% + 1
        END SELECT
        GOSUB kristl
        RETURN

leben:
        IF leben% > -1 GOTO neu ELSE RETURN

esc: 
        PLAY "mbl10cccdc<b>c"
        FOR anzahl% = 1 TO 25
        RANDOMIZE TIMER: lange% = INT(RND * 600) + 1: hohe% = INT(RND * 180) + 1: grosse% = INT(RND * 40) + 20: farbe% = INT(RND * 15) + 1
        FOR gross% = 1 TO grosse%
        COLOR farbe%: CIRCLE (lange%, hohe%), gross%
        FOR pause = 1 TO 30: NEXT pause
        NEXT gross%
        NEXT anzahl%

SUB rahmen
        CLS : SCREEN 8: COLOR 15: PRINT "ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": COLOR 1: PRINT "ฑ"; SPACE$(78); "ฑ": COLOR 15: PRINT "บ"; SPACE$(78); "บ"
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": COLOR 1: PRINT "ฑ"; SPACE$(78); "ฑ": COLOR 15: PRINT "บ"; SPACE$(78); "บ":
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "ฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออน": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
        COLOR 11: LOCATE 19, 4: PRINT "ZEIT:": COLOR 10: LOCATE 20, 4: PRINT "Punkte:"
        COLOR 4: LOCATE 21, 4: PRINT "Bonus :": COLOR 14: LOCATE 22, 4: PRINT "Leben :"

END SUB

SUB titel (level%)
        CLS : SCREEN 0
        LOCATE 2, 23: COLOR 14, 4: PRINT "     S P E E D ][  - Jetzt gilt's!     "
        COLOR 10, 0: LOCATE 9, 27: PRINT "Geschwindigkeit des Gegners:"
        LOCATE 10, 26: PRINT "ออออออออออออออออออออออออออออออ": COLOR 15, 0
        LOCATE 12, 35: PRINT " Langsam "
        LOCATE 13, 35: PRINT " Normal  "
        LOCATE 14, 35: PRINT " Schnell "
        COLOR 11: LOCATE 5, 5: INPUT "Na, wie ist dein Name, Spieler? ", name$
        IF name$ = "" THEN name$ = "Mister X": LOCATE 6, 5: PRINT "Dann heisst du eben Mister X."
        COLOR 15
        sp% = 1: GOSUB ho
        DO
        COLOR 15, 1: LOCATE 12 + sp%, 35: PRINT stufe$
        SELECT CASE INKEY$
        CASE CHR$(0) + "H": COLOR 15, 0: LOCATE 12 + sp%, 35: PRINT stufe$: sp% = sp% - 1: GOSUB ho
        CASE CHR$(0) + "P": COLOR 15, 0: LOCATE 12 + sp%, 35: PRINT stufe$: sp% = sp% + 1: GOSUB ho
        CASE CHR$(13): sp% = 0: stufe$ = "": kommentar$ = "": GOTO r
        CASE CHR$(27): END
        END SELECT: LOOP
ho:     IF sp% < 0 THEN sp% = 2 ELSE IF sp% > 2 THEN sp% = 0
        IF sp% = 0 THEN stufe$ = " Langsam ": level% = 180: kommentar$ = "Schlaffe Reflexe          "
        IF sp% = 1 THEN stufe$ = " Normal  ": level% = 130: kommentar$ = "Fr den Durchschnittlichen"
        IF sp% = 2 THEN stufe$ = " Schnell ": level% = 80: kommentar$ = "Deine armen Finger!       "
        COLOR 12: LOCATE 16, 28: PRINT kommentar$
        RETURN

r:      END SUB

SUB tot (heldh%, heldl%, leben%)
        RANDOMIZE TIMER: nummer% = INT(RND * 8) + 1
        SELECT CASE nummer%
        CASE 1: ausdruck$ = "* UFF! *     ": CASE 2: ausdruck$ = "* AUTSCH! *  "
        CASE 3: ausdruck$ = "* QUIETSCH! *": CASE 4: ausdruck$ = "* KLONG! *   "
        CASE 5: ausdruck$ = "* FATZ! *    ": CASE 6: ausdruck$ = "* KLATSCH! * "
        CASE 7: ausdruck$ = "* JAUL! *    ": CASE 8: ausdruck$ = "* ZACK! *    "
        CASE 9: ausdruck$ = "* SCHLUCK! * ": CASE 10: ausdruck$ = "* KRUNCH! *  "
        END SELECT
        IF heldl% < 3 THEN heldl% = 4
        IF heldl% > 77 THEN heldl% = 70
        COLOR 4: LOCATE heldh%, heldl% - 3: PRINT ausdruck$
        PLAY "l20bagfedl2cp2"
        LOCATE heldh%, heldl% - 3: PRINT SPACE$(13): COLOR 6
        leben% = leben% - 1
        LOCATE 9, 28: PRINT "ษอออออออออออออออออออออป"
        LOCATE 10, 28: PRINT "บ                     บ"
        LOCATE 11, 28: PRINT "บ                     บ"
        LOCATE 12, 28: PRINT "ศอออออออออออออออออออออผ"
        COLOR 8: LOCATE 9, 27: PRINT "Ü": LOCATE 10, 27: PRINT "Û"
        LOCATE 11, 27: PRINT "Û": LOCATE 12, 27: PRINT "Û"
        LOCATE 13, 27: PRINT "฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿"
        IF leben < 0 THEN GOSUB verl ELSE
        COLOR 8: LOCATE 10, 33: PRINT "- Erwischt! -"
        LOCATE 11, 31: PRINT "-1 Leben. Taste..."
        SLEEP: GOTO r2
       
verl:
        COLOR 8: LOCATE 10, 33: PRINT "- Verloren! -"
        LOCATE 11, 31: PRINT "Nochmals? (j / n)"
        DO: SELECT CASE INKEY$
        CASE CHR$(27): END: CASE CHR$(110): END
        CASE CHR$(13): GOTO r2: CASE CHR$(106): GOTO r2
        END SELECT: LOOP
       
r2:     END SUB

