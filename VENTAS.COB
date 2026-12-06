      ******************************************************************
      * Author:
      * Date:
      * Purpose:
      * Tectonics: cobc
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. VENTAS.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARCH-VENTAS ASSIGN TO "VENTAS.DAT"
               ORGANIZATION IS LINE SEQUENTIAL.
       DATA DIVISION.
       FILE SECTION.
       FD  ARCH-VENTAS.
       01  REG-VENTA.
           05 NOMBRE-V     PIC X(20).
           05 CANTIDAD     PIC 999.
           05 PRECIO-U     PIC 9999V99.
       WORKING-STORAGE SECTION.
       01  FIN-ARCHIVO  PIC X VALUE "N".
       01  TOTAL-VENTA  PIC 99999V99.
       01  GRAN-TOTAL   PIC 999999V99 VALUE 0.
       PROCEDURE DIVISION.
           OPEN INPUT ARCH-VENTAS.
           READ ARCH-VENTAS.
               AT END MOVE "S" TO FIN-ARCHIVO
           END-READ.
           PERFORM UNTIL FIN-ARCHIVO = "S"
               COMPUTE TOTAL-VENTA = CANTIDAD * PRECIO-U
               ADD TOTAL-VENTA TO GRAN-TOTAL
               DISPLAY NOMBRE-V "  Cantidad: " CANTIDAD
                   "  Total: " TOTAL-VENTA
               READ ARCH-VENTAS
                   AT END MOVE "S" TO FIN-ARCHIVO
               END-READ
           END-PERFORM.
           CLOSE ARCH-VENTAS.
           DISPLAY "______________________________".
           DISPLAY "Gran total: " GRAN-TOTAL.
           STOP RUN.
       END PROGRAM VENTAS.
