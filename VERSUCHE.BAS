        ON KEY(10) GOSUB ENDE: KEY(10) ON
        CLS : heldl% = 3: heldh% = 15
        DO
        IF fall$ = "ON" AND fall% < 500 THEN fall% = fall% + 1
        COLOR 14: LOCATE heldh%, heldl%: PRINT CHR$(2)
        SELECT CASE INKEY$
        CASE CHR$(0) + "K": richtung$ = "W": GOSUB SICHERUNG
        CASE CHR$(0) + "M": richtung$ = "O": GOSUB SICHERUNG
        CASE CHR$(118): sprung$ = "ON"
        END SELECT
        IF fall% = 500 THEN heldh% = heldh% + 1: fall% = 0
        IF heldh% = 19 THEN BEEP: END
        LOOP

SICHERUNG:
        LOCATE heldh%, heldl%: PRINT " "
        SELECT CASE richtung$
        CASE "W": ort% = SCREEN(heldh%, heldl% - 1): GOSUB GEGENSTAND
                  IF sicher$ = "NO" THEN sicher$ = "": RETURN ELSE heldl% = heldl% - 1
        CASE "O": ort% = SCREEN(heldh%, heldl% + 1): GOSUB GEGENSTAND
                  IF sicher$ = "NO" THEN sicher$ = "": RETURN ELSE heldl% = heldl% + 1
        END SELECT
        IF SCREEN(heldh% + 1, heldl%) = 32 THEN fall$ = "ON" ELSE fall% = 0: fall$ = ""
        RETURN

GEGENSTAND:      
        IF ort% <> 32 THEN sicher$ = "NO": RETURN
        
ENDE: END

