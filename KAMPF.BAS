        CLS : SCREEN 8: CLEAR , , 4000: ON KEY(10) GOSUB ENDE: KEY(10) ON
1       GOSUB feindw
        LOCATE 16, 2: PRINT "Jessco:": LOCATE 20, 2: PRINT feind$
        gesh% = 350: starkeh% = 50: erholungh% = 4: maxh% = starkeh%: max% = starke%: GOSUB pluskraft
        LINE (80, 120)-(gesh% + 80, 127), 10, BF
        LINE (80, 152)-(ges% + 80, 159), 10, BF
        GOSUB farbe: SLEEP
        DO: RANDOMIZE TIMER: schnelld% = INT(RND * 4000) + 5000: FOR wiederh% = 1 TO schnelld% + schnell
k:      SELECT CASE INKEY$
        CASE CHR$(51): schlag% = 1: GOSUB minus
        CASE CHR$(54): schlag% = 2: GOSUB minus
        CASE CHR$(57): schlag% = 3: GOSUB minus
        CASE CHR$(27): GOTO 1
        END SELECT: durchgang% = durchgang% + 1
        IF durchgang% = 1500 THEN GOSUB pluskraft: durchgang% = 0
        NEXT wiederh%
        GOSUB minush: LOOP
                                                                
minush:
        SOUND 170, .05
        LINE (gesh% + 80, 127)-(gesh% + 80 - starke%, 120), 0, BF
        gesh% = gesh% - starke%: LOCATE 16, 2: PRINT "Jessco:"
        starke% = 0: GOSUB farbe
        IF gesh% < 1 THEN PLAY "mfl10<bbbbaaaal2g>": SLEEP: GOTO 1 ELSE IF starke% < 0 THEN starke% = 0
        LINE (starke% + 500, 167)-(starke% + 80, 174), 0, BF
        RETURN

minus:
        RANDOMIZE TIMER: wehr% = INT(RND * abwehr%) + 1
        IF wehr% <> 1 OR starkeh% < 10 THEN GOTO k
        IF schlag% = schwach% THEN minus% = 5
        SOUND 170, .05
        LINE (ges% + 500, 152)-(ges% + 80 - starkeh% - minus%, 159), 0, BF
        ges% = ges% - starkeh%: ges% = ges% - minus%: LOCATE 20, 2: PRINT feind$
        starkeh% = 0: GOSUB farbe
        IF ges% < 1 THEN PLAY "mfl10<bbbbaaaal2g>": SLEEP: GOTO 1 ELSE IF starkeh% < 0 THEN starkeh% = 0
        minus% = 0
        LINE (starkeh% + 500, 135)-(starkeh% + 80, 142), 0, BF
        RETURN

pluskraft:
        IF starkeh% < maxh% - erholungh% - 1 THEN starkeh% = starkeh% + erholungh% ELSE starkeh% = maxh%
        IF starke% < max% - erholung% - 1 THEN starke% = starke% + erholung% ELSE starke% = max%
        LINE (80, 135)-(starkeh% + 80, 142), 1, BF
        LINE (80, 167)-(starke% + 80, 174), 1, BF
        RETURN

farbe:
        IF ges% < 121 AND ges% > 50 THEN LINE (ges% + 80, 152)-(80, 159), 14, BF
        IF ges% < 51 AND ges% > 0 THEN LINE (ges% + 80, 152)-(80, 159), 4, BF
        IF gesh% < 121 AND gesh% > 50 THEN LINE (gesh% + 80, 120)-(80, 127), 14, BF
        IF gesh% < 51 AND gesh% > 0 THEN LINE (gesh% + 80, 120)-(80, 127), 4, BF
        RETURN

feindw:
        LOCATE 8, 32: PRINT "W„hle deinen Gegner:"
        LOCATE 10, 25: PRINT "1) Otto              2) Hans"
        LOCATE 11, 25: PRINT "3) Kunz              4) Arnold Wurzenkiker"
        LOCATE 12, 25: PRINT "5) Roboter D-33/B    6) Klunga"
        LOCATE 13, 25: PRINT "7) Break!            8) Klubba"
        LOCATE 15, 1: PRINT SPACE$(640)
        DO: LOOP UNTIL INKEY$ = ""
        DO: wahl$ = INKEY$: SELECT CASE wahl$
        CASE CHR$(49): feind$ = "Otto:": starke% = 30: ges% = 250: abwehr% = 2: erholung% = 5: schwach% = 3: schnell% = 100: RETURN
        CASE CHR$(50): feind$ = "Hans:": starke% = 50: ges% = 350: abwehr% = 5: erholung% = 4: schwach% = 2: schnell% = 20: RETURN
        CASE CHR$(51): feind$ = "Kunz:": starke% = 20: ges% = 500: abwehr% = 2: erholung% = 6: schwach% = 1: schnell% = 5: RETURN
        CASE CHR$(52): feind$ = "Arnold:": starke% = 100: ges% = 540: abwehr% = 7: erholung% = 12: schwach% = 1: schnell% = 10: RETURN
        CASE CHR$(53): feind$ = "D-33/B:": starke% = 20: ges% = 350: abwehr% = 15: erholung% = 4: schwach% = 0: schnell% = 10: RETURN
        CASE CHR$(54): feind$ = "Klunga:": starke% = 30: ges% = 300: abwehr% = 1: erholung% = 10: schwach% = 3: schnell% = 30: RETURN
        CASE CHR$(55): feind$ = "Break!:": starke% = 100: ges% = 350: abwehr% = 2: erholung% = 10: schwach% = 0: schnell% = 20: RETURN
        CASE CHR$(56): feind$ = "Klubba:": starke% = 200: ges% = 540: abwehr% = 5: erholung% = 20: schwach% = 0: schnell% = 5: RETURN
        END SELECT: LOOP
        
ENDE: END
                                    

