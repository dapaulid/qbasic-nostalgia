       CLS : SCREEN 8
       DO: INPUT "Farbe: ", farbe$
       LOOP WHILE farbe$ = ""
       SELECT CASE LCASE$(farbe$)
       CASE "blau": COLOR 1: CASE "grÅn": COLOR 2
       CASE "cyanblau": COLOR 3: CASE "rot": COLOR 4
       CASE "magenta": COLOR 5: CASE "braun": COLOR 6
       CASE "hellgrau": COLOR 7: CASE "grau": COLOR 8
       CASE "hellblau": COLOR 9: CASE "hellgrÅn": COLOR 10
       CASE "hellcyan": COLOR 11: CASE "hellrot": COLOR 12
       CASE "pink": COLOR 13: CASE "gelb": COLOR 14
       CASE "weiss": COLOR 15: END SELECT
       PRINT "Hallo!"
       PRINT "Ich heisse Robert"
       PRINT "Und wie heisst du?"
       INPUT t$
       PRINT "Also, du heisst "; t$; ". Dieses Programm ist mein Erstes, und darum auch nicht sehr eifallsreich!"
       PLAY "mbl8cdefgabo5co4bagfedc"
       DO
       a$ = INKEY$
       LOOP WHILE a$ = ""
       PRINT "Du hast Taste "; a$; " gedrÅckt."

