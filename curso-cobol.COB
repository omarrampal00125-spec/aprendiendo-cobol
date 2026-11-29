      ******************************************************************
      * Author:
      * Date:
      * Purpose:
      * Tectonics: cobc
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. Program.

       environment division.
       configuration section.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 area-de-trabajo.
           05 nombre PIC X(20).
       PROCEDURE DIVISION.

            DISPLAY "Ingresa tu nombre:"
            accept nombre
            DISPLAY "Bienvenido al mundo de cobol " nombre
            stop "Pulsa intro para salir".

       END PROGRAM Program.
