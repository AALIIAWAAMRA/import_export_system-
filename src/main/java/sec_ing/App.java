package sec_ing;

import javafx.application.Application;
import javafx.fxml.FXMLLoader;
import javafx.scene.Scene;
import javafx.scene.image.Image;
import javafx.scene.layout.AnchorPane;
import javafx.stage.Stage;

public class App extends Application {

    @Override
    public void start(Stage primaryStage) throws Exception {
        FXMLLoader loader = new FXMLLoader(getClass().getResource("/Fxml/login.fxml"));
        AnchorPane root = loader.load();
        Scene scene = new Scene(root);
        Image icon = new Image(getClass().getResourceAsStream("/images/checklist_12247279.png"));
        primaryStage.getIcons().add(icon);
        primaryStage.setScene(scene);
        primaryStage.setTitle("Logciel De Logistique");
        primaryStage.show();
    }

    public static void main(String[] args) {
        launch(args);
    }
}
