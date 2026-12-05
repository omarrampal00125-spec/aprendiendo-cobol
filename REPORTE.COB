      ******************************************************************
      * Author:
      * Date:
      * Purpose:
      * Tectonics: cobc
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. REPORTE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NOMBRE  PIC X(30).
       01 CALIF1  PIC 99V9.
       01 CALIF2  PIC 99V9.
       01 CALIF3  PIC 99V9.
       01 PROMEDIO PIC 99V99.
       PROCEDURE DIVISION.
           DISPLAY "REPORTE DE CALIFICACIONES".
           DISPLAY "Escribe el nombre del alumno: ".
           ACCEPT NOMBRE.
           DISPLAY "Escribe la primera calificacion: ".
           ACCEPT CALIF1.
           DISPLAY "Escribe la segunda calificacion: ".
           ACCEPT CALIF2.
           DISPLAY "Escribe la tercera calificacion: ".
           ACCEPT CALIF3.
           COMPUTE PROMEDIO = (CALIF1 + CALIF2 + CALIF3) / 3.
           DISPLAY "______________________________".
           DISPLAY "Alumno: " NOMBRE.
           DISPLAY "Calificacion 1: " CALIF1.
           DISPLAY "Calificacion 2: " CALIF2.
           DISPLAY "Calificacion 3: " CALIF3.
           DISPLAY "Promedio: " PROMEDIO.
           IF PROMEDIO >= 6
               DISPLAY "Resultado: APROBADO"
           ELSE
               DISPLAY "Resultado: REPROBADO"
           END-IF
           DISPLAY "______________________________".
            STOP RUN.
       END PROGRAM REPORTE.
