      ******************************************************************
      * Author:
      * Date:
      * Purpose:
      * Tectonics: cobc
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. MIS-DATOS.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NOMBRE PIC X(20) VALUE "Omar".
       01 EDAD PIC 9(2) VALUE 21.
       PROCEDURE DIVISION.
            DISPLAY "Mi nombre es " NOMBRE.
            DISPLAY "Mi edad es " EDAD.
            STOP RUN.
       END PROGRAM MIS-DATOS.
