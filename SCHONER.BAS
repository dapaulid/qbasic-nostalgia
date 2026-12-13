       
1       CLS : SCREEN 0: quadrat% = 0: COLOR 15
        LOCATE 10, 30: PRINT "Schonerauswahl:"
        LOCATE 12, 22: PRINT "[1] fÅr Ziffern   [2] fÅr Lollies"
        LOCATE 13, 22: PRINT "[3] fÅr Vierecke  [4] fÅr volle Vierecke"
        DO: SELECT CASE INKEY$
        CASE CHR$(49): GOTO 10
        CASE CHR$(50): GOTO 20
        CASE CHR$(51): GOTO 30
        CASE CHR$(52): quadrat% = 1: GOTO 30
        CASE CHR$(27): END
        END SELECT: LOOP

10      CLS : DO
        RANDOMIZE TIMER: hohe% = INT(RND * 23) + 1: lange% = INT(RND * 80) + 1: ziffer% = INT(RND * 222) + 33
        farbe% = INT(RND * 15) + 1
        COLOR farbe%: LOCATE hohe%, lange%: PRINT CHR$(ziffer%)
        LOOP WHILE INKEY$ = ""
        GOTO 1
       
20      CLS : SCREEN 8: DO
        RANDOMIZE TIMER: hohe% = INT(RND * 200) + 1: lange% = INT(RND * 600) + 1: grosse% = INT(RND * 35) + 10
        FOR durchmesser% = 1 TO grosse%
        COLOR INT(RND * 15) + 1
        CIRCLE (lange%, hohe%), durchmesser%
        NEXT durchmesser%
        LINE (lange% - 1, hohe%)-(lange% + 1, hohe% + 60), 15, BF
        FOR pause = 1 TO 10000: NEXT pause
        FOR durchmesser% = 1 TO grosse%
        COLOR 0
        CIRCLE (lange%, hohe%), durchmesser%
        NEXT durchmesser%
        LINE (lange% - 1, hohe%)-(lange% + 1, hohe% + 60), 0, BF
        LOOP WHILE INKEY$ = ""
        GOTO 1

30      CLS : SCREEN 8: DO
        RANDOMIZE TIMER: hohe% = INT(RND * 700) + 1: hohe2% = INT(RND * 700) + 1: lange% = INT(RND * 700) + 1: lange2% = INT(RND * 700) + 1
        farbe% = INT(RND * 15) + 1
        IF quadrat% = 0 THEN COLOR farbe%: LINE (hohe%, lange%)-(hohe2%, lange2%), , B ELSE COLOR farbe%: LINE (hohe%, lange%)-(hohe2%, lange2%), , BF
        FOR pause = 1 TO 55: NEXT pause
        durchlauf% = durchlauf% + 1
        IF durchlauf% = 800 THEN CLS : durchlauf% = 0
        LOOP WHILE INKEY$ = ""
        GOTO 1

