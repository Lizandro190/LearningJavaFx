package org.example;

import javafx.application.Application;
import javafx.event.ActionEvent;
import javafx.event.Event;
import javafx.event.EventHandler;
import javafx.scene.Scene;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.layout.HBox;
import javafx.stage.Stage;

public class Main extends Application implements EventHandler {
    public static void main(String[] args) {
        launch(args);
    }

    Button buttonUno, buttonDos;
    Label label;
    int contador;

    @Override
    public void start(Stage primaryStage) throws Exception {
        contador = 0;

        label = new Label();
        label.setText("Contador: " + contador);

        buttonUno = new Button();
        buttonUno.setText("Agregar");
        buttonUno.setOnAction(this);

        buttonDos = new Button();
        buttonDos.setText("Restar");
        buttonDos.setOnAction(new EventHandler<ActionEvent>() {
            @Override
            public void handle(ActionEvent event) {
                contador--;
                label.setText("Contador: " + contador);
            }
        });

        HBox hBox = new HBox(20);
        hBox.getChildren().addAll(label, buttonUno, buttonDos);

        Scene scene = new Scene(hBox, 275, 100);

        primaryStage.setScene(scene);
        primaryStage.setTitle("Agregar y restar valor");
        primaryStage.show();
    }

    @Override
    public void handle(Event event) {
        contador++;
        label.setText("Contador: " + contador);
    }
}
