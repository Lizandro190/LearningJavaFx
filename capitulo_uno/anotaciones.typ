#set par(
  hanging-indent: 0pt,
  first-line-indent: 0pt,
  spacing: 1em,
  justify: true,
)

#set page(paper: "a4", margin: 2cm)
#set text(font: "New Computer Modern", size: 11pt)

== Capitulo 1. Hola mundo en JavaFx

Java Fx es una biblioteca para construir interfaces de usuario modernas, lo que se usaba antes es Java Swing pero este es anticuado y no contiene muchas funcionalidades actuales, por eso vale mas la pena invertir el tiempo en comprender bien como es que funciona y practicar con interfaces en Java Fx.

Una de las funcionalides mas importantes de JavaFx es que tiene una integracion con css para diseñar exactamente como quieres que se vean los componentes dentro de la aplicacion.

=== Comprendiendo la escructura de JavaFx

Las aplicaciones de JavaFx estan construidas de esta manera.

#figure(
  align(center)[
    #image("imagenes/estructura_javafx.png", width: 50%)
  ],
)

*Stage* ventana de la aplicacion.

*Scene* El contenido que se muestra en la ventana.

*Border Pane* Contenedor que organiza los elementos

*Button* Boton interactivo.

Las *importaciones* necesaria son:

```java
import javafx.application.Application;
import javafx.scene.Scene;
import javafx.scene.control.Button;
import javafx.scene.layout.BorderPane;
import javafx.stage.Stage;
```

El unico elemento nuevo en esta parte seria *Application* el cual permite crear una aplicacion JavaFX.

Ademas la clase *Application* es muy importante porque debe ser extendida por otra clase para adquirir la estructura y funcionalidades necesarias para funcionar como una aplicación JavaFX.

JavaFX espera que nuestra clase implemente ciertos métodos para iniciar la aplicación.

Uno de ellos es:

```java
@Override
public void start(Stage primaryStage)
```

Y entonces el main de la clase principal en java debe quedar de esta forma:

```java
public static void main(String[] args) {
    launch(args);
}
```

Esto inicia el entorno de JavaFX. Cuando ejecutas launch(args), JavaFX prepara el entorno gráfico y posteriormente llama automáticamente al método ```java start(Stage primaryStage)```

#figure(
  align(center)[
    #image("imagenes/flujo_javafx.png", width: 50%)
  ],
)
=== Un Boton

Inicializacion de un Boton

```java
Button button = new Button();
```

Y su importe necesario es:

```java
import javafx.scene.control.Button;
```
Despues se le puede agregar un texto con el metodo
```java
button.setText("Hola Mundo");
```
Para programar un *evento* para cuando alguien de click sobre el boton se utiliza:
```java
button.setOnAction(event -> buttonClick());
```
Esta línea es especialmente importante porque introduce la programación orientada a eventos.

Es una forma bastante sencilla de indicar que debe hacerse en caso de que se de click y es una expresion lamba, pero basicamente indica cuando se produzca un evento(en este caso dar click sobre el boton) entonces ejecuta el metodo buttonClick(), y la logica de ese metodo puede estar separada para hacer mas legible el codigo.

=== BorderPane

```java
BorderPane pane = new BorderPane();
```

El contenedor principal en que agregamos los elementos de la interfaz, ss un contenedor de JavaFX que permite distribuir componentes en cinco regiones:

#figure(
  align(center)[
    #image("imagenes/distribuciones_borderPane.png", width: 75%)
  ],
)

Y para agregar un elemento a alguna parte de sus regiones se usa el metodo.
```java
pane.setCenter(button);
```

*¿Por qué utilizar un contenedor?*

Porque una aplicación puede tener muchos elementos: botones, imágenes, textos, menús, formularios, etc.

Los contenedores permiten organizarlos y controlar su distribución. Ademas que muchas o practicamente todas las interfaces actuales hacen uso de esta herramienta, colocar componentes a la derecha, algunos arriba incluso ya parece ser una norma que se debe seguir en el desarollo de software.


=== Scene

Es el contenido que se muestra en la ventana, su constructor recibe tres parametros.

Scene forzosamente necesita de un contenedor, los demas parametros son para las dimensiones de la ventana.
```java
new Scene(contenedor, ancho, alto);
```

Una diferencia importante que es util no olvidar es que, *Stage* es la ventana, *Scene* es el contenido de esa ventana.

=== Configuraciones finales para Stage

```java
primaryStage.setScene(scene);
primaryStage.setTitle("Aplicacion del click");
primaryStage.show();
```

La explicacion de cada una de ella es:

*SetScene*(): Coloca nuestra escena dentro de la ventana principal.
Es decir, le estamos diciendo a JavaFX qué contenido debe mostrar.

Los dos metodos restantes son para colocar un nombre a la aplicacion y el ultimo es para mostrar el Stage principal, es decir que se muestre en pantalla.

=== Practica

1. Se realizo un programa que muestra un boton centrado en la pantalla y cuando el usuario da click sobre el este aumenta su valor en 1.

Se adjunta el trabajo dentro de un archivo zip nombrado InterfazSumadorClicks en el que se encuentra el codigo en java de la aplicacion.

*Evidencia de la practica*

#figure(
  align(center)[
    #image("imagenes/evidencia_uno.png", width: 25%)
  ],
)

#figure(
  align(center)[
    #image("imagenes/evidencia_dos.png", width: 25%)
  ],
)