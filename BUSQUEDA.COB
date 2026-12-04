      ******************************************************************
      * Author:
      * Date:
      * Purpose:
      * Tectonics: cobc
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. BUSQUEDA.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 TABLA-ALUMNOS.
           05 ALUMNO OCCURS 5 TIMES INDEXED BY IDX.
              10 CODIGO PIC 9(3).
              10 NOMBRE PIC X(10).
       01 CODIGO-BUSCAR PIC 9(3).
       PROCEDURE DIVISION.
           MOVE 101 TO CODIGO(1)
           MOVE "OMAR" TO NOMBRE(1)
           MOVE 102 TO CODIGO(2)
           MOVE "ANA" TO NOMBRE(2)
           MOVE 103 TO CODIGO(3)
           MOVE "LUIS" TO NOMBRE(3)
           MOVE 104 TO CODIGO(4)
           MOVE "MARIA" TO NOMBRE(4)
           MOVE 105 TO CODIGO(5)
           MOVE "CARLOS" TO NOMBRE(5)
           DISPLAY "Escribe el codigo a buscar: "
           ACCEPT CODIGO-BUSCAR
           SEARCH ALUMNO
               AT END DISPLAY "No encontrado"
               WHEN CODIGO(IDX) = CODIGO-BUSCAR
                   DISPLAY "Encontrado: " NOMBRE(IDX)
       END-SEARCH
       STOP RUN.
