      ******************************************************************
      * Author:kahina lounis
      * Date:15 jan 2026
      * Purpose:
      * Tectonics: cobc
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. BATCH-BANQUE.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.

           SELECT F-IN
               ASSIGN TO "mouvements.txt"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-FS-IN.

           SELECT F-ERR
               ASSIGN TO "erreurs.txt"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-FS-ERR.

       DATA DIVISION.
       FILE SECTION.

       FD F-IN.
       01 REC-IN.
       05 IN-TYPE    PIC X.
       05 IN-AMT-STR PIC X(5).

       FD F-ERR.
       01 REC-ERR PIC X(6).

       WORKING-STORAGE SECTION.

       *> ===== FICHIERS =====
       01 WS-FS-IN     PIC XX.
       01 WS-FS-ERR    PIC XX.

       *> ===== INDICATEURS =====
       01 WS-EOF       PIC X VALUE "N".

       *> ===== MONTANTS =====
       01 WS-DEBIT     PIC 9(7) VALUE 0.
       01 WS-CREDIT    PIC 9(7) VALUE 0.
       01 WS-AMOUNT    PIC 9(5).
       01 WS-SOLDE     PIC S9(7) VALUE 0.

       *> ===== COMPTEURS =====
       01 WS-COUNT-READ     PIC 9(7) VALUE 0.
       01 WS-COUNT-ERROR    PIC 9(7) VALUE 0.

       PROCEDURE DIVISION.

       MAIN-PROCESS.

           PERFORM INIT-PROGRAM
           PERFORM PROCESS-FILE
           PERFORM END-PROGRAM

           STOP RUN.

       *> =========================
       *> INITIALISATION
       *> =========================
       INIT-PROGRAM.

           OPEN INPUT F-IN
           IF WS-FS-IN NOT = "00"
               DISPLAY "Erreur ouverture fichier entrée"
               STOP RUN
           END-IF

           OPEN OUTPUT F-ERR
           IF WS-FS-ERR NOT = "00"
               DISPLAY "Erreur ouverture fichier erreurs"
               STOP RUN
           END-IF.

       *> =========================
       *> TRAITEMENT PRINCIPAL
       *> =========================
       PROCESS-FILE.

           PERFORM READ-FILE
           PERFORM UNTIL WS-EOF = "Y"
               PERFORM VALIDATE-AND-PROCESS
               PERFORM READ-FILE
           END-PERFORM.

       *> =========================
       *> LECTURE FICHIER
       *> =========================
       READ-FILE.

           READ F-IN
            AT END
                MOVE "Y" TO WS-EOF
            NOT AT END
               ADD 1 TO WS-COUNT-READ
           END-READ.

       *> =========================
       *> VALIDATION + CALCUL
       *> =========================
       VALIDATE-AND-PROCESS.

           MOVE FUNCTION TRIM(IN-AMT-STR)
                TO IN-AMT-STR

           IF IN-AMT-STR NUMERIC
              AND (IN-TYPE = 'D' OR IN-TYPE = 'C')

               MOVE FUNCTION NUMVAL(IN-AMT-STR)
                    TO WS-AMOUNT

               IF IN-TYPE = 'D'
                   ADD WS-AMOUNT TO WS-DEBIT
               ELSE
                   ADD WS-AMOUNT TO WS-CREDIT
               END-IF

           ELSE
               PERFORM WRITE-ERROR
           END-IF.

       *> =========================
       *> GESTION DES ERREURS
       *> =========================
       WRITE-ERROR.

           MOVE REC-IN TO REC-ERR
           WRITE REC-ERR
           ADD 1 TO WS-COUNT-ERROR.

       *> =========================
       *> FIN DE PROGRAMME
       *> =========================
       END-PROGRAM.

           CLOSE F-IN
           CLOSE F-ERR

           SUBTRACT WS-DEBIT FROM WS-CREDIT
               GIVING WS-SOLDE
           DISPLAY "------------------------------"
           DISPLAY "BATCH BANQUE - RESULTATS"
           DISPLAY "------------------------------"
           DISPLAY "Total Débits  = " WS-DEBIT
           DISPLAY "Total Crédits = " WS-CREDIT
           DISPLAY "Solde Final   = " WS-SOLDE.

       END PROGRAM BATCH-BANQUE.
