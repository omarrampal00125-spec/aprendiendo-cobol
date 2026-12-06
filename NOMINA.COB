      ******************************************************************
      * Author:
      * Date:
      * Purpose:
      * Tectonics: cobc
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. NOMINA.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NOMBRE   PIC X(30).
       01 HORAS    PIC 999.
       01 PAGO-HORA PIC 999V99.
       01 BRUTO    PIC 9999V99.
       01 DESCUENTO PIC 99999V99.
       01 NETO     PIC 99999V99.
       PROCEDURE DIVISION.
           DISPLAY "NOMINA DE EMPLEO".
           DISPLAY "Escribe el nombre del empleado: ".
           ACCEPT NOMBRE.
           DISPLAY "Escribe las horas del trabajo: ".
           ACCEPT HORAS.
           DISPLAY "Escribe el pago por hora: ".
           ACCEPT PAGO-HORA.
           COMPUTE BRUTO = HORAS * PAGO-HORA.
           IF BRUTO > 5000
               COMPUTE DESCUENTO = BRUTO * 0.10
           ELSE
               MOVE 0 TO DESCUENTO
           END-IF.
           COMPUTE NETO = BRUTO - DESCUENTO.
           DISPLAY "______________________________".
           DISPLAY "Empleado: " NOMBRE.
           DISPLAY "Sueldo bruto: " BRUTO.
           DISPLAY "Descuento: " DESCUENTO.
           DISPLAY "Sueldo neto: " NETO.
           DISPLAY "______________________________".
            STOP RUN.
       END PROGRAM NOMINA.
