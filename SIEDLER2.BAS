DECLARE SUB Bau (SPEED, mannh%, mannl%, holz%, stein%, a$)
DECLARE SUB Start (SPEED)
DECLARE SUB Rahmen ()
DECLARE SUB Feld ()
       
        LOCATE , , 0: CLS : VIEW PRINT 1 TO 25: SCREEN 0: ON KEY(10) GOSUB ENDE: KEY(10) ON
        CLS : CALL Start(SPEED): CALL Rahmen: CALL Feld
        mannh1% = 2: mannl1% = 2: mannh2% = 19: mannl2% = 79: x1% = mannh1% + 1: y1% = mannl1%: x2% = mannh2% - 1: y2% = mannl2%: last1$ = "(Nichts)": last2$ = "(Nichts)": GOSUB anzeige
        name1$ = "Daniel": name2$ = "Pauli"
        COLOR 6, 0: LOCATE 22, 3: PRINT name1$: LOCATE 22, 43: PRINT name2$
s:      DO: COLOR 14, 10: LOCATE mannh1%, mannl1%: PRINT CHR$(2): COLOR 8, 10: LOCATE mannh2%, mannl2%: PRINT CHR$(2)
        DO: a$ = INKEY$
        IF schlag1% <> 0 THEN s1 = s1 + 1: IF s1 = SPEED THEN PLAYER = 1: GOSUB schlag: s1 = 0
        IF schlag2% <> 0 THEN s2 = s2 + 1: IF s2 = SPEED THEN PLAYER = 1: GOSUB schlag: s2 = 0
        LOOP WHILE a$ = ""
        SELECT CASE a$
        CASE CHR$(0) + ";": CALL Bau(SPEED, mannh%, mannl%, holz%, stein%, a$)
        CASE "1": IF SCREEN(x%, y%) = 32 THEN COLOR 14, 10: LOCATE x%, y%: PRINT CHR$(176)
        CASE CHR$(0) + "H": PLAYER = 14
                            x1% = mannh1% - 1: x% = mannh1% - 1: y% = mannl1%: y1% = mannl1%
                            mannh% = mannh1%: mannl% = mannl1%: GOSUB check: mannh1% = mannh1% - 1
                            x1% = mannh1% - 1: x% = mannh1% - 1: y% = mannl1%: y1% = mannl1%
                           
        CASE CHR$(0) + "P": PLAYER = 14
                            x1% = mannh1% + 1: x% = mannh1% + 1: y% = mannl1%: y1% = mannl1%
                            mannh% = mannh1%: mannl% = mannl1%: GOSUB check: mannh1% = mannh1% + 1
                            x1% = mannh1% + 1: x% = mannh1% + 1: y% = mannl1%: y1% = mannl1%
                           
        CASE CHR$(0) + "K": PLAYER = 14
                            x1% = mannh1%: x% = mannh1%: y1% = mannl1% - 1: y% = mannl1% - 1
                            mannh% = mannh1%: mannl% = mannl1%: GOSUB check: mannl1% = mannl1% - 1
                            x1% = mannh1%: x% = mannh1%: y1% = mannl1% - 1: y% = mannl1% - 1
                           
        CASE CHR$(0) + "M": PLAYER = 14
                            x1% = mannh1%: x% = mannh1%: y% = mannl1% + 1: y1% = mannl1% + 1
                            mannh% = mannh1%: mannl% = mannl1%: GOSUB check: mannl1% = mannl1% + 1
                            x1% = mannh1%: x% = mannh1%: y% = mannl1% + 1: y1% = mannl1% + 1

        CASE "e":           PLAYER = 8
                            x2% = mannh2% - 1: x% = mannh2% - 1: y2% = mannl2%: y% = mannl2%
                            mannh% = mannh2%: mannl% = mannl2%: GOSUB check: mannh2% = mannh2% - 1
                            x2% = mannh2% - 1: x% = mannh2% - 1: y2% = mannl2%: y% = mannl2%

        CASE "d":           PLAYER = 8
                            x2% = mannh2% + 1: x% = mannh2% + 1: y2% = mannl2%: y% = mannl2%
                            mannh% = mannh2%: mannl% = mannl2%: GOSUB check: mannh2% = mannh2% + 1
                            x2% = mannh2% + 1: x% = mannh2% + 1: y2% = mannl2%: y% = mannl2%

        CASE "s":           PLAYER = 8
                            x2% = mannh2%: x% = mannh2%: y2% = mannl2% - 1: y% = mannl2% - 1
                            mannh% = mannh2%: mannl% = mannl2%: GOSUB check: mannl2% = mannl2% - 1
                            x2% = mannh2%: x% = mannh2%: y2% = mannl2% - 1: y% = mannl2% - 1

        CASE "f":           PLAYER = 8
                            x2% = mannh2%: x% = mannh2%: y2% = mannl2% + 1: y% = mannl2% + 1
                            mannh% = mannh2%: mannl% = mannl2%: GOSUB check: mannl2% = mannl2% + 1
                            x2% = mannh2%: x% = mannh2%: y2% = mannl2% + 1: y% = mannl2% + 1
                          
                           
        CASE CHR$(32): PLAYER = 14: GOSUB aktion: CASE "r": PLAYER = 8: GOSUB aktion

        CASE "w": PLAYER = 8: GOSUB abstellen: CASE "0": PLAYER = 14: GOSUB abstellen
                           
        END SELECT: LOOP

check:
        IF PLAYER = 14 THEN mannh% = mannh1%: mannl% = mannl1%: last$ = last1$ ELSE last$ = last2$: mannh% = mannh2%: mannl% = mannl2%
        SELECT CASE SCREEN(x%, y%)
        CASE 32: CASE 254: IF last$ = "(Nichts)" THEN last$ = "Stein": GOSUB anzeige ELSE GOTO s
        CASE 66: GOSUB haus
        CASE 111: IF last$ = "(Nichts)" THEN last$ = "Brot": GOSUB anzeige ELSE GOTO s
        CASE 35: IF last$ = "(Nichts)" THEN last$ = "Weizen": GOSUB anzeige ELSE GOTO s
        CASE 173: IF last$ = "(Nichts)" THEN last$ = "Wasser": GOSUB anzeige ELSE GOTO s
        CASE 19: IF last$ = "(Nichts)" THEN last$ = "Holz": GOSUB anzeige ELSE GOTO s
        CASE 4:
                 IF last$ = "(Nichts)" THEN
                 a% = SCREEN(x%, y%, 1)
                 IF a% = 32 THEN last$ = "Kohle" ELSE IF a% = 36 THEN last$ = "Eisen" ELSE IF a% = 46 THEN last$ = "Gold"
                 GOSUB anzeige
                 ELSE
                 GOTO s
                 END IF

        CASE 255:
                 COLOR 14, 10: LOCATE mannh%, mannl%: PRINT CHR$(32)
                 IF last$ = "Holz" THEN holz% = holz% + 1 ELSE IF last$ = "Stein" THEN stein% = stein% + 1
                 IF last$ = "Eisen" THEN eisen% = eisen% + 1 ELSE IF last$ = "Kohle" THEN kohle% = kohle% + 1
                 IF last$ = "Gold" THEN gold% = gold% + 1 ELSE IF last$ = "Weizen" THEN weizen% = weizen% + 1
                 IF last$ = "Brot" THEN brot% = brot% + 1
                 IF last$ <> "Wasser" THEN last$ = "(Nichts)": GOSUB anzeige
                 FOR b = 1 TO SPEED * 4: NEXT b: LOCATE mannh%, mannl%: PRINT CHR$(2): DO: LOOP UNTIL INKEY$ = "": GOTO s

        CASE ELSE: GOTO s
        END SELECT: COLOR 0, 10: LOCATE mannh%, mannl%: PRINT CHR$(32):
        IF PLAYER = 14 THEN last$ = last1$ ELSE last$ = last2$
        RETURN

anzeige:

        IF last$ = "" THEN last$ = "(Nichts)"
        IF PLAYER = 14 THEN last1$ = last$ ELSE last2$ = last$
        COLOR 8, 0: LOCATE 23, 12: PRINT SPACE$(10): LOCATE 23, 52: PRINT SPACE$(10)
        LOCATE 23, 12: PRINT last1$: LOCATE 23, 52: PRINT last2$
        RETURN

aktion:

        IF PLAYER = 14 THEN x% = x1%: y% = y1%: mannh% = mannh1%: mannl% = mannl1% ELSE x% = x2%: y% = y2%: mannh% = mannh2%: mannl% = mannl2%
        IF x% = mannh% + 1 AND y% = mannl% + 1 OR x% = mannh% - 1 AND y% = mannl% - 1 THEN a$ = CHR$(92)
        IF x% = mannh% + 1 AND y% = mannl% - 1 OR x% = mannh% - 1 AND y% = mannl% + 1 THEN a$ = CHR$(47)
        IF x% = mannh% AND y% = mannl% - 1 OR y% = mannl% + 1 THEN a$ = CHR$(196)
        IF y% = mannl% AND x% = mannh% - 1 OR x% = mannh% + 1 THEN a$ = CHR$(179)
       
        COLOR , 10: LOCATE x%, y%: d% = SCREEN(x%, y%)
        SELECT CASE SCREEN(x%, y%)

        CASE 6: c% = 10: GOSUB schlag: COLOR 6: PRINT CHR$(19)
        CASE 219, 223, 220:
                            IF SCREEN(x%, y%, 1) = 38 THEN
                            c% = 6: GOSUB schlag
                            a% = INT(RND * 5) + 1
                            IF a% = 1 THEN COLOR 8: PRINT CHR$(254) ELSE IF a% = 2 THEN COLOR 14: PRINT CHR$(4)
                            IF a% = 3 THEN COLOR 4: PRINT CHR$(4) ELSE IF a% = 4 THEN COLOR 0: PRINT CHR$(4)
                            IF a% = 5 THEN PRINT CHR$(32)
                            ELSEIF SCREEN(x%, y%, 1) = 40 THEN c% = 8: GOSUB schlag: COLOR 8: PRINT CHR$(254)
                            ELSEIF SCREEN(x%, y%, 1) = 33 THEN
                            FOR a% = 1 TO 5: FOR b% = 100 TO 700 STEP 20: SOUND b%, .5: NEXT b%: NEXT a%
                            last$ = "Wasser": GOSUB anzeige
                            END IF

        CASE 176, 177, 178:
                            IF SCREEN(x%, y%) < 178 THEN
                            IF last$ = "Wasser" THEN
                            FOR a% = 1 TO 10: FOR b% = 100 TO 105
                            SOUND b%, .5: NEXT b%: NEXT a%
                            COLOR 14, 10: LOCATE x%, y%: PRINT CHR$(SCREEN(x%, y%) + 1)
                            last$ = "": GOSUB anzeige
                            END IF
                            ELSE
                            c% = 14: GOSUB schlag
                            COLOR 14: PRINT CHR$(35)
                            END IF
                           
        END SELECT: RETURN

schlag:
        IF PLAYER = 1 THEN schlag1% = schlag1% + 1: schlag% = schlag1% ELSE schlag2% = schlag2% + 1: schlag% = schlag2%
        IF schlag% = FIX(schlag% / 2) GOTO h
        IF PLAYER = 1 THEN c1% = c%: d1% = d%: a1$ = a$ ELSE a2$ = a$: d2% = d%: c2% = c%
        
        IF PLAYER = 1 THEN c% = c1%: d% = d1%: a$ = a1$ ELSE a$ = a2$: d% = d2%: c% = c2%
        COLOR 8, 10: LOCATE x%, y%: PRINT a$: SOUND 100, .5: RETURN

h:      COLOR c%: LOCATE x%, y%: PRINT CHR$(d%)
        IF schlag% = 10 THEN IF PLAYER = 1 THEN schlag1% = 0 ELSE schlag2% = 0
        LOCATE x%, y%: RETURN

haus:

        COLOR 14, 10: LOCATE mannh%, mannl%: PRINT CHR$(32)
        SELECT CASE SCREEN(x%, y%)
        CASE 66: IF last$ = "Weizen" THEN last$ = "Brot"
        END SELECT: GOSUB anzeige
        FOR b = 1 TO SPEED * 4: NEXT b: LOCATE mannh%, mannl%: PRINT CHR$(2): DO: LOOP UNTIL INKEY$ = "": GOTO s

abstellen:
          
           SOUND 200, .5
           IF PLAYER = 14 THEN mannh% = mannh1%: mannl% = mannl1%: last$ = last1$ ELSE last$ = last2$: mannh% = mannh2%: mannl% = mannl2%
           IF last$ <> "" AND last$ <> "(Nichts)" THEN
           FOR a% = -1 TO 1: FOR b% = -1 TO 1
           IF SCREEN(mannh% + a%, mannl% + b%) = 32 THEN
           LOCATE mannh% + a%, mannl% + b%
           SELECT CASE last$
           CASE "Stein": COLOR 8, 10: PRINT CHR$(254): CASE "Holz": COLOR 6, 10: PRINT CHR$(19)
           CASE "Kohle": COLOR 0, 10: PRINT CHR$(4): CASE "Gold": COLOR 14, 10: PRINT CHR$(4)
           CASE "Eisen": COLOR 4, 10: PRINT CHR$(4): CASE "Wasser": COLOR 1, 10: PRINT CHR$(173)
           CASE "Weizen": COLOR 14, 10: PRINT CHR$(35): CASE "Brot": COLOR 6, 10: PRINT CHR$(111)
           END SELECT: IF PLAYER = 14 THEN last1$ = "(Nichts)" ELSE last2$ = "(Nichts)": GOSUB anzeige
           GOTO s
           END IF
           NEXT b%: NEXT a%
           END IF: GOSUB s
          
ENDE: LOCATE , , 0: COLOR 15, 0: END

SUB Bau (SPEED, mannh%, mannl%, holz%, stein%, a$)

        SELECT CASE a$
        CASE CHR$(0) + ";":
                            c% = mannh% - 5: d% = mannl% - 3: e% = mannl% + 3: GOSUB land
                            IF holz% >= 15 AND stein% >= 10 THEN
                            holz% = holz% - 15: stein% = stein% - 10
                            COLOR 8, 7: LOCATE mannh% - 1, mannl% - 3: PRINT "»ÕÕ ÕÕÕ"
                            COLOR 0, 0: LOCATE mannh% - 1, mannl%: PRINT CHR$(66): GOSUB p
                            COLOR 8, 7: LOCATE mannh% - 2, mannl% - 3: PRINT CHR$(186); : COLOR 6: PRINT "€€"; : COLOR 14, 6: PRINT "#"; : COLOR 6: PRINT "€€€": GOSUB p
                            COLOR 8, 7: LOCATE mannh% - 3, mannl% - 3: PRINT CHR$(186); : COLOR 6: PRINT "€€€€€€": GOSUB p
                            COLOR 8, 7: LOCATE mannh% - 4, mannl% - 3: PRINT CHR$(186); : COLOR 6, 0: PRINT "€€€€ﬂ€": GOSUB p
                            END IF: GOTO r
        END SELECT: GOTO r

p:      FOR a% = 1 TO 8: FOR b = 1 TO SPEED * 2: NEXT b
        SOUND 2000, .1: NEXT a%: RETURN

land:
        FOR a% = c% TO mannh% - 1: FOR b% = d% TO e%
        IF SCREEN(a%, b%) <> 32 THEN SOUND 100, .5: SOUND 100, 2: GOTO r
        NEXT b%: NEXT a%: RETURN


r: END SUB

SUB Feld

        RANDOMIZE 0
        COLOR 10, 10: FOR a% = 1 TO 100
        LOCATE INT(RND * 18) + 2, INT(RND * 78) + 2: PRINT CHR$(6): NEXT a%
        COLOR 8: FOR a% = 1 TO 10: b% = INT(RND * 16) + 3: c% = INT(RND * 72) + 3
        LOCATE b%, c%: PRINT "‹‹ ‹‹"
        LOCATE b% + 1, c% - 1: PRINT "ﬂ€€€€ﬂﬂ"
        NEXT a%: COLOR 6: FOR a% = 1 TO 10: b% = INT(RND * 16) + 3: c% = INT(RND * 72) + 3
        LOCATE b%, c%: PRINT "‹‹€€‹"
        LOCATE b% + 1, c% - 1: PRINT "ﬂ€€ﬂﬂ€ﬂ": NEXT a%
        b% = INT(RND * 16) + 3: c% = INT(RND * 12) + 62
        COLOR 1, 10: LOCATE b%, c%: PRINT "‹€€‹€ﬂ‹": LOCATE b% + 1, c% + 1: PRINT "ﬂﬂﬂ"
        COLOR 6: FOR a% = 1 TO 9: LOCATE 8, a% + 1: PRINT CHR$(205): LOCATE 13, 70 + a%: PRINT CHR$(205): NEXT a%
        LOCATE 8, 11: PRINT CHR$(188): LOCATE 13, 70: PRINT CHR$(201)
        FOR a% = 1 TO 5: LOCATE a% + 1, 11: PRINT CHR$(186): LOCATE 14 + a%, 70: PRINT CHR$(186): NEXT a%
       
       
END SUB

SUB Rahmen

        COLOR 8, 6: FOR a% = 1 TO 80
        LOCATE 1, a%: IF a% = 1 THEN PRINT CHR$(201) ELSE IF a% = 80 THEN PRINT CHR$(187) ELSE PRINT CHR$(205)
        LOCATE 20, a%: IF a% = 1 THEN PRINT CHR$(200) ELSE IF a% = 80 THEN PRINT CHR$(188) ELSE PRINT CHR$(205)
        NEXT a%: FOR a% = 2 TO 19
        LOCATE a%, 1: PRINT CHR$(186): LOCATE a%, 80: PRINT CHR$(186): NEXT a%
        COLOR 0, 10: FOR a% = 2 TO 19
        LOCATE a%, 2: PRINT SPACE$(78): NEXT a%
        COLOR 8, 0: LOCATE 23, 3: PRINT "Last   :": LOCATE 23, 43: PRINT "Last   :"

END SUB

SUB Start (SPEED)

        'COLOR 15, 0: PRINT " PrÅfe deinen Rechner..."
        'ZEIT$ = TIME$
        'TIME$ = "00:00:00"
        'DO: SPEED = SPEED + 1
        'IF TIME$ = "00:00:01" THEN EXIT DO
        'LOOP: TIME$ = ZEIT$: CLS
        SPEED = 5000

END SUB

