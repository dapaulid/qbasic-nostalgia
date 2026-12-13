
0       ON KEY(10) GOSUB ENDE: KEY(10) ON: ON ERROR GOTO Fehler
        Option$ = "": GOSUB Titel: LOCATE 5, 3: PRINT "MENљ:  1) Addition         2) Subtraktion"
                           LOCATE 6, 10: PRINT "3) Multiplikation   4) Division"
                           LOCATE 7, 10: PRINT "5) Q-Wurzel         6) 8-System (Oktal)"
                           LOCATE 8, 10: PRINT "7) Hexadezimal"
        DO: LOCATE 20, 30: INPUT "Deine Wahl: ", Wahl$: IF Wahl$ = "0" THEN END
        LOOP UNTIL Wahl$ <> "" AND VAL(Wahl$) <= 7: Wahl% = VAL(Wahl$)
        ON Wahl% GOTO Addition, Subtraktion, Multiplikation, Division, Wurzel, Oktal, Hex

Addition:

        Option$ = "ADDITION": GOSUB Titel: DO: GOSUB Zahlinput: DO: LOCATE 7, 3: INPUT "Additor eingeben> ", add$
        LOOP UNTIL VAL(add$): LOCATE 9, 3: PRINT "Ergebnis:"; Zahl + VAL(add$); : GOSUB Weiter: LOOP

Subtraktion:

        Option$ = "SUBTRAKION": GOSUB Titel: DO: GOSUB Zahlinput: DO: LOCATE 7, 3: INPUT "Subtraktor eingeben> ", sub$
        LOOP UNTIL VAL(sub$): LOCATE 9, 3: PRINT "Ergebnis:"; Zahl - VAL(sub$); : GOSUB Weiter: LOOP

Multiplikation:

        Option$ = "MULTIPLIKATION": GOSUB Titel: DO: GOSUB Zahlinput: DO: LOCATE 7, 3: INPUT "Multiplikator eingeben> ", mul$
        LOOP UNTIL VAL(mul$): LOCATE 9, 3: PRINT "Ergebnis:"; Zahl * VAL(mul$); : GOSUB Weiter: LOOP

Division:

        Option$ = "DIVISION": GOSUB Titel: DO: GOSUB Zahlinput: DO: LOCATE 7, 3: INPUT "Divisor eingeben> ", div$
        LOOP UNTIL VAL(div$): LOCATE 9, 3: PRINT "Ergebnis:"; Zahl / VAL(div$); : GOSUB Weiter: LOOP

Wurzel:

        Option$ = "QUADRATWURZEL": GOSUB Titel: DO: GOSUB Zahlinput: LOCATE 7, 3: PRINT "Ergebnis:"; SQR(Zahl); : GOSUB Weiter: LOOP

Oktal:

        Option$ = "OKTAL": GOSUB Titel: DO: GOSUB Zahlinput: LOCATE 7, 3: PRINT "In Oktal: "; OCT$(Zahl); : GOSUB Weiter: LOOP

Hex:
        Option$ = "HEXADEZIMAL": GOSUB Titel: DO: GOSUB Zahlinput: LOCATE 7, 3: PRINT "In Hexadezimal: "; HEX$(Zahl); : GOSUB Weiter: LOOP

Zahlinput:

        DO: LOCATE 5, 3: INPUT "Zahl eingeben> ", Zahl$
        LOOP UNTIL VAL(Zahl$): Zahl = VAL(Zahl$)
        RETURN

Fehler:

        BEEP: LOCATE 9, 3: PRINT "Zahl zu hoch. Taste...": SLEEP: GOTO 0

Titel:
        CLS : SCREEN 9: COLOR 15, 1
        LOCATE 2, 29: PRINT "* HILFSPROGRAMM *"; : IF Option$ = "" THEN PRINT "    DANIEL PAULI" ELSE PRINT ": "; Option$
        LOCATE 3, 28: PRINT "ооооооооооооооооооо"
        RETURN

Weiter:
        PRINT " Weiterer Eintrag? (J/N)"
        DO: DO: a$ = INKEY$: LOOP WHILE a$ = ""
        IF a$ = "j" OR a$ = "J" THEN GOSUB Titel: RETURN
        IF a$ = "n" OR a$ = "N" THEN GOTO 0
        LOOP


ENDE: END

