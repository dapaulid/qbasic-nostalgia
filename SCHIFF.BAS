DECLARE SUB feind ()
DECLARE SUB rahmen ()
        CLS : CALL rahmen: energie% = 60: starke% = 30
        GOSUB rumpf
        LOCATE 20, 17: COLOR 3: PRINT " off": LOCATE 21, 17: COLOR 1: PRINT energie%
        heldh% = 7: feindh% = 13: heldl% = 4: feindl% = 47
100     GOSUB sicherung: GOSUB energie: GOSUB rumpf: GOSUB schiffe
        DO: SELECT CASE INKEY$
        CASE CHR$(0) + "H": energie% = energie% - 1: GOSUB energie: LOCATE heldh%, heldl%: PRINT " ": heldh% = heldh% - 1: GOSUB sicherung: CALL feind: GOTO 100
        CASE CHR$(0) + "P": energie% = energie% - 1: GOSUB energie: LOCATE heldh%, heldl%: PRINT " ": heldh% = heldh% + 1: GOSUB sicherung: CALL feind: GOTO 100
        CASE CHR$(0) + "K": energie% = energie% - 1: GOSUB energie: LOCATE heldh%, heldl%: PRINT " ": heldl% = heldl% - 1: GOSUB sicherung: CALL feind: GOTO 100
        CASE CHR$(0) + "M": energie% = energie% - 1: GOSUB energie: LOCATE heldh%, heldl%: PRINT " ": heldl% = heldl% + 1: GOSUB sicherung: CALL feind: GOTO 100
        CASE CHR$(27): END
        END SELECT: LOOP

schiffe:
        LOCATE heldh%, heldl%: COLOR 10: PRINT "ฏ"
        LOCATE feindh%, feindl%: COLOR 4: PRINT "ฎ"
        RETURN

sicherung:
        IF heldh% > 16 THEN heldh% = 16 ELSE IF heldh% < 2 THEN heldh% = 2
        IF heldl% > 49 THEN heldl% = 49 ELSE IF heldl% < 2 THEN heldl% = 2
        RETURN

rumpf:
        IF starke% > 19 THEN COLOR 10 ELSE IF starke% < 20 THEN COLOR 14
        IF starke% < 6 THEN COLOR 4
        LOCATE 19, 17: PRINT starke%: RETURN
        
energie:
        IF energie% < 1 THEN LOCATE 21, 18: COLOR 4: PRINT "0": GOTO 100
        LOCATE 21, 17: COLOR 1: PRINT energie%: RETURN

        SUB feind
        strecke% = feindl% - heldl%
        RANDOMIZE TIMER: waffe% = INT(RND * kaufe%) + 1
waffe:  SELECT CASE waffe%
        CASE 1: IF photonenspritzerf% <> 0 AND energief% > 1 THEN energiem% = 2: schussf$ = "๚": farbef% = 14: langef% = 10: kraftf% = 1 ELSE waffe% = waffe + 1
        CASE 2: IF doppelspritzerf% <> 0 AND energief% > 2 THEN energiem% = 3: schussf$ = ":": farbef% = 14: langef% = 15: kraftf% = 3 ELSE waffe% = waffe + 1
        CASE 3: IF quroidwerferf% <> 0 AND energief% > 2 THEN energiem% = 3: schussf$ = "*": farbef% = 11: langef% = 20: kraftf% = 5 ELSE waffe% = waffe + 1
        CASE 4: IF kontrestlaserf% <> 0 AND energief% > 4 THEN energiem% = 5: schussf$ = "-": farbef% = 1: langef% = 20: kraftf% = 8 ELSE waffe% = waffe + 1
        CASE 5: IF thermonuklearerboosterf% <> 0 AND energief% > 3 THEN energiem% = 4: schussf$ = "๕": farbef% = 2: langef% = 28: kraftf% = 8 ELSE waffe% = waffe + 1
        CASE 6: IF uberblasterf% <> 0 AND energief% > 2 THEN energiem% = 3: schussf$ = "=": farbef% = 5: langef% = 40: kraftf% = 5 ELSE waffe% = waffe + 1
        CASE 7: IF ionenkarbonisiererf% <> 0 AND energief% > 4 THEN energiem% = 5: schussf$ = "+": farbef% = 4: langef% = 10: kraft% = 20 ELSE waffe% = waffe + 1
        CASE 8: IF energief% < 2 THEN waffe% = 0: GOTO feindeszug ELSE waffe% = 1: GOTO waffe
        END SELECT
feindeszug:
        IF waffe% <> 0 AND langef% > strecke% - 1 THEN GOSUB feindesschuss ELSE
        RANDOMIZE TIMER: richtungf% = INT(RND * 2) + 1
        IF richtungf% = 1 GOTO 200 ELSE
        IF heldh% > feindh% THEN feindh% = feindh% + 1
        IF heldh% < feindh% THEN feindh% = feindh% - 1
        GOTO 300
200     IF heldl% > feindl% THEN feindl% = feindl% + 1
        IF heldl% < feindl% THEN feindl% = feindl% - 1
300     LOCATE feindh%, feindl%: COLOR 4: PRINT "ฎ": GOTO 1000

feindesschuss:
        schusslf% = feindl% - 1: energief% = energief% - energiem%
        DO
        IF heldh% = feindh% AND schusslf% = heldl% THEN EXIT DO
        LOCATE feindh%, schussl%: COLOR farbef%: PRINT schussf$
        FOR pause = 1 TO 500: NEXT pause
        LOCATE feindh%, schusslf%: PRINT " "
        IF durchgangf% > strecke - 1 GOTO 1000
        durchgangf% = durchgangf% + 1: schusslf% = schusslf% - 1
        LOOP
        IF schild% < 0 THEN schild% = schild% - kraftf% ELSE schild% = 0: starke% = starke% - kraftf%: energie% = energie% - 3
        IF rumpf% < 0 GOTO bumm
        LOCATE heldh%, heldl%: COLOR 14: PRINT "o"
        FOR pause = 1 TO 100: NEXT pause
        LOCATE heldh%, heldl%: PRINT "O": SLEEP 1: GOTO 1000


1000    END SUB

SUB rahmen
PRINT "ษออออออออออออออออออออออออออออออออออออออออออออออออหอออออออออออออออออออออออออออออป"
PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ": PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ": PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ": PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ":
PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ": PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ": PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ": PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ":
PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ": PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ": PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ": PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ"
PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ": PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ": PRINT "บ"; SPACE$(48); "บ"; SPACE$(29); "บ"
PRINT "ฬออออออออออออออออออออออออออออออออออออออออออออออออสอออออออออออออออออออออออออออออน": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ"
PRINT "บ"; SPACE$(78); "บ": PRINT "บ"; SPACE$(78); "บ"
PRINT "ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
LOCATE 2, 62: COLOR 11: PRINT "INVENTAR": LOCATE 19, 4: COLOR 5: PRINT "RUMPFSTRKE:": LOCATE 20, 4: COLOR 3: PRINT "SCHILDE:": LOCATE 21, 4: COLOR 14: PRINT "ENERGIE:"

END SUB

