      ******************************************************************
      * Author:
      * Date:
      * Purpose:
      * Tectonics: cobc
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CATALOGO.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 TABLA-PRODUCTOS.
           05 PRODUCTO OCCURS 5 TIMES INDEXED BY IND.
              10 CODIGO    PIC 9(3).
              10 NOMBRE-PROD PIC X(20).
              10 PRECIO    PIC 9999V99.
       01 OPCION    PIC 9.
       01 COD-BUS   PIC 9(3).
       01 CONT      PIC 9 VALUE 1.
       PROCEDURE DIVISION.
           MOVE 101 TO CODIGO(1).
           MOVE "Teclado" TO NOMBRE-PROD(1).
           MOVE 250.00 TO PRECIO(1).
           MOVE 102 TO CODIGO(2).
           MOVE "Mouse" TO NOMBRE-PROD(2).
           MOVE 180.00 TO PRECIO(2).
           MOVE 103 TO CODIGO(3).
           MOVE "Monitor" TO NOMBRE-PROD(3).
           MOVE 1500.00 TO PRECIO(3).
           MOVE 104 TO CODIGO(4).
           MOVE "Laptop" TO NOMBRE-PROD(4).
           MOVE 8500.00 TO PRECIO(4).
           MOVE 105 TO CODIGO(5).
           MOVE "Impresora" TO NOMBRE-PROD(5).
           MOVE 1200.00 TO PRECIO(5).
           MOVE 0 TO OPCION.
           PERFORM UNTIL OPCION = 3
               DISPLAY "______________________________".
               DISPLAY "1. Buscar producto".
               DISPLAY "2. Listar productos".
               DISPLAY "3. Salir".
               DISPLAY "Elige una opcion: ".
               ACCEPT OPCION
               EVALUATE OPCION
                   WHEN 1
                       DISPLAY "Escribe el codigo: ".
                       ACCEPT COD-BUS
                       SET IND TO 1
                       SEARCH PRODUCTO
                           AT END DISPLAY "No encontrado"
                           WHEN CODIGO(IND) = COD-BUS
                               DISPLAY "Producto: " NOMBRE-PROD(IND)
                               DISPLAY "Precio: " PRECIO(IND)
                       END-SEARCH
                   WHEN 2
                       PERFORM VARYING CONT FROM 1 BY 1
                           UNTIL CONT > 5
                           DISPLAY CODIGO(CONT) " "
                               NOMBRE-PROD(CONT) " " PRECIO(CONT)
                       END-PERFORM
                   WHEN 3
                       DISPLAY "Adios"
                   WHEN OTHER
                       DISPLAY "Opcion no valida"
               END-EVALUATE
           END-PERFORM.
           STOP RUN.
       END PROGRAM CATALOGO.
