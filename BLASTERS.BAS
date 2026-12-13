DECLARE SUB Rahmen (zeichen$, Vorderfarbe%, Hinterfarbe%)
       
        CLEAR , , 2000: ON KEY(10) GOSUB ENDE: KEY(10) ON
        Heldh% = 1: Heldl% = 1
        Vorderfarbe% = 10: Hinterfarbe% = 10: zeichen$ = CHR$(6)
        CLS : CALL Rahmen(zeichen$, Vorderfarbe%, Hinterfarbe%)
        DO
        COLOR 14, Hinterfarbe%: LOCATE Heldh%, Heldl%: PRINT CHR$(2)
        SELECT CASE INKEY$
        CASE CHR$(0) + "H": Ort% = SCREEN(Heldh% - 1, Heldl%): GOSUB Hindernis: Richtung$ = "N": EXIT DO
        CASE CHR$(0) + "P": Ort% = SCREEN(Heldh% + 1, Heldl%): GOSUB Hindernis: Richrung$ = "S": EXIT DO
        CASE CHR$(0) + "K": Ort% = SCREEN(Heldh%, Heldl% - 1): GOSUB Hindernis: Richtung$ = "W": EXIT DO
        CASE CHR$(0) + "M": Ort% = SCREEN(Heldh%, Heldl% + 1): GOSUB Hindernis: Richtung$ = "O": EXIT DO
        END SELECT

Hindernis:

        IF Ort% = 32 THEN RETURN
        IF Ort% = 4 THEN Kristall% = Kristall% - 1:

ENDE: END

SUB Rahmen (zeichen$, Vorderfarbe%, Hinterfarbe%)

        COLOR Vorderfarbe%, Hinterfarbe%
        FOR wiederh% = 1 TO 80
        LOCATE 1, wiederh%: PRINT zeichen$: LOCATE 19, wiederh%: PRINT zeichen$
        NEXT wiederh%
        FOR wiederh1% = 2 TO 18: FOR wiederh2% = 1 TO 80
        IF wiederh2% / 2 <> FIX(wiederh2% / 2) THEN IF wiederh1% / 2 <> FIX(wiederh1% / 2) THEN LOCATE wiederh1%, wiederh2%: PRINT zeichen$ ELSE LOCATE wiederh1%, 1: PRINT zeichen$; SPACE$(78); zeichen$
        IF wiederh2% / 2 = FIX(wiederh2% / 2) AND wiederh2% <> 80 THEN LOCATE wiederh1%, wiederh2%: PRINT " "
        IF wiederh2% = 80 THEN LOCATE wiederh1%, wiederh2%: PRINT zeichen$
        NEXT wiederh2%: NEXT wiederh1%
        FOR wiederh% = 1 TO 100
        DO: RANDOMIZE TIMER: Hohe% = INT(RND * 16) + 2: Lange% = INT(RND * 78) + 2
        LOOP UNTIL SCREEN(Hohe%, Lange%) = 32 AND Hohe% <> 1 AND Lange% <> 1
        COLOR 14: LOCATE Hohe%, Lange%: PRINT CHR$(4)
        NEXT wiederh%

END SUB

