DECLARE SUB Computer (armee2%, cursorh%, cursorl%, mannh%, mannl%, a%)
DECLARE SUB Feld ()
DECLARE SUB Start (SPEED, name1$, name2$)
       
        LOCATE , , 0: VIEW PRINT 1 TO 25: CLS : SCREEN 0: ON KEY(10) GOSUB ENDE: KEY(10) ON
        ON ERROR GOTO f
        CALL Start(SPEED, name1$, name2$): cursorh% = 2: cursorl% = 2: PLAYERCOLOR = 47: farbe% = 15: armee1% = 25: armee2% = 25: stark1% = 2: stark2% = 2
        CALL Feld
z:      DO: COLOR 4, 0: LOCATE , , 0:
        IF PLAYERCOLOR = 47 THEN
        LOCATE 22, 12: PRINT name1$; SPACE$(10): LOCATE 23, 11: PRINT armee1%: LOCATE 24, 11: PRINT stark1% + 1
        ELSE
        LOCATE 22, 12: PRINT name2$; SPACE$(10): LOCATE 23, 11: PRINT armee2%: LOCATE 24, 11: PRINT stark2% + 1
        END IF
        IF PLAYERCOLOR = 32 THEN IF name2$ = "COMPUTER" THEN CALL Computer(armee2%, cursorh%, cursorl%, mannh%, mannl%, a%): ON a% GOTO check, c
3       COLOR , 10: LOCATE cursorh%, cursorl%, 1, 10: PRINT ;
        DO: a$ = INKEY$: LOOP WHILE a$ = ""
        SELECT CASE a$
        CASE CHR$(112): SOUND 600, 1: GOTO y
        CASE CHR$(13): IF LOCATION = 1 THEN LOCATION = 0: GOSUB schuss
        CASE CHR$(0) + "G": cursorl% = 2: CASE CHR$(0) + "O": cursorl% = 79
        CASE CHR$(0) + "I": cursorh% = 2: CASE CHR$(0) + "Q": cursorh% = 19
        CASE CHR$(0) + "H": IF cursorh% > 2 THEN cursorh% = cursorh% - 1
        CASE CHR$(0) + "P": IF cursorh% < 19 THEN cursorh% = cursorh% + 1
        CASE CHR$(0) + "K": IF cursorl% > 2 THEN cursorl% = cursorl% - 1
        CASE CHR$(0) + "M": IF cursorl% < 79 THEN cursorl% = cursorl% + 1
        CASE CHR$(32): IF LOCATION = 1 THEN LOCATION = 0: GOSUB check ELSE
                       IF SCREEN(cursorh%, cursorl%) = 2 AND SCREEN(cursorh%, cursorl%, 1) = PLAYERCOLOR THEN
                       mannh% = cursorh%: mannl% = cursorl%: LOCATION = 1: SOUND 600, 1
                       COLOR 4: LOCATE cursorh%, cursorl%: PRINT CHR$(2)
                       END IF

        END SELECT: LOOP
y:      IF PLAYERCOLOR = 47 THEN PLAYERCOLOR = 32: farbe% = 0 ELSE PLAYERCOLOR = 47: farbe% = 15
        IF armee1% = 0 THEN g$ = name2$: GOSUB tot ELSE IF armee2% = 0 THEN g$ = name1$: GOSUB tot
        RANDOMIZE TIMER: a% = INT(RND * 100) + 1
        IF a% = 1 AND SCREEN(3, 8) = 32 THEN COLOR 15: LOCATE 3, 8: PRINT CHR$(2): armee1% = armee1% + 1: SOUND 2000, 1
        IF a% = 2 AND SCREEN(18, 73) = 32 THEN COLOR 0: LOCATE 18, 73: PRINT CHR$(2): armee2% = armee2% + 1: SOUND 2000, 1
        GOTO z

check:
        IF cursorh% = mannh% AND cursorl% = mannl% THEN LOCATION = 1: RETURN ELSE
        IF cursorh% = mannh% THEN

        IF cursorl% < mannl% THEN
        FOR a% = mannl% TO cursorl% + 1 STEP -1
        COLOR , 10: LOCATE mannh%, mannl%, 0: PRINT " ": mannl% = mannl% - 1
        IF SCREEN(mannh%, mannl%) = 178 GOTO beam
        IF SCREEN(mannh%, mannl%) = 4 THEN IF PLAYERCOLOR = 47 THEN stark1% = stark1% + 3 ELSE stark2% = stark2% + 3 ELSE IF SCREEN(mannh%, mannl%) <> 32 THEN COLOR farbe%: LOCATE mannh%, mannl% + 1: PRINT CHR$(2): GOTO y
        COLOR farbe%: LOCATE mannh%, mannl%: PRINT CHR$(2)
        SOUND 600, .1: FOR pause = 1 TO FIX(SPEED / 2): NEXT pause
        NEXT a%: mannl% = a%: GOTO y

        ELSEIF cursorl% > mannl% THEN
        FOR a% = mannl% TO cursorl% - 1 STEP 1
        COLOR , 10: LOCATE mannh%, mannl%, 0: PRINT " ": mannl% = mannl% + 1
        IF SCREEN(mannh%, mannl%) = 178 GOTO beam
        IF SCREEN(mannh%, mannl%) = 4 THEN IF PLAYERCOLOR = 47 THEN stark1% = stark1% + 3 ELSE stark2% = stark2% + 3 ELSE IF SCREEN(mannh%, mannl%) <> 32 THEN COLOR farbe%: LOCATE mannh%, mannl% - 1: PRINT CHR$(2): GOTO y
        COLOR farbe%: LOCATE mannh%, mannl%: PRINT CHR$(2)
        SOUND 600, .1: FOR pause = 1 TO FIX(SPEED / 2): NEXT pause
        NEXT a%: mannl% = a%: GOTO y
        END IF

        ELSE
        IF cursorh% < mannh% THEN
        FOR a% = mannh% TO cursorh% + 1 STEP -1
        COLOR , 10: LOCATE mannh%, mannl%, 0: PRINT " ": mannh% = mannh% - 1
        IF SCREEN(mannh%, mannl%) = 178 GOTO beam
        IF SCREEN(mannh%, mannl%) = 4 THEN IF PLAYERCOLOR = 47 THEN stark1% = stark1% + 3 ELSE stark2% = stark2% + 3 ELSE IF SCREEN(mannh%, mannl%) <> 32 THEN COLOR farbe%: LOCATE mannh% + 1, mannl%: PRINT CHR$(2): GOTO y
        COLOR farbe%: LOCATE mannh%, mannl%: PRINT CHR$(2)
        SOUND 600, .1: FOR pause = 1 TO FIX(SPEED / 2): NEXT pause
        NEXT a%: mannh% = a%: GOTO y

        ELSEIF cursorh% > mannh% THEN
        FOR a% = mannh% TO cursorh% - 1 STEP 1
        COLOR , 10: LOCATE mannh%, mannl%, 0: PRINT " ": mannh% = mannh% + 1
        IF SCREEN(mannh%, mannl%) = 178 GOTO beam
        IF SCREEN(mannh%, mannl%) = 4 THEN IF PLAYERCOLOR = 47 THEN stark1% = stark1% + 3 ELSE stark2% = stark2% + 3 ELSE IF SCREEN(mannh%, mannl%) <> 32 THEN COLOR farbe%: LOCATE mannh% - 1, mannl%: PRINT CHR$(2): GOTO y
        COLOR farbe%: LOCATE mannh%, mannl%: PRINT CHR$(2)
        SOUND 600, .1: FOR pause = 1 TO FIX(SPEED / 2): NEXT pause
        NEXT a%: mannh% = a%: GOTO y

        END IF
        END IF

schuss:
        COLOR 14, 0: LOCATE 22, 60, 0: PRINT " * SCHUSS *": a$ = "": richtung$ = ""
        DO: DO: LOCATE 23, 55: PRINT "Richtung: "; richtung$: a$ = INKEY$: LOOP WHILE a$ = "" AND richtung$ = ""
        IF richtung$ <> "" THEN EXIT DO
c:      IF PLAYERCOLOR = 32 AND name2$ = "COMPUTER" THEN RANDOMIZE TIMER: a% = INT(RND * 4) + 1: a$ = STR$(a%)
        SELECT CASE a$
        CASE CHR$(0) + "H", "1": richtung$ = "N": CASE CHR$(0) + "P", "2": richtung$ = "S"
        CASE CHR$(0) + "K", "3": richtung$ = "W": CASE CHR$(0) + "M", "4": richtung$ = "O"
        END SELECT: LOOP: SLEEP 1
        IF PLAYERCOLOR = 47 THEN stark% = stark1% ELSE stark% = stark2%
        LOCATE 22, 60: PRINT SPACE$(19): LOCATE 23, 55: PRINT SPACE$(24)
        COLOR farbe%, 10: LOCATE mannh%, mannl%: PRINT CHR$(2)
        SELECT CASE richtung$

        CASE "N": FOR a% = mannh% - 1 TO (mannh% - 1) - stark% STEP -1
                  c% = mannl%: b% = a%: GOSUB pf
                  COLOR 6, 10: LOCATE a%, mannl%: PRINT CHR$(24)
                  FOR pause = 1 TO FIX(SPEED / 2): NEXT pause
                  LOCATE a%, mannl%: PRINT " "
                  NEXT a%: GOTO y

        CASE "S": FOR a% = mannh% + 1 TO stark% + mannh% + 1
                  c% = mannl%: b% = a%: GOSUB pf
                  COLOR 6, 10: LOCATE a%, mannl%: PRINT CHR$(25)
                  FOR pause = 1 TO FIX(SPEED / 2): NEXT pause
                  LOCATE a%, mannl%: PRINT " "
                  NEXT a%: GOTO y
       
        CASE "W": FOR a% = mannl% - 1 TO (mannl% - 1) - stark% STEP -1
                  c% = a%: b% = mannh%: GOSUB pf
                  COLOR 6, 10: LOCATE mannh%, a%: PRINT CHR$(27)
                  FOR pause = 1 TO FIX(SPEED / 2): NEXT pause
                  LOCATE mannh%, a%: PRINT " "
                  NEXT a%: GOTO y
                  
        CASE "O": FOR a% = mannl% + 1 TO stark% + mannl% + 1
                  c% = a%: b% = mannh%: GOSUB pf
                  COLOR 6, 10: LOCATE mannh%, a%: PRINT CHR$(26)
                  FOR pause = 1 TO FIX(SPEED / 2): NEXT pause
                  LOCATE mannh%, a%: PRINT " "
                  NEXT a%: GOTO y
                           
        END SELECT

pf:
        IF SCREEN(b%, c%) = 15 THEN FOR a% = 1000 TO 200 STEP -5: SOUND a%, .5: NEXT a%: IF SCREEN(b%, c%, 1) = 47 THEN armee1% = 0 ELSE armee2% = 0
        IF SCREEN(b%, c%) <> 32 AND SCREEN(b%, c%) <> 2 AND SCREEN(b%, c%) <> 241 GOTO y
        IF SCREEN(b%, c%) <> 2 THEN RETURN
        IF SCREEN(b%, c%, 1) = 47 THEN armee1% = armee1% - 1 ELSE armee2% = armee2% - 1
        SOUND 100, 2: COLOR 6: LOCATE b%, c%: PRINT CHR$(241): GOTO y

beam:
        COLOR 1: LOCATE mannh%, mannl%: PRINT CHR$(1)
        FOR pause = 1 TO SPEED * 4: NEXT pause
        COLOR 8: LOCATE mannh%, mannl%: PRINT CHR$(178)
        DO: RANDOMIZE TIMER: mannh% = INT(RND * 18) + 2: mannl% = INT(RND * 78) + 2
        LOOP UNTIL SCREEN(mannh%, mannl%) = 32
        COLOR 1: LOCATE mannh%, mannl%: PRINT CHR$(1)
        FOR pause = 1 TO SPEED * 4: NEXT pause
        COLOR farbe%: LOCATE mannh%, mannl%: PRINT CHR$(2): GOTO y

        
tot:
        COLOR 8, 7: LOCATE 10, 25: PRINT " GAME OVER: "; g$; " hat gewonnen! ": SLEEP

f:      BEEP: BEEP: LOCATE 1, 1: PRINT cursorl%; cursorh%: END

ENDE:   KEY(10) OFF: COLOR 15, 0: FOR wiederh% = 1 TO 25
        LOCATE 25, 1, 0: PRINT : SOUND 500, .5
        FOR a = 1 TO FIX(SPEED / 5): NEXT a: NEXT wiederh%:
        LOCATE 2, 2: PRINT "Vielen Dank fÅr's spielen!": SLEEP: END

SUB Computer (armee2%, cursorh%, cursorl%, mannh%, mannl%, a%)

1       armee2% = 1: RANDOMIZE TIMER: c% = INT(RND * armee2%) + 1
        FOR a% = 2 TO 19: FOR b% = 2 TO 79
        IF SCREEN(a%, b%) = 2 AND SCREEN(a%, b%, 1) = 32 THEN c% = c% - 1: IF c% = 0 GOTO 2
        NEXT b%: NEXT a%:
2       mannh% = a%: mannl% = b%
        c% = SCREEN(mannh% - 1, mannl%): IF c% = 32 OR c% = 178 OR c% = 4 GOTO 4
        c% = SCREEN(mannh% + 1, mannl%): IF c% = 32 OR c% = 178 OR c% = 4 GOTO 4
        c% = SCREEN(mannh%, mannl% - 1): IF c% = 32 OR c% = 178 OR c% = 4 GOTO 4
        c% = SCREEN(mannh%, mannl% + 1): IF c% = 32 OR c% = 178 OR c% = 4 GOTO 4 ELSE GOTO 1
4       RANDOMIZE TIMER: a% = INT(RND * 4) + 1: b% = INT(RND * 50) + 1
        SELECT CASE a%
        CASE 1: FOR c% = mannh% - 1 TO b% - mannh%
                IF SCREEN(c%, mannl%) = 2 AND SCREEN(c%, mannl%, 1) = 47 THEN a% = 2: GOTO r ELSE IF SCREEN(c%, mannl%) <> 32 THEN EXIT FOR
                NEXT c%
                c% = SCREEN(mannh% - 1, mannl%): IF c% <> 32 AND c% <> 178 AND c% <> 4 GOTO 4 ELSE cursorl% = mannl%: cursorh% = b% - mannh%

        CASE 2: FOR c% = mannh% + 1 TO mannh% + b%
                IF SCREEN(c%, mannl%) = 2 AND SCREEN(c%, mannl%, 1) = 47 THEN a% = 2: GOTO r ELSE IF SCREEN(c%, mannl%) <> 32 THEN EXIT FOR
                NEXT c%
                c% = SCREEN(mannh% + 1, mannl%): IF c% <> 32 AND c% <> 178 AND c% <> 4 GOTO 4 ELSE cursorl% = mannl%: cursorh% = mannh% + b%

        CASE 3:
                FOR c% = mannl% - 1 TO b% - mannl%
                IF SCREEN(mannh%, c%) = 2 AND SCREEN(mannh%, c%, 1) = 47 THEN a% = 2: GOTO r ELSE IF SCREEN(mannh%, c%) <> 32 THEN EXIT FOR
                NEXT c%
                c% = SCREEN(mannh%, mannl% - 1): IF c% <> 32 AND c% <> 178 AND c% <> 4 GOTO 4 ELSE cursorl% = b% - mannh%: cursorh% = mannh%

        CASE 4: FOR c% = mannl% + 1 TO mannl% + b%
                IF SCREEN(mannh%, c%) = 2 AND SCREEN(mannh%, c%, 1) = 47 THEN a% = 2: GOTO r ELSE IF SCREEN(mannh%, c%) <> 32 THEN EXIT FOR
                NEXT c%
                c% = SCREEN(mannh%, mannl% + 1): IF c% <> 32 AND c% <> 178 AND c% <> 4 GOTO 4 ELSE cursorl% = mannl% + b%: cursorh% = mannh%

        END SELECT: a% = 1
        IF cursorl% > 79 THEN cursorl% = 79 ELSE IF cursorl% < 2 THEN cursorl% = 2
        IF cursorh% > 19 THEN cursorh% = 19 ELSE IF cursorh% < 2 THEN cursorh% = 2
       
r: COLOR , 10: END SUB

SUB Feld

        COLOR 10, 10: FOR a% = 1 TO 80: LOCATE 1, a%: PRINT CHR$(6): LOCATE 20, a%: PRINT CHR$(6): NEXT a%
        FOR a% = 2 TO 19: LOCATE a%, 1: PRINT CHR$(6); SPACE$(78); CHR$(6): NEXT a%
        FOR a% = 1 TO 5: COLOR 15: LOCATE 1 + a%, 2:
        PRINT "": 'COLOR 0: LOCATE 14 + a%, 75: PRINT "": NEXT a%
        NEXT a%: COLOR 0: LOCATE 19, 79: PRINT CHR$(2)
        COLOR 6: FOR a% = 1 TO 9: LOCATE 8, a% + 1: PRINT CHR$(205): LOCATE 13, 70 + a%: PRINT CHR$(205): NEXT a%
        LOCATE 8, 11: PRINT CHR$(188): LOCATE 13, 70: PRINT CHR$(201)
        FOR a% = 1 TO 5: LOCATE a% + 1, 11: PRINT CHR$(186): LOCATE 14 + a%, 70: PRINT CHR$(186): NEXT a%
        LOCATE 2, 9: PRINT CHR$(186): LOCATE 19, 72: PRINT CHR$(186)
        COLOR 8: LOCATE 2, 8: PRINT CHR$(178): LOCATE 19, 73: PRINT CHR$(178)
        COLOR 15: LOCATE 2, 10: PRINT CHR$(15): COLOR 0: LOCATE 19, 71: PRINT CHR$(15)
        COLOR 10: FOR a% = 1 TO 200
        LOCATE INT(RND * 18) + 2, INT(RND * 55) + 14: PRINT CHR$(6): NEXT a%
        COLOR 8: FOR a% = 1 TO 20
        LOCATE INT(RND * 18) + 2, INT(RND * 55) + 14: PRINT CHR$(4): NEXT a%

        COLOR 5, 0: LOCATE 22, 3: PRINT "SPIELER:": LOCATE 23, 3: PRINT "ARMEE  :"
        LOCATE 24, 3: PRINT "KRAFT  :"

END SUB

SUB Start (SPEED, name1$, name2$)

        PRINT " PrÅfe deinen Rechner..."
        ZEIT$ = TIME$
        TIME$ = "00:00:00"
        DO: SPEED = SPEED + 1
        IF TIME$ = "00:00:01" THEN EXIT DO
        LOOP
        TIME$ = ZEIT$
        CLS : COLOR 8: LOCATE 2, 35: PRINT "BATTLE MAN'S": LOCATE 3, 33: PRINT "ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ"
        COLOR 7: LOCATE 5, 3: INPUT "Spieler 1, dein Name? ", name1$
        LOCATE 6, 3: INPUT "Spieler 2, dein Name? ", name2$
        IF name1$ = "" THEN name1$ = "Mister X"
        IF name2$ = "" THEN name2$ = "Mister Y" ELSE IF name2$ = "c" THEN name2$ = "COMPUTER"
        name1$ = LEFT$(name1$, 10): name2$ = LEFT$(name2$, 10)



END SUB

