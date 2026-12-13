DECLARE SUB KAMPF ()
DECLARE SUB CHARAKTERE ()
DECLARE SUB RAHMEN ()
        CLS : SCREEN 8
        ON KEY(10) GOSUB ENDE: KEY(10) ON
        CALL RAHMEN: CALL CHARAKTERE
        
LOSCHEN:
        FOR SPALTE = 2 TO 20
        IF SPALTE = 14 THEN SPALTE = 15 ELSE IF SPALTE = 16 THEN SPALTE = 17
        LOCATE SPALTE, 2: PRINT SPACE$(78)
        NEXT SPALTE': RETURN

ENDE: END

SUB CHARAKTERE : CHARAKTER% = 1

REDEN:
        ON CHARAKTER% GOTO Soldat

f:      LOCATE 15, 2: PRINT SPACE$(78)
        COLOR farbep%: LOCATE 15, 3: PRINT satzp$: SLEEP 2: DO: LOOP UNTIL INKEY$ = ""
        IF wut% = 1 THEN wut% = 0: LOCATE 15, 3: PRINT SPACE$(77): CALL KAMPF
        COLOR 5: IF angriff% = 1 THEN LOCATE 17, 10: PRINT "5) Schlag zu"
        COLOR 6: LOCATE 19, 3: PRINT "1) "; satzh1$: IF satzeh% > 1 THEN LOCATE 20, 3: PRINT "2) "; satzh2$
        IF satzeh% > 2 THEN LOCATE 21, 3: PRINT "3) "; satzh3$: IF satzeh% > 3 THEN LOCATE 22, 3: PRINT "4) "; satzh4$
        DO: SELECT CASE INKEY$
        CASE CHR$(49): satz% = 1: satzh$ = satzh1$: EXIT DO
        CASE CHR$(50): IF satzeh% > 1 THEN satz% = 2: satzh$ = satzh2$: EXIT DO
        CASE CHR$(51): IF satzeh% > 2 THEN satz% = 3: satzh$ = satzh3$: EXIT DO
        CASE CHR$(52): IF satzeh% > 3 THEN satz% = 3: satzh$ = satzh4$: EXIT DO
        'CASE CHR$(53): IF angriff% = 1 THEN angriff% = 0: CALL KAMPF
        END SELECT: LOOP
        LOCATE 17, 3: PRINT SPACE$(77): LOCATE 19, 3: PRINT SPACE$(77): LOCATE 20, 3: PRINT SPACE$(77): LOCATE 21, 3: PRINT SPACE$(77): LOCATE 22, 3: PRINT SPACE$(77)
        COLOR 15: LOCATE 15, 3: PRINT SPACE$(77): LOCATE 15, 3: PRINT satzh$: SLEEP 2
        RETURN

               
Soldat:
        farbep% = 5: satzp$ = "HALT! Das ist Sperrgebiet. Haben sie einen Passierschein?"
        angriff% = 1: satzh1$ = "Wer, ich?": satzh2$ = "NatÅrlich. Hier.": satzh3$ = "Den brauch ich nicht.": satzh4$ = "Beherrschen sie sich!": satzeh% = 4
        GOSUB f
        SELECT CASE satz%
        CASE 1: satzp$ = "Sie jÑmmerlicher Waschlappen! Ich werde keine Zeit mit ihnen verschwenden!": wut% = 1
        END SELECT: GOSUB f

END SUB

SUB KAMPF

        COLOR 6: LOCATE 17, 3: PRINT "Jessco:  Gesundheit:": LOCATE 20, 3: PRINT feind$: LOCATE 20, 12: PRINT "Gesundheit:"
        LOCATE 18, 17: PRINT "Kraft:": LOCATE 21, 17: PRINT "Kraft:"
        feindges% = 320: heldges% = 320: heldkraft% = 30: feindkraft% = 300
        LINE (180, 129)-(feindges% + 180, 134), 10, BF
        LINE (180, 153)-(heldges% + 180, 158), 10, BF
        
        LINE (180, 161)-(feindkraft% + 180, 166), 1, BF
        SLEEP
        DO
        SELECT CASE INKEY$
        CASE CHR$(51): schlag% = 1: GOSUB feindges
        CASE CHR$(54): schlag% = 2: GOSUB feindges
        CASE CHR$(57): schlag% = 3: GOSUB feindges
        END SELECT

heldges:
        IF feindkraft% < 5 THEN RETURN
        heldges% = heldges% - feindkraft%: feindkraft% = 0
        SOUND 200, .5
        LINE (heldges% + 181, 129)-(heldges% + 181, 134), 0, BF
        LINE (feindkraft% + 181, 161)-(feindkraft% + 181, 166), 0, BF
        IF heldges% < 0 THEN END ELSE RETURN

feindges:

        IF heldkraft% < 5 THEN RETURN
        feindges% = feindges% - heldkraft%: heldkraft% = 0
        SOUND 200, .5
        LINE (feindges% + 181, 153)-(feindges% + 181, 158), 0, BF
        LINE (heldkraft% + 181, 137)-(heldkraft% + 181, 142), 0, BF
        IF feindges% < 0 THEN END ELSE RETURN

heldplus:

        IF heldkraft% < 0 THEN heldkraft% = 0
        LINE (180, 137)-(heldkraft% + 180, 142), 1, BF: RETURN

feindplus:

        IF feindkraft% < 0 THEN feindkraft% = 0
        LINE (180, 161)-(feindkraft% + 180, 166), 1, BF: RETURN

        END
END SUB

SUB RAHMEN
        COLOR 15: LOCATE 14, 1: PRINT "⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø"
        COLOR 1: LOCATE 15, 1: PRINT "€": LOCATE 15, 80: PRINT "€": COLOR 15
        LOCATE 16, 1: PRINT "√ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥"
        LOCATE 17, 1: PRINT "≥": LOCATE 17, 80: PRINT "≥": LOCATE 18, 1: PRINT "≥": LOCATE 18, 80: PRINT "≥"
        LOCATE 19, 1: PRINT "≥": LOCATE 19, 80: PRINT "≥": LOCATE 20, 1: PRINT "≥": LOCATE 20, 80: PRINT "≥"
        LOCATE 21, 1: PRINT "≥": LOCATE 21, 80: PRINT "≥": LOCATE 22, 1: PRINT "≥": LOCATE 22, 80: PRINT "≥"
        LOCATE 23, 1: PRINT "¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ"
       
END SUB

