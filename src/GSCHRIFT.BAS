DECLARE SUB rahmen ()
        CLS : CALL rahmen: lange% = 1: GOSUB tabu
menue:
        DO: SELECT CASE INKEY$
        CASE CHR$(13): GOSUB leiste
        CASE CHR$(9): lange% = lange% + 1: GOSUB tabu
        CASE CHR$(27): END
        END SELECT: LOOP

tabu:
        IF lange% = 1 THEN COLOR 15, 0: LOCATE 2, 39: PRINT " Schreiben ": COLOR 15, 1: LOCATE 2, 3: PRINT " Datei "
        IF lange% = 2 THEN COLOR 15, 0: LOCATE 2, 3: PRINT " Datei ": COLOR 15, 1: LOCATE 2, 14: PRINT " Bearbeiten "
        IF lange% = 3 THEN COLOR 15, 0: LOCATE 2, 14: PRINT " Bearbeiten ": COLOR 15, 1: LOCATE 2, 29: PRINT " Hilfe "
        IF lange% = 4 THEN COLOR 15, 0: LOCATE 2, 29: PRINT " Hilfe ": COLOR 15, 1: LOCATE 2, 39: PRINT " Schreiben "
        IF lange% = 5 THEN lange% = 1: GOSUB tabu
        RETURN

schreib:
        COLOR 15, 0: LOCATE 4, 3
        INPUT "", satz$: GOSUB umwand
        RETURN

leiste:
        SELECT CASE lange%
        CASE 4: GOSUB schreib
        END SELECT: RETURN

umwand:
        IF LEN(satz$) > 76 THEN
        satz$ = LEFT$(satz$, 76): COLOR 10: LOCATE 4, 79: PRINT " บ"
        LOCATE 5, 1: PRINT CHR$(186); SPACE$(78); CHR$(186)
        LOCATE 6, 1: PRINT CHR$(186); SPACE$(78); CHR$(186)
        LOCATE 7, 1: PRINT CHR$(186); SPACE$(78); CHR$(186)
        END IF

        END

SUB rahmen
        COLOR 10
        PRINT "ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
        COLOR 15: LOCATE 2, 4: PRINT "Datei": LOCATE 2, 15: PRINT "Bearbeiten": LOCATE 2, 30: PRINT "Hilfe": LOCATE 2, 40: PRINT "Schreiben"
        LOCATE 3, 3: PRINT "ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ"
END SUB

