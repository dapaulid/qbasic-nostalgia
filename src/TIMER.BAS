        CLS : SCREEN 7: zeit% = 7: mal% = 1: PLAY "mbl4cl8cccl6p8dp8cp6dp6l1e"
        COLOR 9: LOCATE 3, 8: PRINT "TIMER FR GANGFISCHSCHIESSEN"
        LOCATE 4, 6: PRINT "ออออออออออออออออออออออออออออออออ"
        COLOR 14: LOCATE 7, 3: PRINT "Programmiert von Daniel Pauli"
        LOCATE 9, 3: PRINT "Im Auftrag von Urs Pauli"
        COLOR 10: LOCATE 11, 1: PRINT "ออออออออออออออออออออออออออออออออออออออออ"
        COLOR 5: LOCATE 14, 10: PRINT "7- und 3 Sekundenrhytmus"
        COLOR 15: SLEEP: CLS : ON KEY(10) GOSUB ENDE: KEY(10) ON: LOCATE 11, 18: PRINT "Taste...": SLEEP: LOCATE 11, 18: PRINT SPACE$(10)
        LOCATE 11, 20: PRINT zeit%: LOCATE 20, 15: PRINT "F10 fr Ende"
        ON TIMER(1) GOSUB bild: TIMER ON: DO: LOOP
bild:   zeit% = zeit% - 1
        IF zeit% = 0 AND mal% = 1 THEN BEEP: LOCATE 11, 20: COLOR 15, 2: LOCATE 11, 20: PRINT "  ": zeit% = 4: mal% = 2: RETURN
        IF zeit% = 0 AND mal% = 2 THEN BEEP: LOCATE 11, 20: COLOR 15, 4: LOCATE 11, 20: PRINT "  ": zeit% = 8: mal% = 1: RETURN
        COLOR 15, 0: LOCATE 11, 20: PRINT zeit%: RETURN

ENDE: END

