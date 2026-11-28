#set par(
  hanging-indent: 0pt,
  first-line-indent: 0pt,
  spacing: 1em,
  justify: true,
)

#set page(paper: "a4", margin: 2cm)
#set text(font: "New Computer Modern", size: 11pt)

== Capitulo 2. Tipos de Lauyout Pane

JavaFX proporciona un total de ocho tipos distintos de paneles de distribución, todos definidos por clases dentro del paquete javafx.scene.layout.

Un *layout pane* es es un componente que permite organizar y distribuir otros componentes visuales dentro de una interfaz.

Cuando se quieren colocar mas de dos componentes en una interfaz, por ejemplo dos botones, o un boton y una etiqueta entonces es requerido el uso de un layout.

El problema surge porque se podria colocar cada elemento manualmente, pero eso sería complicado de mantener, tambien seria muy tardado de construir al tener que especificar por coordenadas elemento por elemento.

Los *Layout Panes* solucionan ese problema: permiten organizar automáticamente los componentes siguiendo determinadas reglas.

Los Layout Panes disponibles en JavaFX son 8 y son los siguientes:

*AnchorPane*: Permite posicionar componentes a una distancia determinada de los bordes del contenedor.

Ejemplo: colocar un botón a 20 píxeles del borde derecho y 10 del borde superior.

Método: setTopAnchor(), setRightAnchor(), etc.

#figure(
  align(center)[
    #image("imagenes/anchor_pane.png", width: 60%)
  ],
)

*BorderPane*: Divide el espacio en cinco regiones: superior, inferior, izquierda, derecha y centro.

Ejemplo: una aplicación con menú superior, barra lateral y contenido central.

Métodos: setTop(), setBottom(), setLeft(), setRight() y setCenter().

#figure(
  align(center)[
    #image("imagenes/border_pane.png", width: 60%)
  ],
)

*FlowPane*: Organiza los elementos consecutivamente y pasa a una nueva fila o columna cuando ya no hay espacio.

Ejemplo: una galería de etiquetas o botones que se acomodan según el tamaño disponible.

Permite distribuir horizontal o verticalmente.

#figure(
  align(center)[
    #image("imagenes/flow_pane.png", width: 60%)
  ],
)

*GridPane*: Organiza componentes en una cuadrícula de filas y columnas.

Ejemplo: una calculadora, un formulario de registro o un teclado numérico.

Método: add(node, columnIndex, rowIndex)

#figure(
  align(center)[
    #image("imagenes/grid_pane.png", width: 60%)
  ],
)

*HBox*: Organiza los componentes horizontalmente, uno al lado del otro.

Ejemplo: una barra de herramientas con botones de guardar, editar y eliminar.

Método: getChildren().addAll(...)

#figure(
  align(center)[
    #image("imagenes/hbox_pane.png", width: 60%)
  ],
)

*StackPane*: Coloca los componentes uno encima de otro, formando capas.

Ejemplo: colocar un texto sobre una imagen o un botón encima de un fondo.

Método: getChildren().add(...).

#figure(
  align(center)[
    #image("imagenes/stack_pane.png", width: 60%)
  ],
)

*TilePane*: Organiza los componentes en espacios o casillas de tamaño uniforme.

Ejemplo: una galería de imágenes o una colección de botones con distribución uniforme.

Se parece a FlowPane, pero utiliza espacios de tamaño uniforme.

#figure(
  align(center)[
    #image("imagenes/tile_pane.png", width: 60%)
  ],
)

*VBox*: Organiza los componentes verticalmente, uno debajo del otro.

Ejemplo: un formulario con nombre, correo electrónico, contraseña y botón de registro.

Método: getChildren().addAll(...).

#figure(
  align(center)[
    #image("imagenes/vbox_pane.png", width: 60%)
  ],
)

Lo mas importante de todo esto es que no estás limitado a utilizar un solo contenedor por aplicación.

Puedes colocar un contenedor dentro de otro. Esto se conoce como anidamiento de contenedores (*Nested Layout Panes*).

=== Aclaracion de dudas

La diferencia entre *GridPane* y *TilePane* es que ambos organizan componentes en forma de cuadrícula, pero te ofrecen un nivel de control diferente sobre su distribución y tamaño.

- *GridPane*: tú decides en qué fila y columna colocar cada componente.
- *TilePane*: JavaFX distribuye automáticamente los componentes en casillas de tamaño uniforme.

=== GridPane

GridPane organiza los componentes mediante filas y columnas.

Lo interesante es que puedes decidir exactamente dónde colocar cada elemento.

#figure(
  align(center)[
    #image("imagenes/grid_pane_mejorado.png", width: 60%)
  ],
)
Se agrega de la siguiente forma:

```java
pane.add(componente, columna, fila);
```

Una característica muy interesante es que puedes hacer que un componente ocupe varias filas o columnas.

Por ejemplo:

```java
GridPane pane = new GridPane();
Button button = new Button("Botón grande");
pane.add(button, 0, 0, 2, 1);
```

En este caso:
- 0: columna inicial.
- 0: fila inicial.
- 2: ocupará dos columnas.
- 1: ocupará una fila.

*TilePane*

TilePane también organiza elementos en filas y columnas, pero tiene una particularidad:

Todos los componentes se colocan dentro de casillas de tamaño uniforme.

No necesitas indicar manualmente las coordenadas de cada componente.

#figure(
  align(center)[
    #image("imagenes/tile_map_prueba.png", width: 25%)
  ],
)

#figure(
  align(center)[
    #image("imagenes/tile_map_prueba_dos.png", width: 15%)
  ],
)

Metodos y funcion

*setHgap*(10)	Establece 10 píxeles de separación horizontal.

*setVgap*(10)	Establece 10 píxeles de separación vertical.

*setPrefColumns*(3)	Establece 3 columnas preferidas.

*getChildren().addAll()*	Agrega los componentes al contenedor.

=== Practica

Se realizo un programa que solicita hacer click sobre un boton que aparece en el centro de la interfaz, y arriba a la izquierda se muestra una etiqueta que muestra cuantas veces se ha dado click sobre el boton.
