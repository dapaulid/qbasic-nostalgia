
DECLARE SUB rahmen ()
        eisen% = 50: glas% = 50: titan% = 30: metall% = 60

titel:  CLS : CALL rahmen
        COLOR 3: LOCATE 2, 35: PRINT "* ALLMACHT *": LOCATE 3, 33: PRINT "ออออออออออออออออ"
        COLOR 10: LOCATE 6, 4: PRINT "Bauen...": LOCATE 6, 20: PRINT "Bauauftrag:": LOCATE 6, 55: PRINT "Beendet in     Tagen": LOCATE 7, 4: PRINT "๎"
        COLOR 11: LOCATE 8, 20: PRINT "Erforsche :": LOCATE 8, 55: PRINT "Beendet in     Tagen"
        COLOR 4: LOCATE 10, 20: PRINT "Mitteilung:"
        COLOR 6: LOCATE 15, 1: PRINT "ฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออน"
        COLOR 14: LOCATE 17, 4: PRINT "Vergangene Tage:          Zeit vergehen lassen...": LOCATE 18, 30: PRINT "๎"
        COLOR 5: LOCATE 19, 4: PRINT "Material:": LOCATE 19, 15: COLOR 12: PRINT "Eisen:       Glas:       Titan:       Metall:"
        COLOR 10: LOCATE 21, 15: PRINT "Wirtschaft...     [ESC] = Ende": LOCATE 22, 15: PRINT "๎"
        COLOR 5: LOCATE 19, 21: PRINT eisen%: LOCATE 19, 33: PRINT glas%: LOCATE 19, 46: PRINT titan%: LOCATE 19, 60: PRINT metall%
        DO: SELECT CASE INKEY$
        CASE CHR$(27): END
        CASE CHR$(119): GOSUB wirtschaft
        END SELECT: LOOP

wirtschaft:
        CLS : CALL rahmen
        COLOR 3: LOCATE 2, 35: PRINT "Wirtschaft": LOCATE 3, 33: PRINT "๎๎๎๎๎๎๎๎๎๎๎๎๎๎"
        COLOR 1: LOCATE 5, 4: PRINT "Industrie pro Tag:": LOCATE 5, 27: PRINT "Energieleistung /Tag:": LOCATE 5, 53: PRINT "Energieverbrauch /Tag:"
        COLOR 13: LOCATE 9, 4: PRINT "Wachstum:": LOCATE 9, 18: PRINT "Bev”lkerung:": LOCATE 9, 38: PRINT "Verfgbar:": LOCATE 9, 55: PRINT "Platz:"
        COLOR 10: LOCATE 7, 4: PRINT "Forschung pro Tag:": COLOR 14: LOCATE 7, 31: PRINT "Planeten”kologie:": COLOR 12: LOCATE 7, 55: PRINT "Schilde:"
        COLOR 5: LOCATE 5, 22: PRINT industrie%: LOCATE 5, 48: PRINT energiel%: LOCATE 5, 75: PRINT energiev%
        LOCATE 7, 22: PRINT forschung%: LOCATE 7, 48: PRINT oko%: LOCATE 7, 63: PRINT schild%
        LOCATE 9, 13: PRINT wachstum%: LOCATE 9, 30: PRINT bevolkerung%: LOCATE 9, 48: PRINT verfugbar%: LOCATE 9, 61: PRINT platz%
        DO: LOOP WHILE INKEY$ = ""
        GOTO titel

SUB bauen
CLS : CALL rahmen
COLOR 11: LOCATE 2, 37: PRINT "Bauen": LOCATE 3, 35: PRINT "๎๎๎๎๎๎๎๎๎": COLOR 14
LOCATE 5, 4


END SUB

SUB rahmen
        COLOR 6
        PRINT "ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ":
        PRINT "ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
END SUB

