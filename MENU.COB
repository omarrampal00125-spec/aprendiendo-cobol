      ******************************************************************
      * Author:
      * Date:
      * Purpose:
      * Tectonics: cobc
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. MENU.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 OPCION    PIC 9.
       01 NUM1      PIC 99.
       01 NUM2      PIC 99.
       01 RESULTADO PIC S999.
       PROCEDURE DIVISION.
       MAIN.
           PERFORM MENU-PRINCIPAL UNTIL OPCION=3
           STOP RUN.
       MENU-PRINCIPAL.
           DISPLAY "==== MENU ===="
           DISPLAY "1. Sumar"
           DISPLAY "2. Restar"
           DISPLAY "3. Salir"
           DISPLAY "Elige una opcion: "
           ACCEPT OPCION
           EVALUATE OPCION
               WHEN 1
                   PERFORM SUMAR
               WHEN 2
                   PERFORM RESTAR
               WHEN 3
                   DISPLAY "Adios, OMAR"
               WHEN OTHER
                   DISPLAY "Opcion no valida"
           END-EVALUATE.
       SUMAR.
           DISPLAY "Escribe el primer numero: "
           ACCEPT NUM1
           DISPLAY "Escribe el segundo numero: "
           ACCEPT NUM2
           COMPUTE RESULTADO = NUM1 + NUM2
           DISPLAY "La suma es: " RESULTADO.
       RESTAR.
           DISPLAY "Escribe el primer numero: "
           ACCEPT NUM1
           DISPLAY "Escribe el segundo numero: "
           ACCEPT NUM2
           COMPUTE RESULTADO = NUM1 - NUM2
           DISPLAY "La resta es: " RESULTADO.
       END PROGRAM MENU.
