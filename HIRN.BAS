        CLS : SCREEN 9
        COLOR 15, 1: LOCATE 1, 1: PRINT "旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커"
        FOR wiederh% = 2 TO 22: LOCATE wiederh%, 1: PRINT CHR$(179); SPACE$(78); CHR$(179): NEXT wiederh%
        LOCATE 23, 1: PRINT "읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸"
        LOCATE 2, 30: PRINT "HIRNZELLENTEST"; SPACE$(10); "By Dr. Dr Jonson": LOCATE 3, 28: PRINT "傳傳傳傳傳傳傳傳傳"
        LOCATE 5, 3: PRINT "Der freie Speicher ihres Hirnes wird bestimmt. Taste...": SLEEP
        LOCATE 7, 3: PRINT "Messe Hirnstr봫e... Bitte Warten"
        FOR wiederh% = 200 TO 6500 STEP 10
        SOUND wiederh%, .5
        NEXT wiederh%: wiederh% = 0
        DO: wiederh% = wiederh% + 1: IF wiederh% = 10 THEN SOUND 400, .5: wiederh% = 0: zahl% = zahl% + 1 ELSE SOUND 200, .5
        LOCATE 8, 3: PRINT "Messe Gedanken..."; zahl%; "% fortgeschritten."
        LOOP UNTIL zahl% = 100: BEEP
        RANDOMIZE TIMER: hirnzellen% = INT(RND * 5000) + 500: frei% = INT(RND * hirnzellen%) + 450: speed% = INT(RND * 200) + 50: kon% = INT(RND * 100) + 1: schlaf% = INT(RND * 2)
        IF schlaf% = 1 THEN schlaf$ = "Wird ben봳igt" ELSE schlaf$ = "Wird nicht ben봳igt"
        LOCATE 10, 3: PRINT "ERGEBNIS:  Von"; hirnzellen%; "funktionierenden Einheiten Hirnzellen sind"; frei%; "frei."
        LOCATE 12, 3: PRINT "SONSTIGES: Geschwindigkeit der Gedankeng꼗ge:"; speed%; "Takte/Sek."
        LOCATE 13, 14: PRINT "Momentane Konzentration:          "; kon%; "%"
        LOCATE 14, 14: PRINT "Erholung/Schlaf/Ruhe:              "; schlaf$





        

