      ******************************************************************
      * Author:
      * Date:
      * Purpose:
      * Tectonics: cobc
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. IF-ELSE.

       environment division.
       configuration section.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 variable1   pic 99.
       01 variable2   pic 99.
       PROCEDURE DIVISION.

            DISPLAY "Escribe la variable1"
            accept variable1
            display "Escribe la variable2"
            accept variable2

            if variable1 > variable2
                display "La variable es mayor"

           else
               display "La variable no es mayor"
           end-if

            STOP 'Pulsa intro para salir'.
            goback.

       END PROGRAM IF-ELSE.
