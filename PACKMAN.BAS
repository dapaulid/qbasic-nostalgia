DECLARE SUB Start (SPEED, tempo%, level%)
DECLARE SUB Levels (level%, zeit%, heldh%, heldl%, feindh%, feindl%)
DECLARE SUB Rahmen ()
       
        COLOR , 0: LOCATE 1, 1, 0: CLS : VIEW PRINT 1 TO 25: ON KEY(10) GOSUB ENDE: KEY(10) ON
        p = 5000: level% = 1: leben$ = CHR$(3) + CHR$(3) + CHR$(3): CALL Start(SPEED, tempo%, level%)
nextl:  COLOR , 0: CLS : richtung$ = ""
        CALL Rahmen: CALL Levels(level%, zeit%, heldh%, heldl%, feindh%, feindl%): GOSUB anzeige: TIMER ON
z:      DO: DO: COLOR 14, 0: LOCATE heldh%, heldl%: PRINT CHR$(2): COLOR 8, 0: LOCATE feindh%, feindl%: PRINT CHR$(2)
        z = z + 1: IF z = FIX(SPEED / 2) THEN z = 0: GOSUB zeit
        warten = warten + 1: IF warten = FIX(SPEED / 4 / tempo%) THEN warten = 0: GOSUB feind: GOSUB schritt
        a$ = INKEY$: LOOP WHILE a$ = ""
        SELECT CASE a$
        CASE CHR$(0) + "H": richtung$ = "N": CASE CHR$(0) + "P": richtung$ = "S"
        CASE CHR$(0) + "K": richtung$ = "W": CASE CHR$(0) + "M": richtung$ = "O"
        CASE ELSE: richtung$ = "": END SELECT: LOOP

schritt:

        SELECT CASE richtung$
        CASE "N": ort% = SCREEN(heldh% - 1, heldl%): farbe% = SCREEN(heldh% - 1, heldl%, 1): GOSUB check: heldh% = heldh% - 1
        CASE "S": ort% = SCREEN(heldh% + 1, heldl%): farbe% = SCREEN(heldh% + 1, heldl%, 1): GOSUB check: heldh% = heldh% + 1
        CASE "W": ort% = SCREEN(heldh%, heldl% - 1): farbe% = SCREEN(heldh%, heldl% - 1, 1): GOSUB check: heldl% = heldl% - 1
        CASE "O": ort% = SCREEN(heldh%, heldl% + 1): farbe% = SCREEN(heldh%, heldl% + 1, 1): GOSUB check: heldl% = heldl% + 1
        END SELECT: RETURN

check:

        IF heldh% = feindh% AND heldl% = feindl% GOTO tot
        SELECT CASE ort%
        CASE 4: SELECT CASE farbe%
                CASE 9: punkte = punkte + 10: CASE 14: punkte = punkte + 20
                CASE 5: punkte = punkte + 30: CASE 2: punkte = punkte + 40
                END SELECT: GOSUB s
               
        CASE 250: punkte = punkte + 20: GOSUB s
        CASE 3: leben$ = leben$ + CHR$(3): PLAY "mbo3l8cec": GOTO y
        CASE 65: IF farbe% = 14 THEN COLOR 14: LOCATE 22, 30: PRINT CHR$(65): GOSUB s ELSE GOTO z
        CASE 66: IF farbe% = 10 THEN COLOR 10: LOCATE 22, 31: PRINT CHR$(66): GOSUB s ELSE GOTO z
        CASE 67: IF farbe% = 3 THEN COLOR 3: LOCATE 22, 32: PRINT CHR$(67): GOSUB s ELSE GOTO z
        CASE 8:  SELECT CASE farbe%
                 CASE 14: IF SCREEN(22, 30) = 65 THEN LOCATE 22, 30: PRINT " ": GOSUB s ELSE GOTO z
                 CASE 10: IF SCREEN(22, 31) = 66 THEN LOCATE 22, 31: PRINT " ": GOSUB s ELSE GOTO z
                 CASE 3: IF SCREEN(22, 32) = 67 THEN LOCATE 22, 32: PRINT " ": GOSUB s ELSE GOTO z
                 END SELECT
        CASE 14: punkte = punkte + 50: GOSUB s
        CASE 173: punkte = punkte + 300: GOSUB s
        CASE 15: punkte = punkte + INT(RND * 30) + 10: GOSUB s
        CASE 219, 220, 223: GOTO tot
        CASE 63: a = INT(RND * 4) + 1: IF a = 1 THEN punkte = punkte + 100: GOSUB s ELSE IF a = 2 THEN punkte = punkte - 100: PLAY "mbo1l8cl4c": GOTO y
                 IF a = 3 THEN leben$ = leben$ + CHR$(3): PLAY "mbo3l8cec": GOTO y ELSE GOTO tot
        CASE 178: punkte = punkte + 50: level% = level% + 1: PLAY "o1p15mfl10cp15l16cfcfcl2f": GOTO nextl
        CASE IS <> 32: GOTO z
        END SELECT
y:      IF FIX(punkte / p) > .9 THEN PLAY "mbo3l8cec": p = p + 5000
        GOSUB anzeige: LOCATE heldh%, heldl%: PRINT " ": RETURN

zeit:

        zeit% = zeit% - 1
        COLOR 9: LOCATE 23, 10: PRINT zeit%
        IF zeit% = 0 GOTO tot ELSE RETURN

anzeige:

        COLOR 4: LOCATE 21, 11: PRINT leben$
        COLOR 14: LOCATE 22, 10: PRINT punkte
        COLOR 9: LOCATE 23, 10: PRINT zeit%
        COLOR 10: LOCATE 23, 29: PRINT level%
        RETURN

feind:
        a = INT(RND * 2) + 1
        SELECT CASE a
        CASE 1:
a:              IF heldh% = feindh% GOTO b
                IF heldh% < feindh% THEN
                ort% = SCREEN(feindh% - 1, feindl%): IF ort% <> 32 AND ort% <> 2 THEN RETURN
                LOCATE feindh%, feindl%: PRINT " "
                feindh% = feindh% - 1
                END IF
                IF heldh% > feindh% THEN
                ort% = SCREEN(feindh% + 1, feindl%): IF ort% <> 32 AND ort% <> 2 THEN RETURN
                LOCATE feindh%, feindl%: PRINT " "
                feindh% = feindh% + 1
                END IF

        CASE 2:
b:              IF heldl% = feindl% GOTO a
                IF heldl% < feindl% THEN
                ort% = SCREEN(feindh%, feindl% - 1): IF ort% <> 32 AND ort% <> 2 THEN RETURN
                LOCATE feindh%, feindl%: PRINT " "
                feindl% = feindl% - 1
                END IF
                IF heldl% > feindl% THEN
                ort% = SCREEN(feindh%, feindl% + 1): IF ort% <> 32 AND ort% <> 2 THEN RETURN
                LOCATE feindh%, feindl%: PRINT " "
                feindl% = feindl% + 1
                END IF
        END SELECT: COLOR 8: LOCATE feindh%, feindl%: PRINT CHR$(2)
        IF heldh% = feindh% AND heldl% = feindl% THEN GOTO tot ELSE RETURN

s:
        FOR sound1% = 440 TO 1000 STEP 80
        SOUND sound1%, 500 / 1000: NEXT sound1%: GOTO y

tot:
        TIMER OFF: COLOR 6: LOCATE heldh%, heldl%: PRINT CHR$(241)
        FOR sound1 = 1 TO 1000 STEP 5
        SOUND 2000 - sound1, .5
        NEXT sound1:
        leben$ = MID$(leben$, 1, LEN(leben$) - 1)
        COLOR 15, 5: LOCATE 10, 25: PRINT "ÛßßßßßßßßßßßßßßßßßßßßßßßßßßßÛ"
        LOCATE 11, 25: PRINT "Û         ERWISCHT!!        Û"
        LOCATE 12, 25: PRINT "Û                           Û"
        LOCATE 13, 25: PRINT "ÛÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÛ"
        LOCATE 12, 29: IF leben$ = "" THEN PRINT "   * * GAME OVER * *": GOTO ENDE
        LOCATE 12, 29: PRINT "Du hast noch"; LEN(leben$); "Leben."
        DO: LOOP UNTIL INKEY$ = "": SLEEP: GOTO nextl

ENDE:   KEY(10) OFF: COLOR 15, 0: FOR wiederh% = 1 TO 25
        LOCATE 25, 1: PRINT : SOUND 500, .5
        FOR a = 1 TO FIX(SPEED / 5): NEXT a: NEXT wiederh%
        LOCATE 2, 2: PRINT "Vielen Dank fr's spielen!": END

SUB Levels (level%, zeit%, heldh%, heldl%, feindh%, feindl%)
        
        ON level% GOTO 1, 2, 3, 4

1       heldh% = 18: heldl% = 40: feindh% = 2: feindl% = 2: zeit% = 120
        COLOR 12: LOCATE 22, 50: PRINT "4827940583"
        COLOR 5: LOCATE 9, 30: PRINT "OK, LOS GEHT'S!"
        COLOR 14: FOR wiederh% = 25 TO 50 STEP 2
        LOCATE 10, wiederh%: PRINT CHR$(4): NEXT wiederh%
        COLOR 1: LOCATE 2, 79: PRINT CHR$(178)
        COLOR 4: LOCATE 4, 4: PRINT "ÛßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßÛ"
        LOCATE 5, 4: PRINT CHR$(219); SPACE$(72); CHR$(219): LOCATE 13, 4: PRINT CHR$(219); SPACE$(72); CHR$(219): LOCATE 9, 10: PRINT CHR$(219): LOCATE 9, 70: PRINT CHR$(219)
        LOCATE 7, 6: PRINT "ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß"
        LOCATE 11, 6: PRINT "ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ"
        LOCATE 14, 4: PRINT "ÛÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÛ"
        COLOR 15: FOR wiederh% = 6 TO 74 STEP 4
        LOCATE 5, wiederh%: PRINT CHR$(250): LOCATE 13, wiederh%: PRINT CHR$(250)
        NEXT wiederh%
        FOR wiederh% = 10 TO 70 STEP 10: COLOR 6: LOCATE 2, wiederh%: PRINT CHR$(14): NEXT wiederh%
        COLOR 15: LOCATE 16, 20: PRINT CHR$(15); SPACE$(5); CHR$(15): LOCATE 16, 60: PRINT CHR$(15); SPACE$(5); CHR$(15)
        GOTO r

2       heldh% = 7: heldl% = 2: feindh% = 18: feindl% = 79: zeit% = 120
        COLOR 12: LOCATE 22, 50: PRINT "5937505375"
        COLOR 2: LOCATE 9, 23: PRINT "Sammle die Schlssel A, B und C."
        COLOR 4: LOCATE 3, 3: PRINT "ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß"
        LOCATE 17, 3: PRINT "ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ"
        LOCATE 8, 12: PRINT "ÜÜÜÜÜ": LOCATE 9, 16: PRINT CHR$(219): LOCATE 10, 12: PRINT "ßßßßß"
        LOCATE 8, 64: PRINT "ÜÜÜÜÜ": LOCATE 9, 64: PRINT CHR$(219): LOCATE 10, 64: PRINT "ßßßßß"
        FOR wiederh% = 5 TO 15
        LOCATE wiederh%, 10: PRINT CHR$(219): LOCATE wiederh%, 70: PRINT CHR$(219): NEXT wiederh%
        FOR wiederh% = 30 TO 50
        LOCATE 7, wiederh%: PRINT CHR$(223): LOCATE 11, wiederh%: PRINT CHR$(220): NEXT wiederh%
        FOR wiederh% = 5 TO 75 STEP 5: COLOR 5: LOCATE 2, wiederh%: PRINT CHR$(4): COLOR 15: LOCATE 18, wiederh%: PRINT CHR$(250): NEXT wiederh%
        COLOR 14: LOCATE 2, 40: PRINT CHR$(65): LOCATE 9, 12: PRINT CHR$(8): COLOR 10: LOCATE 18, 40: PRINT CHR$(66): LOCATE 9, 13: PRINT CHR$(8)
        COLOR 3: LOCATE 9, 65: PRINT CHR$(67): LOCATE 9, 14: PRINT CHR$(8): COLOR 1: LOCATE 9, 15: PRINT CHR$(178)
        COLOR 15: FOR wiederh% = 5 TO 15 STEP 2: LOCATE wiederh%, 6: PRINT CHR$(15): LOCATE wiederh%, 74: PRINT CHR$(15): NEXT wiederh%
        GOTO r

3       heldh% = 11: heldl% = 40: zeit% = 100: feindh% = 16: feindl% = 40
        COLOR 12: LOCATE 22, 50: PRINT "0461583760"
        COLOR 14: LOCATE 9, 34: PRINT "Wo ist Key A?"
        COLOR 4: FOR wiederh% = 30 TO 50
        LOCATE 7, wiederh%: PRINT CHR$(220): LOCATE 10, wiederh%: PRINT CHR$(223): NEXT wiederh%
        FOR wiederh% = 3 TO 78
        LOCATE 3, wiederh%: PRINT CHR$(223): LOCATE 17, wiederh%: PRINT CHR$(220): NEXT wiederh%
        FOR wiederh% = 3 TO 17
        LOCATE wiederh%, 3: PRINT CHR$(219): LOCATE wiederh%, 78: PRINT CHR$(219): NEXT wiederh%
        FOR wiederh% = 3 TO 5
        LOCATE wiederh%, 9: PRINT CHR$(219): LOCATE wiederh%, 72: PRINT CHR$(219): NEXT wiederh%
        FOR wiederh% = 4 TO 15
        LOCATE wiederh%, 20: PRINT CHR$(219): LOCATE wiederh%, 59: PRINT CHR$(219): NEXT wiederh%
        LOCATE 5, 4: PRINT "ÜÜÜÜÜ": LOCATE 5, 73: PRINT "ÜÜÜÜÜ"
        COLOR 14: LOCATE 5, 75: PRINT CHR$(8): COLOR 1: LOCATE 4, 75: PRINT CHR$(178)
        COLOR 10: LOCATE 5, 6: PRINT CHR$(8): LOCATE 16, 4: PRINT CHR$(66): LOCATE 9, 78: PRINT CHR$(8): COLOR 4: LOCATE 4, 6: PRINT CHR$(3)
        COLOR 15: FOR wiederh% = 2 TO 78 STEP 4
        LOCATE 2, wiederh%: PRINT CHR$(15): LOCATE 18, wiederh%: PRINT CHR$(15): NEXT wiederh%
        COLOR 9: LOCATE 9, 2: PRINT CHR$(173): FOR wiederh% = 4 TO 15 STEP 2
        LOCATE wiederh%, 19: PRINT CHR$(4): LOCATE wiederh%, 60: PRINT CHR$(4): NEXT wiederh%
        GOTO r

4       heldh% = 2: heldl% = 2: feindh% = 6: feindl% = 8: zeit% = 200
        COLOR 12: LOCATE 22, 50: PRINT "8465931564"
        COLOR 5: LOCATE 9, 25: PRINT "Gib auf die roten Linien acht!"
        COLOR 4: FOR wiederh% = 30 TO 79: LOCATE 16, wiederh%: PRINT CHR$(220): NEXT wiederh%
        FOR wiederh% = 30 TO 79 STEP 4: LOCATE 17, wiederh%: PRINT CHR$(219): NEXT wiederh%
        FOR wiederh% = 32 TO 77 STEP 4: LOCATE 18, wiederh%: PRINT CHR$(219): NEXT wiederh%
        FOR wiederh% = 2 TO 77: LOCATE 3, wiederh%: PRINT CHR$(223): LOCATE 5, 2 + wiederh%: PRINT CHR$(223): NEXT wiederh%
        LOCATE 7, 72: PRINT "ÜÜÜÜÜÜÜ": LOCATE 8, 72: PRINT "Û": LOCATE 9, 72: PRINT "Û Ûßßßßß": LOCATE 10, 72: PRINT "Û Û"
        LOCATE 11, 72: PRINT "Û ßßßßß": LOCATE 12, 72: PRINT "Û": LOCATE 13, 72: PRINT "ßßßßßßßß"
        LOCATE 11, 2: PRINT "ßßßßßßßßÛ": FOR wiederh% = 12 TO 18
        LOCATE wiederh%, 10: PRINT CHR$(219): NEXT wiederh%
        FOR wiederh% = 5 TO 12: LOCATE wiederh%, 20: PRINT CHR$(219): LOCATE wiederh%, 60: PRINT CHR$(219): NEXT wiederh%
        FOR wiederh% = 22 TO 58: LOCATE 12, wiederh%: PRINT CHR$(220): NEXT wiederh%
        COLOR 6: FOR wiederh% = 14 TO 18 STEP 2
        LOCATE wiederh%, 2: PRINT CHR$(14); " "; CHR$(14); " "; CHR$(14); " "; CHR$(14): NEXT wiederh%
        COLOR 14: LOCATE 10, 75: PRINT CHR$(65): LOCATE 18, 30: PRINT CHR$(8)
        LOCATE 12, 2: PRINT "ACHTUNG!": LOCATE 14, 10: PRINT CHR$(8)
        FOR wiederh% = 20 TO 60 STEP 2: LOCATE 14, wiederh%: PRINT CHR$(4): NEXT wiederh%
        COLOR 15: FOR wiederh% = 24 TO 56 STEP 2: LOCATE 8, wiederh%: PRINT CHR$(250): LOCATE 10, wiederh%: PRINT CHR$(250): NEXT wiederh%
        COLOR 1: LOCATE 17, 79: PRINT CHR$(178): LOCATE 3, 79: PRINT CHR$(63)
        GOTO r

r: END SUB

SUB Rahmen

        COLOR 4, 0
        LOCATE 1, 1: PRINT "ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ"
        FOR a = 2 TO 18
        LOCATE a, 1: PRINT CHR$(219); SPACE$(78); CHR$(219)
        NEXT a
        LOCATE 19, 1: PRINT "ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß"
        COLOR 15: LOCATE 21, 3: PRINT "LEBEN :": LOCATE 22, 23: PRINT "KEYS :"
        LOCATE 22, 3: PRINT "PUNKTE:": LOCATE 23, 3: PRINT "ZEIT  :"
        LOCATE 23, 23: PRINT "LEVEL:": LOCATE 22, 40: PRINT "PASSWORT:"
END SUB

SUB Start (SPEED, tempo%, level%)

        CLS : COLOR 15, 0
        PRINT " Prfe deinen Rechner..."
        zeit$ = TIME$: TIME$ = "00:00:00"
        DO: SPEED = SPEED + 1
        IF TIME$ = "00:00:01" THEN EXIT DO
        LOOP: TIME$ = zeit$
        CLS : PLAY "mbo1l12ggbfggp8l20ggg"
        COLOR 15, 1: LOCATE 3, 27: PRINT "Û  S P E E D  2000  Û": LOCATE 4, 27: PRINT "Û ßßßßßßßßßßßßßßßßß Û"
        LOCATE 2, 27: PRINT "ÛßßßßßßßßßßßßßßßßßßßÛ": LOCATE 5, 27: PRINT "ÛÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÛ"
        COLOR 9, 0: FOR wiederh% = 1 TO LEN("- Beweise, was du kannst!... -")
        LOCATE 7, 20 + wiederh%: PRINT MID$("- Beweise, was du kannst!... -", wiederh%, 1)
        FOR a = 1 TO FIX(SPEED / 5): NEXT a: NEXT wiederh%
        tempo% = 3
t:      DO: DO: LOOP UNTIL INKEY$ = "": COLOR 10: LOCATE 10, 4: PRINT "MENš:  1).......... START"
                       LOCATE 11, 11: PRINT "2).......... Tempo: Stufe"; tempo%
                       LOCATE 12, 11: PRINT "3).......... Passwort"; SPACE$(15)
                       LOCATE 13, 11: PRINT "4).......... Ende"
        DO: a$ = INKEY$: LOOP WHILE a$ = ""
        SELECT CASE a$
        CASE CHR$(49): GOTO p: CASE CHR$(50): tempo% = tempo% + 1: IF tempo% > 9 THEN tempo% = 1
        CASE CHR$(51): GOSUB pass: CASE CHR$(52): END
        END SELECT: LOOP

pass:
        k$ = "": passwort$ = ""
        DO: LOCATE 12, 32, 1: PRINT ": "; k$;
        DO: a$ = INKEY$: LOOP WHILE a$ = ""
        FOR wiederh% = 48 TO 57
        IF ASC(a$) = wiederh% THEN passwort$ = passwort$ + CHR$(wiederh%): k$ = k$ + "#"
        NEXT wiederh%: LOOP UNTIL LEN(passwort$) = 10
        SELECT CASE passwort$
        CASE "4827940583": level% = 1: CASE "5937505375": level% = 2
        CASE "0461583760": level% = 3: CASE "8465931564": level% = 4
        CASE ELSE: COLOR 4: LOCATE 12, 34, 0: PRINT "INKORREKT!": BEEP: SLEEP: GOTO t
        END SELECT: COLOR 10: LOCATE 12, 34, 0: PRINT "KORREKT! ": SLEEP: GOTO p
       
p:      IF level% = 0 THEN level% = 1
        END SUB

