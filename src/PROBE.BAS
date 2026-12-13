        CLS : punkte% = 10: name$ = "Daniel"
        OPEN "daten.dat" FOR INPUT AS #1
        DO WHILE NOT EOF(1)
        INPUT #1, rec1%, rec2$, rec3$
        LOOP
        CLOSE #1

