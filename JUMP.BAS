DECLARE SUB START ()
DECLARE SUB LEVELS ()
        CLS : SCREEN 0: CLEAR : VIEW PRINT 1 TO 25
        ON KEY(10) GOSUB ENDE: KEY(10) ON
        DIM SHARED heldh AS INTEGER
        DIM SHARED heldl AS INTEGER
        DIM SHARED SPEED AS LONG: START
        DIM SHARED LEVEL AS INTEGER: LEVEL = 1: LEVELS
        DIM SHARED LEBEN AS INTEGER
        ENERGIE$ = CHR$(254) + CHR$(254) + CHR$(254): LEBEN = 3: GOSUB anzeige
a:      DO: COLOR 14, SCREEN(heldh, heldl, 1) / 16: LOCATE heldh, heldl: PRINT CHR$(2)
s:      DO: TASTE$ = INKEY$
        IF sprung <> 0 THEN sprung = sprung + 1
        IF sprung = FIX(SPEED / 15) THEN
        sprungh = sprungh + 1
        IF sprungh >= 5 THEN a = heldh + 1: b = heldl: GOSUB check: heldh = heldh + 1:  ELSE a = heldh - 1: b = heldl: GOSUB check: heldh = heldh - 1
        IF heldh + 1 = 21 THEN FOR a = 1000 TO 200 STEP -10: SOUND a, .5: NEXT a: END ELSE IF SCREEN(heldh + 1, heldl) <> 32 THEN sprungh = 0: sprung = 0 ELSE sprung = 1
        GOTO a
        END IF
        LOOP WHILE TASTE$ = ""
        SELECT CASE TASTE$
        CASE CHR$(0) + "K": a = heldh: b = heldl - 1: GOSUB check: heldl = heldl - 1: IF sprung = 0 AND SCREEN(heldh + 1, heldl) = 32 THEN sprung = FIX(SPEED / 15) - 1: sprungh = 5
        CASE CHR$(0) + "M": a = heldh: b = heldl + 1: GOSUB check: heldl = heldl + 1: IF sprung = 0 AND SCREEN(heldh + 1, heldl) = 32 THEN sprung = FIX(SPEED / 15) - 1: sprungh = 5
        CASE CHR$(32): IF sprung = 0 THEN sprung = FIX(SPEED / 15) - 1: FOR a = 200 TO 1000 STEP 50: SOUND a, .2: NEXT a: GOTO s ELSE GOTO s
        CASE ELSE: GOTO s
        END SELECT: LOOP

check:
        SELECT CASE SCREEN(a, b)
        CASE 32:
        CASE 3: IF LEN(ENERGIE$) < 5 THEN ENERGIE$ = ENERGIE$ + CHR$(254): GOSUB anzeige
        CASE ELSE: GOTO s
        END SELECT
        LOCATE heldh, heldl: COLOR 0, (SCREEN(heldh, heldl, 1) - 14) / 16: PRINT CHR$(32)
        RETURN

anzeige:

        COLOR 9, 0: LOCATE 22, 3: PRINT "Leben  :"; LEBEN
        LOCATE 23, 3: PRINT "Energie: "; ENERGIE$: IF ENERGIE$ = "" THEN COLOR 6: LOCATE heldh, heldl: PRINT CHR$(241)
        RETURN

ENDE: END

SUB LEVELS

        VIEW PRINT 2 TO 15: COLOR 0, 1: CLS
        
        
        
        ON LEVEL GOTO 1

1       heldh = 15: heldl = 5
        COLOR 0, 10: VIEW PRINT 17 TO 20: CLS : VIEW PRINT 1 TO 25
        COLOR 2, 0: FOR b = 16 TO 20: FOR a = 1 TO 80: LOCATE b, a: PRINT CHR$(219): NEXT a: NEXT b
        COLOR 0, 1: FOR a = 16 TO 20: LOCATE a, 10: PRINT SPACE$(5): NEXT a

VIEW PRINT 23 TO 25: COLOR 0, 0: CLS : VIEW PRINT 1 TO 25: END SUB

SUB START

        'COLOR 7, 0: PRINT " Prfe deinen Rechner..."
        'ZEIT$ = TIME$: TIME$ = "00:00:00"
        'DO: SPEED = SPEED + 1
        'IF TIME$ = "00:00:01" THEN EXIT DO
        'LOOP: TIME$ = ZEIT$
        SPEED = 7000
        COLOR 15, 0: FOR a = 2 TO 79
        LOCATE 1, a: PRINT CHR$(205)
        LOCATE 21, a: PRINT CHR$(205)
        NEXT a: LOCATE 1, 1: PRINT CHR$(201)
        LOCATE 1, 80: PRINT CHR$(187)
        LOCATE 21, 1: PRINT CHR$(200)
        LOCATE 21, 80: PRINT CHR$(188)
        

END SUB

