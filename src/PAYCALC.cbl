       IDENTIFICATION DIVISION.
       PROGRAM-ID. PAYCALC.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMP-FILE ASSIGN TO "data/input.txt"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-STATUS.
       DATA DIVISION.
       FILE SECTION.
       FD  EMP-FILE.
       COPY EMPREC.
       WORKING-STORAGE SECTION.
       01  WS-STATUS           PIC XX.
       01  WS-EOF              PIC X VALUE "N".
       01  WS-PAY              PIC 9(7)V99.
       01  WS-TOTAL            PIC 9(8)V99 VALUE 0.
       01  WS-PAY-OUT          PIC Z(6)9.99.
       01  WS-TOTAL-OUT        PIC Z(7)9.99.
       PROCEDURE DIVISION.
       MAIN-PARA.
           OPEN INPUT EMP-FILE
           IF WS-STATUS NOT = "00"
               DISPLAY "CANNOT OPEN INPUT, STATUS " WS-STATUS
               MOVE 12 TO RETURN-CODE
               STOP RUN
           END-IF
           PERFORM UNTIL WS-EOF = "Y"
               READ EMP-FILE
                   AT END MOVE "Y" TO WS-EOF
                   NOT AT END PERFORM PAY-PARA
               END-READ
           END-PERFORM
           CLOSE EMP-FILE
           MOVE WS-TOTAL TO WS-TOTAL-OUT
           DISPLAY "TOTAL " WS-TOTAL-OUT
           STOP RUN.
       PAY-PARA.
           COMPUTE WS-PAY ROUNDED = EMP-HOURS * EMP-RATE
           ADD WS-PAY TO WS-TOTAL
           MOVE WS-PAY TO WS-PAY-OUT
           DISPLAY EMP-ID " " EMP-NAME " " WS-PAY-OUT.
