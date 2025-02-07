package sec_ing;

import javafx.application.Application;
import javafx.stage.Stage;
import sec_ing.Models.Model;

public class App extends Application {

    @Override
    public void start(Stage primaryStage) throws Exception {
        Model.getInstance().getViewFactory().shoingLogingWindow();;
    }

    public static void main(String[] args) {
        launch(args);
    }
}
