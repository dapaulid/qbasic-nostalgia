        PLAY "MBT160O1L8CDEDCDL4ECC"
        punkte1 = 0
        punkte2 = 0
        runden = 0
        antwort$ = ""
100     CLS
200     PRINT " "
210     PRINT " "
350     COLOR 3
400     PRINT "                              ***** QUIZ *****   Vers. 1.1 by Daniel Pauli"
450     PRINT " "
460     PRINT " "
470     PRINT " "
600     COLOR 15
700     INPUT "       Spieler 1, dein Name?> ", name1$
750     PRINT " "
800     INPUT "       Spieler 2, dein Name?> ", name2$
810     PRINT ""
820     INPUT "       Wieviele Runden pro Spiel? > ", runden
850     PRINT " "
860     punkte1 = 0
865     punkte2 = 0
870     COLOR 5
900     PRINT "       (s) fÅr Start"
950     PRINT "       (i) fÅr Instruktionen"
955     PRINT "       (f) fÅr Fragen auswÑhlen"
1000    INPUT "       (e) fÅr Ende > ", wahl$
1050    COLOR 15
1100    IF wahl$ = "e" THEN END
1150    IF wahl$ = "s" GOTO 1300
1200    IF wahl$ = "i" GOTO 3005
1210    IF wahl$ = "f" GOTO 1295
1290    PRINT ""
1292    PRINT "        WÑhl gefÑlligst richtig!"
1294    GOTO 850
1295    PRINT ""
        PRINT "         FRAGENTHEMA:"
        PRINT ""
        COLOR 3
PRINT "       (a) fÅr Allgemeinwissen"
PRINT "       (w) fÅr Wort- und Sprachspiele"
PRINT "       (c) fÅr Cartoons und Fernsehen"
INPUT "       (g) fÅr Alles > ", karte$
        GOTO 850
1300    FOR i% = 440 TO 1000 STEP 5
        SOUND i%, i% / 1000
        NEXT i%
        FOR durchgang = 1 TO runden
    
1305    CLS
1308    spieler = 1
1310    BEEP
1350    PRINT ""
1400    PRINT " "
1450    COLOR 20
1500    PRINT "                            Frage an "; name1$; ":"
1550    PRINT "                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
1600    PRINT " "
1650    GOSUB fragen
1700    CLS
1705    spieler = 2
1710    BEEP
1750    PRINT ""
1800    PRINT ""
1850    COLOR 20
1900    PRINT "                            Frage an "; name2$; ":"
1950    PRINT "                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
2000    PRINT ""
2050    GOSUB fragen
        NEXT durchgang
20049   CLS
20050   PRINT ""
        PLAY ">l4cl8cccl6p8dp8cp6dp6l1e"
        COLOR 12
        PRINT "                                AUSWERTUNG"
        PRINT "                         ************************"
        COLOR 15
        PRINT ""
        PRINT "                            "; name1$; " v.s. "; name2$
        PRINT ""
        COLOR 14
20051   PRINT "                      Punktezahl von "; name1$; ": "; punkte1
20052   PRINT "                      Punktezahl von "; name2$; ": "; punkte2
20053   PRINT ""
        COLOR 18
20054   IF punkte1 > punkte2 THEN PRINT "                        "; name1$; " hat GEWONNEN!"
        IF punkte1 < punkte2 THEN PRINT "                        "; name2$; " hat GEWONNEN!"
        IF punkte1 = punkte2 THEN PRINT "                         UNENTSCHIEDEN!"
        PRINT ""
        COLOR 11
        PRINT "                        Herzlichen GlÅckwunsch!"
        GOTO 850
3000    GOTO 1305
3005    CLS
3010    PRINT ""
3013    PRINT ""
        COLOR 14
3015    PRINT "                           INSTRUKTIONEN"
3020    PRINT "                       *********************"
        COLOR 6
3025    PRINT "      "; name1$; " und "; name2$; " beantworten abwechselnd die Fragen."
3030    PRINT "      Eingabe der Lîsung erfolgt durch ein Wort oder Zahl, also keine SÑtze!"
3035    PRINT "      Anfangsbuchstaben von Nomen mÅssen gross geschrieben werden."
3040    PRINT "      FÅr jede richtige Antwort gibt es einen Punkt. Das Spiel ist zuende,"
3045    PRINT "      wenn die Anzahl Runden abgelaufen sind, oder wenn das Spiel"
3048    PRINT "      abgebrochen wird."
        COLOR 11
3050    PRINT ""
3055    PRINT "      Programmierer:       Daniel Pauli, Hauptstr. 91"
3060    PRINT "                           8274 TÑgerwilen (CH)"
3065    PRINT "                           Version 1.1 , 1998"
3070    PRINT ""
3071    PRINT "      Unter Mitarbeit von: Urs Pauli"
3072    PRINT ""
        COLOR 20
3075    PRINT "      Unerlaubtes kopieren ist nicht gestattet!"
3076    PRINT ""
3080    GOTO 850
3084    x% = 0
        RANDOMIZE TIMER
        x% = INT(RND * 3) + 1
        IF x% = 1 GOTO 3085
        IF x% = 2 GOTO 11999
        IF x% = 3 GOTO 13999
fragen:
    IF karte$ = "w" GOTO 11999
    IF karte$ = "c" GOTO 13999
    IF karte$ = "g" GOTO 3084
'--------------------------------------------------- Allgemeines
3085 x% = 0
    COLOR 6
    RANDOMIZE TIMER
    x% = INT(RND * 21) + 1
    IF x% = 1 GOTO 10000
    IF x% = 2 GOTO 10010
    IF x% = 3 GOTO 10020
    IF x% = 4 GOTO 10030
    IF x% = 5 GOTO 10040
    IF x% = 6 GOTO 10050
    IF x% = 7 GOTO 10060
    IF x% = 8 GOTO 10070
    IF x% = 9 GOTO 10080
    IF x% = 10 GOTO 10090
    IF x% = 11 GOTO 10100
    IF x% = 12 GOTO 10110
    IF x% = 13 GOTO 10120
    IF x% = 14 GOTO 10130
    IF x% = 15 GOTO 10140
    IF x% = 16 GOTO 10150
    IF x% = 17 GOTO 10160
    IF x% = 18 GOTO 10170
    IF x% = 19 GOTO 10180
    IF x% = 20 GOTO 10190
    IF x% = 21 GOTO 19000
10000   PRINT "              Was ist ein Vergissmeinnicht? "
10001   INPUT "              ", antwort$
10002   PRINT ""
10003   IF antwort$ <> "Blume" THEN PRINT "              Richtig wÑre: Blume" ELSE 19005
10004   GOTO 20000
10010   PRINT "              Was ist ein Froschmann? "
10011   INPUT "              ", antwort$
10012   PRINT ""
10013   IF antwort$ <> "Taucher" THEN PRINT "              Richtig wÑre: Taucher" ELSE 19005
10014   GOTO 20000
10020   PRINT "              Welches Land beherrschte"
10021   INPUT "              Iwan der Schreckliche? ", antwort$
10022   PRINT ""
10023   IF antwort$ <> "Russland" THEN PRINT "              Richtig wÑre: Russland" ELSE 19005
10024   GOTO 20000
10030   PRINT "              Welche Farbe hat ein Saphir?"
10031   INPUT "              ", antwort$
10032   PRINT ""
10033   IF antwort$ <> "Blau" THEN PRINT "              Richtig wÑre: Blau" ELSE 19005
10034   GOTO 20000
10040   PRINT "              Welche dieser Zahlen ist keine Primzahl? "
10041   INPUT "              5, 7, 9 oder 11 ? ", antwort$
10042   PRINT ""
10043   IF antwort$ <> "9" THEN PRINT "              Richtig wÑre: 9" ELSE 19005
10044   GOTO 20000
10050   PRINT "              Was ist der Foxtrott? "
10051   INPUT "              ", antwort$
10052   PRINT ""
10053   IF antwort$ <> "Tanz" THEN PRINT "              Richtig wÑre: Tanz" ELSE 19005
10054   GOTO 20000
10060   PRINT "              Ist der Stamm der Buche rauh oder glatt?"
10061   INPUT "              ", antwort$
10062   PRINT ""
10063   IF antwort$ <> "glatt" THEN PRINT "              Richtig wÑre: glatt" ELSE 19005
10064   GOTO 20000
10070   PRINT "              Wieviel StÅck sind zwei Dutzend"
10071   INPUT "              und zehn StÅck? ", antwort$
10072   PRINT ""
10073   IF antwort$ <> "34" THEN PRINT "              Richtig wÑre: 34" ELSE 19005
10074   GOTO 20000
10080   PRINT "              Wie heisst die entgegengesetzte Richtung"
10081   INPUT "              zu Nordwest? ", antwort$
10082   PRINT ""
10083   IF antwort$ <> "SÅdost" THEN PRINT "              Richtig wÑre: SÅdost" ELSE 19005
10084   GOTO 20000
10090   PRINT "              Wie viele Stunden haben drei Tage? "
10091   INPUT "              ", antwort$
10092   PRINT ""
10093   IF antwort$ <> "72" THEN PRINT "              Richtig wÑre: 72" ELSE 19005
10094   GOTO 20000
10100   PRINT "              Was bedeutet die AbkÅrzung IQ ?"
10101   INPUT "              (Achtung, Rechtschreibung!) ", antwort$
10102   PRINT ""
10103   IF antwort$ <> "Intelligenzquotient" THEN PRINT "              Richtig wÑre: Intelligenzquotient" ELSE 19005
10104   GOTO 20000
10110   PRINT "              Wie nennt man die Lederbox fÅr"
10111   INPUT "              eine Pistole? ", antwort$
10112   PRINT ""
10113   IF antwort$ <> "Pistolenhalfter" THEN PRINT "             Richtig wÑre: Pistolenhalfter" ELSE 19005
10114   GOTO 20000
10120   PRINT "              Was ist ein Bizeps? "
10121   INPUT "              ", antwort$
10122   PRINT ""
10123   IF antwort$ <> "Oberarmmuskel" THEN PRINT "              Richtig wÑre: Oberarmmuskel" ELSE 19005
10124   GOTO 20000
10130   PRINT "              Welches Land ist fÅr seine"
10131   INPUT "              WindmÅhlen bekannt? ", antwort$
10132   PRINT ""
10133   IF antwort$ <> "Holland" THEN PRINT "              Richtig wÑre: Holland" ELSE 19005
10134   GOTO 20000
10140   PRINT "              Was ist lÑnger, ein Meter oder"
10141   INPUT "              ein Yard? ", antwort$
10142   PRINT ""
10143   IF antwort$ <> "Meter" THEN PRINT "              Richtig wÑre: Meter" ELSE 19005
10144   GOTO 20000
10150   PRINT "              Wie heisst die Einheit der"
10151   INPUT "              elektrischen Leistung? ", antwort$
10152   PRINT ""
10153   IF antwort$ <> "Watt" THEN PRINT "              Richtig wÑre: Watt" ELSE 19005
10154   GOTO 20000
10160   PRINT "              Bei welcher Zahl glauben viele"
10161   INPUT "              Leute an UnglÅck? ", antwort$
10162   PRINT ""
10164   IF antwort$ <> "13" THEN PRINT "              Richtig wÑre: 13" ELSE 19005
10165   GOTO 20000
10170   PRINT "              Eine Wolkenart ist ein ...?"
10171   INPUT "              ", antwort$
10172   PRINT ""
10173   IF antwort$ <> "Kumulus" THEN PRINT "              Richtig wÑre: Kumulus" ELSE 19005
10174   GOTO 20000
10180   PRINT "              Wieviel Winkelgrad hat ein Kreis? "
10181   INPUT "              (¯- Zeichen nicht vergessen!) ", antwort$
10182   PRINT ""
10183   IF antwort$ <> "360¯" THEN PRINT "              Richtig wÑre: 360¯" ELSE 19005
10184   GOTO 20000
10190   PRINT "              Ein Domino-Spiel hat bis"
10191   INPUT "              zu _____ Steine. ", antwort$
10192   PRINT ""
10193   IF antwort$ <> "45" THEN PRINT "              Richtig wÑre: 45" ELSE 19005
10194   GOTO 20000
'-------------------------------------------------- Wortspiele
11999   x% = 0
        COLOR 6
        RANDOMIZE TIMER
        x% = INT(RND * 17) + 1
        IF x% = 1 GOTO 12000
        IF x% = 2 GOTO 12010
        IF x% = 3 GOTO 12020
        IF x% = 4 GOTO 12030
        IF x% = 5 GOTO 12040
        IF x% = 6 GOTO 12050
        IF x% = 7 GOTO 12060
        IF x% = 8 GOTO 12070
        IF x% = 9 GOTO 12080
        IF x% = 10 GOTO 12090
        IF x% = 11 GOTO 12100
        IF x% = 12 GOTO 12110
        IF x% = 13 GOTO 12120
        IF x% = 14 GOTO 12130
        IF x% = 15 GOTO 12140
        IF x% = 16 GOTO 12150
'        IF x% = 17 GOTO 12160
'        IF x% = 18 GOTO 12170
'        IF x% = 19 GOTO 12180
'        IF x% = 20 GOTO 12190
         IF x% = 21 GOTO 19000
12000   PRINT "              So schnell wie die _____!"
12001   INPUT "              ", antwort$
12002   PRINT ""
12003   IF antwort$ <> "Feuerwehr" THEN PRINT "              Richtig wÑre: Feurewehr" ELSE 19005
12004   GOTO 20000
12010   PRINT "              Ein anderes Wort fÅr <alle"
12011   INPUT "              sieben Tage>? ", antwort$
12012   PRINT ""
12013   IF antwort$ <> "wîchentlich" THEN PRINT "              Richtig wÑre: wîchentlich" ELSE 19005
12014   GOTO 20000
12020   PRINT "              ErgÑnze zum Wort: _____panse"
12021   INPUT "              ", antwort$
12022   PRINT ""
12023   IF antwort$ <> "Schim" THEN PRINT "              Richtig wÑre: Schim" ELSE 19005
12024   GOTO 20000
12030   PRINT "              Wortpaar: Rock and _____"
12031   INPUT "              ", antwort$
12032   PRINT ""
12033   IF antwort$ <> "Roll" THEN PRINT "              Richtig wÑre: Roll" ELSE 19005
12034   GOTO 20000
12040   PRINT "              Wie sagt man noch fÅr <alle "
12041   INPUT "              60 Minuten>? ", antwort$
12042   PRINT ""
12043   IF antwort$ <> "stÅndlich" THEN PRINT "               Richtig wÑre: stÅndlich" ELSE 19005
12044   GOTO 20000
12050   PRINT "              Wie lautet das englische Wort"
12051   INPUT "              fÅr <Brot>? ", antwort$
12052   PRINT ""
12053   IF antwort$ <> "Bread" THEN PRINT "              Richtig wÑre: Bread" ELSE 19005
12054   GOTO 20000
12060   PRINT "              Wie schreibt man <drei> auf"
12061   INPUT "              franzîsisch? ", antwort$
12062   PRINT ""
12063   IF antwort$ <> "trois" THEN PRINT "              Richtig wÑre: trois" ELSE 19005
12064   GOTO 20000
12070   PRINT "              Ordne die Buchstaben richtig:"
12071   INPUT "              Dungpid ", antwort$
12072   PRINT ""
12073   IF antwort$ <> "Pudding" THEN PRINT "              Richtig wÑre: Pudding" ELSE 19005
12074   GOTO 20000
12080   PRINT "              Welchen Zahn braucht man, um sehr schnell"
12081   INPUT "              zu sein (Redensart)? ", antwort$
12082   PRINT ""
12083   IF antwort$ <> "Affenzahn" THEN PRINT "              Richtig wÑre: Affenzahn" ELSE 19005
12084   GOTO 20000
12090   PRINT "              Wie viele Vokale sind normalerweise"
12091   INPUT "              in einer Silbe enthalten? ", antwort$
12092   PRINT ""
12093   IF antwort$ <> "einer" THEN PRINT "              Richtig wÑre: einer" ELSE 19005
12094   GOTO 20000
12100   PRINT "              Ein anderes Wort fÅr <Wohnwagen>? "
12101   INPUT "              ", antwort$
12102   PRINT ""
12103   IF antwort$ <> "Caravan" THEN PRINT "              Richtig wÑre: Caravan" ELSE 19005
12104   GOTO 20000
12110   PRINT "              Bei Nacht und _____"
12111   INPUT "              ", antwort$
12112   PRINT ""
12113   IF antwort$ <> "Nebel" THEN PRINT "              Richtig wÑre: Nebel" ELSE 19005
12114   GOTO 20000
12120   PRINT "              Was bedeutet: < ^)&'*+#Ô·/ı-,{ >?"
12121   INPUT "              ", antwort$
12122   PRINT ""
12123   IF antwort$ <> "Schimpfwort" THEN PRINT "              Richtig wÑre: Schimpfwort",  ELSE 19005
12124   GOTO 20000
12130   PRINT "              Wer ist der beste Koch (Sprichwort)?"
12131   INPUT "              ", antwort$
12132   PRINT ""
12133   IF antwort$ <> "Hunger" THEN PRINT "              Richtig wÑre: Hunger" ELSE 19005
12134   GOTO 20000
12140   PRINT "              ErgÑnze zum Wort: <Mot...ad>"
12141   INPUT "              ", antwort$
12142   PRINT ""
12143   IF antwort$ <> "orr" THEN PRINT "              Richtig wÑre: orr" ELSE 19005
12144   GOTO 20000
12150   PRINT "              Wie geht diese Reihenfolge weiter?"
12151   INPUT "              E, Z, D, V, F,... (zwei Buchstaben) ", antwort$
12152   PRINT ""
12153   IF antwort$ <> "ss" THEN PRINT "              Richtig wÑre: ss (1, 2, 3, 4, 5, 6, 7,...)else 19005"
12154   GOTO 20000


'----------------------------------------------------------------- Cartoon
13999   x% = 0
        COLOR 6
        RANDOMIZE TIMER
        x% = INT(RND * 3) + 1
        IF x% = 1 GOTO 14000
        IF x% = 2 GOTO 14010
'        IF x% = 3 GOTO 14020
'        IF x% = 4 GOTO 14030
'        IF x% = 5 GOTO 14040
'        IF x% = 6 GOTO 14050
'        IF x% = 7 GOTO 14060
'        IF x% = 8 GOTO 14070
'        IF x% = 9 GOTO 14080
'        IF x% = 10 GOTO 14090
'        IF x% = 11 GOTO 14100
'        IF x% = 12 GOTO 14110
'        IF x% = 13 GOTO 14120
'        IF x% = 14 GOTO 14130
'        IF x% = 15 GOTO 14140
'        IF x% = 16 GOTO 14150
'        IF x% = 17 GOTO 14160
'        IF x% = 18 GOTO 14170
'        IF x% = 19 GOTO 14180
'        IF x% = 20 GOTO 14190
         IF x% = 21 GOTO 19000
14000   PRINT "              Welcher Marx-Brother ist stumm"
14001   INPUT "              und spielt Harfe? ", antwort$
14002   PRINT ""
14003   IF antwort$ <> "Harpo" THEN PRINT "              Richtig wÑre: Harpo" ELSE 19005
14004   GOTO 20000
14010   PRINT "              Wie heisst der berÅhmte Fernseh-"
14011   INPUT "              specht mit Vornamen? ", antwort$
14012   PRINT ""
14013   IF antwort$ <> "Woody" THEN PRINT "              Richtig wÑre: Woody" ELSE 19005
14014   GOTO 20000
'---------------------------------------------------- Bonus
        
19000   COLOR 13
        a% = 0
        b% = 0
        c% = 0
        d% = 0
        z% = 0
        y = 0
        bonus = 0
        PLAY "p2l2b>l6cdp5l1g<l2al5b>l1c"
        PRINT "                 BONUS - Frage"
        PRINT "              *******************"
        PRINT ""
        COLOR 6
        RANDOMIZE TIMER
        a% = INT(RND * 9999) + 1
        b% = INT(RND * 9999) + 1
        c% = INT(RND * 9999) + 1
        d% = INT(RND * 9999) + 1
        z% = INT(RND * 4) + 1
        PRINT "              Merke dir folgende Zahlen, die kurz zu sehen sind:"
        INPUT "              drÅcke (ENTER) fÅr Start.", sdztr$
        PRINT ""
        PRINT "          1)  "; a%
        PRINT "          2)  "; b%
        PRINT "          3)  "; c%
        PRINT "          4)  "; d%
        FOR pause = 1 TO 50000
        NEXT pause
        BEEP
        CLS
        PRINT ""
        PRINT ""
        IF z% = 1 THEN y% = a%
        IF z% = 2 THEN y% = b%
        IF z% = 3 THEN y% = c%
        IF z% = 4 THEN y% = d%
        COLOR 5
        PRINT "              Zeig' was du kannst... Es handelt sich um 10 punkte!"
        COLOR 6
        PRINT ""
        PRINT "              Gesucht wird: "; z%
        INPUT "              Zahl eingeben > ", bonus
        IF bonus = y% GOTO 19001
        GOTO 20000
19001   PRINT ""
        COLOR 10
        PRINT "                      Richtig!"
        COLOR 15
        PRINT "                Du erhÑltst 10 Punkte"
        FOR pause = 1 TO 15000
        NEXT pause
        IF spieler = 1 THEN punkte1 = punkte1 + 10
        IF spieler = 2 THEN punkte2 = punkte2 + 10
        COLOR 15
        GOTO 30000
'------------------------------------------------------- richtig / falsch
19005   PRINT ""
19006   COLOR 10
19007   PRINT "                      Richtig!"

        
        FOR pause = 1 TO 15000
        NEXT pause
        IF spieler = 1 THEN punkte1 = punkte1 + 1
        IF spieler = 2 THEN punkte2 = punkte2 + 1
       
19008   COLOR 15
19010   GOTO 30000
20000   PRINT ""
20010   COLOR 20
20020   PRINT "                      Falsch!"
20030   COLOR 15
20031   PRINT ""
        z$ = " "
        COLOR 9
        INPUT "         (a) fÅr abbrechen, (ENTER) fÅr weiter ", z$
        IF z$ = "a" GOTO 850
30000   RETURN
        END

