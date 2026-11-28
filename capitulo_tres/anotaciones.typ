#set par(
  hanging-indent: 0pt,
  first-line-indent: 0pt,
  spacing: 1em,
  justify: true,
)

#set page(paper: "a4", margin: 2cm)
#set text(font: "New Computer Modern", size: 11pt)

== Capitulo Tres. Manejo de eventos

Un evento es un objeto que se genera cuando el usuario hace algo digno de mención con uno de los componentes de tu interfaz de usuario. Luego, este objeto de evento se pasa a un método especial que tú creas, llamado *event handler*. El event handler puede examinar el objeto de evento, determinar exactamente qué tipo de evento ocurrió y responder en consecuencia.

=== Tipos de eventos

*ActionEvent*	Se crea cuando el usuario realiza una acción con un botón u otro componente. Normalmente esto significa que el usuario hizo clic en el botón, pero también puede invocar la acción de un botón desplazándose con Tab hasta él y presionando la tecla Enter. Es la clase de evento más utilizada, ya que representa los tipos más comunes de eventos de interfaz de usuario.

*InputEvent*	Se crea cuando ocurre un evento que resulta de la entrada del usuario, como un clic del ratón o una pulsación de tecla.

*KeyEvent*	Se crea cuando el usuario presiona una tecla del teclado. Este evento se puede usar para observar pulsaciones específicas introducidas por el usuario. (KeyEvent es una subclase de InputEvent).

*MouseEvent*	Se crea cuando el usuario hace algo interesante con el ratón, como hacer clic en uno de los botones, arrastrar el ratón o simplemente mover el cursor del ratón sobre otro objeto. (MouseEvent es una subclase de InputEvent).

*TouchEvent*	Se crea cuando un usuario inicia un evento táctil en un dispositivo que permite entrada táctil.

*WindowEvent*	Se crea cuando cambia el estado de la ventana (stage).

=== Conceptos importantes

Aquí tienes cuatro términos importantes que necesitas conocer:

- *Evento (Event)*: Un objeto que se crea cuando el usuario hace algo digno de mención con un componente, como hacer clic en él.

- *Origen del evento (Event source)*: El objeto en el que ocurrió inicialmente el evento.

- *Destino del evento (Event target)*: El nodo al que se dirige el evento. Normalmente es el botón u otro control en el que el usuario hizo clic o que manipuló de alguna otra forma. (En la mayoría de los casos, el origen del evento y el destino del evento son el mismo).

- *Manejador de eventos (Event handler)*: El objeto que escucha los eventos y los maneja cuando ocurren. En JavaFX es simplemente una interfaz que establece cómo responder a un evento.

Explicacion desde un ejemplo:
1. Crear un *event source* que es simplemente un control, como un boton que puede generar eventos.
2. Crear un event handler es decir se debe crear un objeto que implemente de la interfaz EventHandler y proveer una implementacion para el metodo *handle*.

Existen cuatro formas de implementar un *EventHandler*

*Implementar EventHandler en la clase Application*

```java
public class Main extends Application
        implements EventHandler<ActionEvent> {

    @Override
    public void start(Stage stage) {
        Button button = new Button("Presióname");
        button.setOnAction(this);
        Scene scene = new Scene(button, 300, 200);

        stage.setScene(scene);
        stage.show();
    }

    @Override
    public void handle(ActionEvent event) {
        System.out.println("¡Hiciste clic!");
    }
}
```

Es decir la clase Main también implementará la interfaz EventHandler.
Por lo tanto, estamos obligados a implementar el método handle().

*Crear una clase interna (Inner Class)*
```java
public class Main extends Application {

    @Override
    public void start(Stage stage) {
        Button button = new Button("Presióname");
        button.setOnAction(new ButtonHandler());
        Scene scene = new Scene(button, 300, 200);
        stage.setScene(scene);
        stage.show();
    }

    class ButtonHandler implements EventHandler<ActionEvent> {

        @Override
        public void handle(ActionEvent event) {
            System.out.println("¡Hiciste clic!");
        }
    }
}
```

La diferencia es que ahora tenemos una clase independiente encargada de gestionar los eventos.

*Utilizar una clase anónima (Anonymous Inner Class)*

Para la anterior implemenentacion se tuvo que declarar una clase llamada ButtonHandler. Pero ¿qué pasaría si solamente necesitamos esa clase una vez?. Java permite crear una clase sin darle un nombre explícito.

```java
public class Main extends Application {

    @Override
    public void start(Stage stage) {
        Button button = new Button("Presióname");

        button.setOnAction(new EventHandler<ActionEvent>() {
            @Override
            public void handle(ActionEvent event) {
                System.out.println("¡Hiciste clic!");
            }
        });

        Scene scene = new Scene(button, 300, 200);

        stage.setScene(scene);
        stage.show();
    }
}
```

*Utilizar expresiones lambda*

La mas sencilla de todas. ¿Por qué funciona?

Porque EventHandler es una interfaz funcional, es decir, una interfaz que tiene un único método abstracto.

Por lo tanto, Java permite utilizar una expresión lambda para proporcionar su implementación.

```java
public class Main extends Application {

    @Override
    public void start(Stage stage) {

        Button button = new Button("Presióname");
        button.setOnAction(event -> {
            System.out.println("¡Hiciste clic!");
        });

        Scene scene = new Scene(button, 300, 200);

        stage.setScene(scene);
        stage.show();
    }
}
```

3.  Registrar el event handler con el event source.

El paso final consiste en registrar el manejador de eventos en la fuente del evento, de manera que el método handle sea invocado cada vez que ocurra el evento.

Cada componente que funciona como fuente de eventos proporciona un método que permite registrar manejadores de eventos para escuchar dichos eventos.

Por ejemplo, el control Button proporciona un método llamado *setOnAction*, que permite registrar un manejador de eventos para los eventos de acción (ActionEvent).

=== Primera Pracica

Esta practica construye una interfaz de usuario en la que se puede interactuar con dos botones y una etiqueta que muestra un numero, uno de los botones tiene la responsabilidad de restar en uno al numero de la etiqueta y el otro en sumarle uno.

Se debe implementar el EventHandler para el boton uno dentro de la misma clase Application y el otro en una clase anonima.

== Segunda Practica

En este practica construye una interfaz exactamente igual a la anterior pero en el metodo sobreescrito handle() escribe las reglas que deben efectuarse en ambos botones dentro del mismo metodo.