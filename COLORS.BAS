DECLARE SUB Start ()
DECLARE SUB Rahmen (name1$, name2$, level%)

        CLEAR , , 2000: ON KEY(10) GOSUB ENDE: KEY(10) ON: ON TIMER(10) GOSUB ZEIT
        CLS : CALL Start: runde% = 1
nstart: CLS : con% = 0: trans1% = 0: trans2% = 0: stop1% = 0: stop2% = 0: plus1% = 0: plus2% = 0: feind% = 0: con1% = 0: con2% = 0: punkte1 = 0: punkte2 = 0: heldh1% = 18: heldl1% = 60: heldh2% = 18: heldl2% = 20: farbe1% = 14: farbe2% = 9: CALL Rahmen(name1$, name2$, level%)
        COLOR 9: LOCATE 20, 18: PRINT "Normal         ": COLOR 14: LOCATE 20, 58: PRINT "Normal        "
        COLOR 4: LOCATE 1, 35: PRINT " RUNDE:"; runde%
        COLOR 9: LOCATE 20, 5: PRINT name2$: COLOR 14: LOCATE 20, 45: PRINT name1$: GOSUB punkte
        COLOR 9: LOCATE 22, 3: PRINT "Punkte:"; punkte2: LOCATE 22, 20: PRINT CHR$(4); " x"; anzahl2: COLOR 14: LOCATE 22, 42: PRINT "Punkte:"; punkte1: LOCATE 22, 59: PRINT CHR$(4); " x"; anzahl1
        RANDOMIZE TIMER: person% = INT(RND * 2) + 1: feindh% = INT(RND * 15) + 2: feindl% = INT(RND * 78) + 2
        bonush% = INT(RND * 15) + 2: bonusl% = INT(RND * 78) + 2: bonus% = INT(RND * 5) + 1
        SELECT CASE bonus%
        CASE 1: bonus$ = "U": CASE 2: bonus$ = "T": CASE 3: bonus$ = "P"
        CASE 4: bonus$ = "B": CASE 5: bonus$ = "S"
        END SELECT
        COLOR 15: LOCATE bonush%, bonusl%: PRINT bonus$
        PLAY "mbo3l8dp8dl2a"
        DO
        COLOR 15: LOCATE 21, 1: PRINT CHR$(186)
        IF con% = 1 THEN COLOR 6: LOCATE feindh%, feindl%: PRINT CHR$(241) ELSE COLOR 10: LOCATE feindh%, feindl%: PRINT CHR$(2)
        IF con1% = 1 THEN COLOR 6: LOCATE heldh1%, heldl1%: PRINT CHR$(241) ELSE LOCATE heldh1%, heldl1%: COLOR farbe1%: PRINT CHR$(2)
        IF con2% = 1 THEN COLOR 6: LOCATE heldh2%, heldl2%: PRINT CHR$(241) ELSE LOCATE heldh2%, heldl2%: COLOR farbe2%: PRINT CHR$(2)
        feind% = feind% + 1: IF feind% = level% THEN GOSUB feind
        SELECT CASE INKEY$
        CASE CHR$(9): IF con2% = 0 AND trans2% = 1 THEN PLAYER = 2: GOSUB beam
        CASE CHR$(101): IF stop2% = 0 AND con2% = 0 THEN steuer$ = "N": PLAYER = 2: heldh% = heldh2%: heldl% = heldl2%: GOSUB sicherung
        CASE CHR$(100): IF stop2% = 0 AND con2% = 0 THEN steuer$ = "S": PLAYER = 2: heldh% = heldh2%: heldl% = heldl2%: GOSUB sicherung
        CASE CHR$(115): IF stop2% = 0 AND con2% = 0 THEN steuer$ = "W": PLAYER = 2: heldh% = heldh2%: heldl% = heldl2%: GOSUB sicherung
        CASE CHR$(102): IF stop2% = 0 AND con2% = 0 THEN steuer$ = "O": PLAYER = 2: heldh% = heldh2%: heldl% = heldl2%: GOSUB sicherung
        CASE CHR$(45): IF con1% = 0 AND trans1% = 1 THEN PLAYER = 1: GOSUB beam
        CASE CHR$(0) + "H": IF stop1% = 0 AND con1% = 0 THEN steuer$ = "N": PLAYER = 1: heldh% = heldh1%: heldl% = heldl1%: GOSUB sicherung
        CASE CHR$(0) + "P": IF stop1% = 0 AND con1% = 0 THEN steuer$ = "S": PLAYER = 1: heldh% = heldh1%: heldl% = heldl1%: GOSUB sicherung
        CASE CHR$(0) + "K": IF stop1% = 0 AND con1% = 0 THEN steuer$ = "W": PLAYER = 1: heldh% = heldh1%: heldl% = heldl1%: GOSUB sicherung
        CASE CHR$(0) + "M": IF stop1% = 0 AND con1% = 0 THEN steuer$ = "O": PLAYER = 1: heldh% = heldh1%: heldl% = heldl1%: GOSUB sicherung
        CASE CHR$(27): GOSUB auswertung
        END SELECT: LOOP

sicherung:

        IF heldh% = 4 AND heldl% = 2 AND steuer$ = "W" THEN heldl% = 79: LOCATE 4, 2: PRINT " ": GOTO Z
        IF heldh% = 4 AND heldl% = 79 AND steuer$ = "O" THEN heldl% = 2: LOCATE 4, 79: PRINT " ": GOTO Z
        IF heldh% = 16 AND heldl% = 2 AND steuer$ = "W" THEN heldl% = 79: LOCATE 16, 2: PRINT " ": GOTO Z
        IF heldh% = 16 AND heldl% = 79 AND steuer$ = "O" THEN heldl% = 2: LOCATE 16, 79: PRINT " ": GOTO Z
        IF heldh% = 2 AND steuer$ = "N" THEN RETURN ELSE IF heldh% = 18 AND steuer$ = "S" GOTO Z
        IF heldl% = 2 AND steuer$ = "W" THEN RETURN ELSE IF heldl% = 79 AND steuer$ = "O" GOTO Z
        SELECT CASE steuer$
        CASE "N": IF SCREEN(heldh% - 1, heldl%) = 4 THEN punkt = 1: orth% = heldh% - 1: ortl% = heldl%: GOSUB wert
        CASE "S": IF SCREEN(heldh% + 1, heldl%) = 4 THEN punkt = 1: orth% = heldh% + 1: ortl% = heldl%: GOSUB wert
        CASE "W": IF SCREEN(heldh%, heldl% - 1) = 4 THEN punkt = 1: orth% = heldh%: ortl% = heldl% - 1: GOSUB wert
        CASE "O": IF SCREEN(heldh%, heldl% + 1) = 4 THEN punkt = 1: orth% = heldh%: ortl% = heldl% + 1: GOSUB wert
        END SELECT
        LOCATE heldh%, heldl%: PRINT " "
        SELECT CASE steuer$
        CASE "N": heldh% = heldh% - 1
        CASE "S": heldh% = heldh% + 1
        CASE "W": heldl% = heldl% - 1
        CASE "O": heldl% = heldl% + 1
        END SELECT
       
Z:      IF PLAYER = 1 THEN
        COLOR farbe1%: LOCATE heldh%, heldl%: PRINT CHR$(2)
        punkte1 = punkte1 + punkte%: heldh1% = heldh%: heldl1% = heldl%
        ELSE
        COLOR farbe2%: LOCATE heldh%, heldl%: PRINT CHR$(2)
        punkte2 = punkte2 + punkte%: heldh2% = heldh%: heldl2% = heldl%
        END IF
        IF heldh% = bonush% AND heldl% = bonusl% THEN GOSUB spez
        IF con1% = 0 AND con% = 0 AND farbe1% = 14 AND feindh% = heldh1% AND feindl% = heldl1% THEN con1% = 1: BEEP: COLOR 6: LOCATE heldh1%, heldl1%: PRINT CHR$(241): COLOR 14: LOCATE 20, 58: PRINT "Tot        "
        IF con2% = 0 AND con% = 0 AND farbe2% = 9 AND feindh% = heldh2% AND feindl% = heldl2% THEN con2% = 1: BEEP: COLOR 6: LOCATE heldh2%, heldl2%: PRINT CHR$(241): COLOR 9: LOCATE 20, 18: PRINT "Tot        "
        IF con1% = 1 AND con2% = 1 THEN GOTO auswertung
        punkte% = 0: IF punkt = 1 THEN punkt = 0: GOSUB zahlen
        RETURN

wert:
        SELECT CASE SCREEN(orth%, ortl%, 1)
        CASE 1: punkte% = punkte% + 5: CASE 2: punkte% = punkte% + 10
        CASE 3: punkte% = punkte% + 20: CASE 4: punkte% = punkte% + 150
        CASE 5: punkte% = punkte% + 30: CASE 6: punkte% = punkte% + 40
        CASE 7: punkte% = punkte% + 50: CASE 8: punkte% = punkte% + 60
        CASE 9: punkte% = punkte% + 70: CASE 10: punkte% = punkte% + 80
        CASE 11: punkte% = punkte% + 90: CASE 12: punkte% = punkte% + 100
        CASE 13: punkte% = punkte% + 110: CASE 14: punkte% = punkte% + 120
        CASE 15: punkte% = punkte% + 1
        END SELECT
        IF PLAYER = 2 THEN punkte% = punkte% + plus2% ELSE punkte% = punkte% + plus1%
        IF PLAYER = 2 THEN COLOR 9: LOCATE 22, 3: PRINT "Punkte:"; punkte2 + punkte%: anzahl2 = anzahl2 + 1: LOCATE 22, 20: PRINT CHR$(4); " x"; anzahl2
        IF PLAYER = 1 THEN COLOR 14: LOCATE 22, 42: PRINT "Punkte:"; punkte1 + punkte%: anzahl1 = anzahl1 + 1: LOCATE 22, 59: PRINT CHR$(4); " x"; anzahl1
        RETURN

punkte:
        FOR wiederh% = 1 TO 350
        RANDOMIZE TIMER: hohe% = INT(RND * 15) + 2: lange% = INT(RND * 78) + 2: farbe% = INT(RND * 15) + 1
        COLOR farbe%: LOCATE hohe%, lange%: PRINT CHR$(4)
        NEXT wiederh%: RETURN
        
zahlen:
        FOR hohez% = 2 TO 16: FOR langez% = 2 TO 79
        IF SCREEN(hohez%, langez%) = 4 THEN RETURN ELSE
        NEXT langez%: NEXT hohez%: GOTO auswertung
    
auswertung:
        DO: LOOP UNTIL INKEY$ = ""
        PLAY "o4p15mfl10cp15l16cfcfcl2f"
        COLOR 14, 3: LOCATE 10, 25: PRINT "ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ"
        LOCATE 11, 25: PRINT "ณ      * Auswertung *     ณ"
        LOCATE 12, 25: PRINT "ณ                         ณ"
        LOCATE 13, 25: PRINT "ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู"
        COLOR 10, 0: LOCATE 11, 52: PRINT CHR$(219): LOCATE 12, 52: PRINT CHR$(219)
        LOCATE 13, 52: PRINT CHR$(219): LOCATE 14, 26: PRINT "฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿"
        COLOR 14, 3: LOCATE 12, 27:
        IF punkte1 > punkte2 THEN PRINT name1$; " ist Sieger!"
        IF punkte1 < punkte2 THEN PRINT name2$; " ist Sieger!"
        IF punkte1 = punkte2 THEN PRINT "    Unentschieden!!"
        COLOR 6, 0: LOCATE 16, 35: PRINT "Taste..."
        runde% = runde% + 1: punkttotal1! = punkttotal1! + punkte1: punkttotal2! = punkttotal2! + punkte2
        SLEEP: DO: LOOP UNTIL INKEY$ = "": IF runde% = 11 GOTO endstand ELSE GOTO nstart

        
endstand:
        COLOR 6: LOCATE 16, 15: PRINT "Endstand: "; name1$; ":"; punkttotal1!; ", "; name2$; ":"; punkttotal2!; SPACE$(8)
        COLOR 20: LOCATE 17, 15: PRINT "๎๎๎๎๎๎๎๎": GOTO ENDE
       
feind:
        feind% = 0: IF con% = 1 OR stop1% = 1 OR stop2% = 1 THEN RETURN
        IF schritte% = 0 THEN RANDOMIZE TIMER: richtung% = INT(RND * 4) + 1: schritte% = INT(RND * 6) + 1
        LOCATE feindh%, feindl%: PRINT " "
        IF con1% = 1 THEN person% = 2
        IF con2% = 1 THEN person% = 1
        IF person% = 1 THEN
        IF heldh1% = feindh% AND heldl1% < feindl% THEN richtung% = 4
        IF heldh1% = feindh% AND heldl1% > feindl% THEN richtung% = 3
        IF heldl1% = feindl% AND heldh1% < feindh% THEN richtung% = 2
        IF heldl1% = feindl% AND heldh1% > feindh% THEN richtung% = 1
        ELSE
        IF heldh2% = feindh% AND heldl2% < feindl% THEN richtung% = 4
        IF heldh2% = feindh% AND heldl2% > feindl% THEN richtung% = 3
        IF heldl2% = feindl% AND heldh2% < feindh% THEN richtung% = 2
        IF heldl2% = feindl% AND heldh2% > feindh% THEN richtung% = 1
        END IF
        SELECT CASE richtung%
        CASE 1: feindh% = feindh% + 1: CASE 2: feindh% = feindh% - 1
        CASE 3: feindl% = feindl% + 1: CASE 4: feindl% = feindl% - 1
        END SELECT
        IF feindh% = 4 AND feindl% = 1 THEN feindl% = 79 ELSE IF feindh% = 4 AND feindl% = 80 THEN feindl% = 2
        IF feindh% = 16 AND feindl% = 1 THEN feindl% = 79 ELSE IF feindh% = 16 AND feindl% = 80 THEN feindl% = 2
        IF feindh% < 2 THEN feindh% = 2 ELSE IF feindh% > 18 THEN feindh% = 18
        IF feindl% < 2 THEN feindl% = 2 ELSE IF feindl% > 79 THEN feindl% = 79
        COLOR 10: LOCATE feindh%, feindl%: PRINT CHR$(2): schritte% = schritte% - 1
        IF feindh% = bonush% AND feindl% = bonusl% THEN bonush% = 0: bonush% = 0
        IF con1% = 0 THEN IF farbe1% = 14 THEN IF feindh% = heldh1% AND feindl% = heldl1% THEN con1% = 1: BEEP: COLOR 6: LOCATE heldh1%, heldl1%: PRINT CHR$(241): COLOR 14: LOCATE 20, 58: PRINT "Tot         "
        IF con2% = 0 THEN IF farbe2% = 9 THEN IF feindh% = heldh2% AND feindl% = heldl2% THEN con2% = 1: BEEP: COLOR 6: LOCATE heldh2%, heldl2%: PRINT CHR$(241): COLOR 9: LOCATE 20, 18: PRINT "Tot         "
        IF con1% = 1 AND con2% = 1 THEN GOTO auswertung
        RETURN

spez:
        SELECT CASE bonus$
        CASE "U": IF PLAYER = 1 THEN farbe1% = farbe1% + 16: COLOR 14: LOCATE 20, 58: PRINT "Unbesiebar" ELSE farbe2% = farbe2% + 16: COLOR 9: LOCATE 20, 18: PRINT "Unbesiegbar"
        CASE "T": IF PLAYER = 1 THEN stop2% = 1: TIMER ON: COLOR 14: LOCATE 20, 58: PRINT "Auszeit" ELSE stop1% = 1: TIMER ON: COLOR 9: LOCATE 20, 18: PRINT "Auszeit"
        CASE "P": IF PLAYER = 1 THEN plus1% = 10: COLOR 14: LOCATE 20, 58: PRINT "Pluspunkte" ELSE plus2% = 10: COLOR 9: LOCATE 20, 18: PRINT "Pluspunkte"
        CASE "B": IF PLAYER = 1 THEN trans1% = 1: COLOR 14: LOCATE 20, 58: PRINT "Beamer [-]" ELSE trans2% = 1: COLOR 9: LOCATE 20, 18: PRINT "Beamer [TAB]"
        CASE "S": IF PLAYER = 1 THEN COLOR 14: LOCATE 20, 58: PRINT "Sprengsatz": GOSUB spreng ELSE COLOR 9: LOCATE 20, 18: PRINT "Sprengsatz": GOSUB spreng
        END SELECT
        FOR SOUND1% = 440 TO 1000 STEP 80
        SOUND SOUND1%, 500 / 1000
        NEXT SOUND1%
        bonusl% = 0: bonush% = 0: RETURN

ZEIT:
        IF stop1% = 1 AND con2% = 0 THEN COLOR 9: LOCATE 20, 18: PRINT "Normal      "
        IF stop2% = 1 AND con1% = 0 THEN COLOR 14: LOCATE 20, 58: PRINT "Normal      "
        stop1% = 0: stop2% = 0
        BEEP: TIMER OFF: RETURN

beam:
        IF PLAYER = 1 THEN
        LOCATE heldh1%, heldl1%: PRINT " "
        heldh1% = INT(RND * 17) + 2: heldl1% = INT(RND * 78) + 2
        IF heldh1% = feindh% AND heldl1% = feindh% THEN GOSUB beam
        ELSE
        LOCATE heldh2%, heldl2%: PRINT " "
        heldh2% = INT(RND * 17) + 2: heldl2% = INT(RND * 78) + 2
        IF heldh2% = feindh% AND heldl2% = feindh% THEN GOSUB beam
        END IF
        SOUND 600, .9: RETURN
        
spreng:
        FOR SOUND1 = 500 TO 1200 STEP 3
        SOUND SOUND1, .5
        NEXT SOUND1
        RANDOMIZE TIMER: bumm% = INT(RND * 2) + 1
        IF PLAYER = 1 THEN
        IF con2% = 1 THEN bumm% = 2
        IF bumm% = 1 THEN con2% = 1: COLOR 9: LOCATE 20, 18: PRINT "Tot           " ELSE con% = 1
        COLOR 14: LOCATE 20, 58: PRINT "Normal       "
        ELSE
        IF con1% = 1 THEN bumm% = 2
        IF bumm% = 1 THEN con1% = 1: COLOR 14: LOCATE 20, 58: PRINT "Tot           " ELSE con% = 1
        COLOR 9: LOCATE 20, 18: PRINT "Normal       "
        END IF: RETURN
   
ENDE: COLOR 15, 0: END

SUB Rahmen (name1$, name2$, level%)
        IF name1$ = "" AND name2$ = "" THEN GOSUB namen
        COLOR 15: PRINT "ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ"
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ"
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "ฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออน"
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
        LOCATE 19, 40: PRINT "ห": LOCATE 20, 40: PRINT "บ": LOCATE 21, 40: PRINT "บ": LOCATE 22, 40: PRINT "บ": LOCATE 23, 40: PRINT "ส"
        COLOR 1: LOCATE 4, 1: PRINT "ฑ": LOCATE 4, 80: PRINT "ฑ": LOCATE 16, 1: PRINT "ฑ": LOCATE 16, 80: PRINT "ฑ"
        GOTO r

namen:
        FOR wiederh% = 1 TO 500
        RANDOMIZE TIMER: hohek% = INT(RND * 23) + 1: langek% = INT(RND * 80) + 1: farbe% = INT(RND * 15) + 1
        COLOR farbe%: LOCATE hohek%, langek%: PRINT CHR$(4)
        NEXT wiederh%
        COLOR 15: LOCATE 10, 25: PRINT "Geschwindigkeit des Feindes:"
        LOCATE 12, 35: PRINT " Langsam": LOCATE 13, 35: PRINT " Normal": LOCATE 14, 35: PRINT " Schnell"
        COLOR 14: LOCATE 5, 20: INPUT "Spieler 1, dein Name? ", name1$
        LOCATE 7, 20: INPUT "Spieler 2, dein Name? ", name2$
        name1$ = LEFT$(name1$, 11): name2$ = LEFT$(name2$, 11)
        IF name1$ = "" THEN name1$ = "Spieler 1"
        IF name2$ = "" THEN name2$ = "Spieler 2"
        sp% = 1: GOSUB ho
        DO
        COLOR 15, 1: LOCATE 12 + sp%, 35: PRINT stufe$
        SELECT CASE INKEY$
        CASE CHR$(0) + "H": COLOR 15, 0: LOCATE 12 + sp%, 35: PRINT stufe$: sp% = sp% - 1: GOSUB ho
        CASE CHR$(0) + "P": COLOR 15, 0: LOCATE 12 + sp%, 35: PRINT stufe$: sp% = sp% + 1: GOSUB ho
        CASE CHR$(13): sp% = 0: stufe$ = "": COLOR , 0: RETURN
        END SELECT: LOOP
ho:     IF sp% < 0 THEN sp% = 2 ELSE IF sp% > 2 THEN sp% = 0
        IF sp% = 0 THEN stufe$ = " Langsam ": level% = 500
        IF sp% = 1 THEN stufe$ = " Normal  ": level% = 300
        IF sp% = 2 THEN stufe$ = " Schnell ": level% = 100
        RETURN


r: END SUB

SUB Start
        PLAY "mbl4cl8cccl6p8dp8cp6dp6l1e"
        COLOR 14, 4: LOCATE 2, 20: PRINT SPACE$(17); "COLORS"; SPACE$(17)
        COLOR 5, 0: LOCATE 5, 3: PRINT "Ein Spiel fr zwei Personen von DANIELGAMES"
        COLOR 9: LOCATE 7, 3: PRINT "In diesem Spiel "; CHR$(34); "Colors"; CHR$(34); " geht es darum, dem anderem Mitspieler die Punkte"
        LOCATE 8, 3: PRINT "in Form von Kristallen wegzuschnappen. Je nach Farbe ist der Wert der"
        LOCATE 9, 3: PRINT "Kristalle verschieden. Wenn alle Punkte aufgesammelt sind wird der Sieger"
        LOCATE 10, 3: PRINT "der Runde bestimmt. Es werden insgesammt 10 Runden durchgespielt."
        COLOR 10: LOCATE 12, 3: PRINT "Steuerung:": LOCATE 12, 22: PRINT "Spieler 1": LOCATE 12, 50: PRINT "Spieler 2"
        LOCATE 14, 25: PRINT CHR$(24); " (auf)": LOCATE 16, 19: PRINT CHR$(27); " (links)  "; CHR$(26); " (rechts)": LOCATE 18, 25: PRINT CHR$(25); " (ab)"
        LOCATE 14, 53: PRINT "E (auf)": LOCATE 16, 47: PRINT "S (links)  F (rechts)": LOCATE 18, 53: PRINT "D (ab)"
        COLOR 14: LOCATE 18, 65: PRINT "F10 (Ende)"
        COLOR 11: LOCATE 20, 3: PRINT "HINWEIS:   Fr einen flssigen Spielablauf wre es Ratsam, den obersten,"
        LOCATE 21, 14: PRINT "linken Kristall erst als letzten aufzusammeln."
        COLOR 20: LOCATE 23, 30: PRINT "Drcke eine Taste..."
        SLEEP: CLS
        COLOR 15: LOCATE 2, 35: PRINT "GEGENSTNDE"
        COLOR 20: LOCATE 3, 33: PRINT "อออออออออออออออ"
        COLOR 15: LOCATE 5, 3: PRINT CHR$(4); ": 1 Punkt": COLOR 1: LOCATE 5, 20: PRINT CHR$(4); ": 5 Punkte"
        COLOR 2: LOCATE 5, 37: PRINT CHR$(4); ": 10 Punkte": COLOR 3: LOCATE 6, 3: PRINT CHR$(4); ": 20 Punkte"
        COLOR 5: LOCATE 6, 20: PRINT CHR$(4); ": 30 Punkte": COLOR 6: LOCATE 6, 37: PRINT CHR$(4); ": 40 Punkte"
        COLOR 7: LOCATE 7, 3: PRINT CHR$(4); ": 50 Punkte": COLOR 8: LOCATE 7, 20: PRINT CHR$(4); ": 60 Punkte"
        COLOR 9: LOCATE 7, 37: PRINT CHR$(4); ": 70 Punkte": COLOR 10: LOCATE 8, 3: PRINT CHR$(4); ": 80 Punkte"
        COLOR 11: LOCATE 8, 20: PRINT CHR$(4); ": 90 Punkte": COLOR 12: LOCATE 8, 37: PRINT CHR$(4); ": 100 Punkte"
        COLOR 13: LOCATE 9, 3: PRINT CHR$(4); ": 110 Punkte": COLOR 14: LOCATE 9, 20: PRINT CHR$(4); ": 120 Punkte"
        COLOR 4: LOCATE 9, 37: PRINT CHR$(4); ": 150 Punkte"
        COLOR 15: LOCATE 12, 3: PRINT "U:  Dieses Icon macht den Spieler unbesiegbar gegenber dem Computerfeind."
        LOCATE 13, 3: PRINT "T:  Fr zehn Sekunden stehen die feindlichen Spieler still."
        LOCATE 14, 3: PRINT "B:  Transportiert den Spieler an irgendeinen Ort. (Spieler 1 drckt [-],"
        LOCATE 15, 7: PRINT "Spieler 2 drckt [TABULATOR])"
        LOCATE 16, 3: PRINT "S:  Zerst”rt den feindlichen, menschlichen Spieler oder den Computergegner."
        LOCATE 17, 3: PRINT "P:  Zhlt fr jeden eingesammelten Kristall 10 Punkte dazu."
        COLOR 10: LOCATE 19, 3: PRINT CHR$(2): COLOR 15
        LOCATE 19, 4: PRINT ":  Dieses Computergesteuerte Mnnchen versucht, die menschlichen"
        LOCATE 20, 7: PRINT "Spieler zu zerst”ren. Der Erwischte muss die Runde aussetzen."
        COLOR 1: LOCATE 21, 3: PRINT CHR$(177): COLOR 15
        LOCATE 21, 4: PRINT ":  Diese Wandfelder beamen zum Feld auf der anderen Seite."
        
        COLOR 20: LOCATE 23, 30: PRINT "Drcke eine Taste..."
        SLEEP: DO: LOOP UNTIL INKEY$ = "": COLOR 14
       
END SUB

