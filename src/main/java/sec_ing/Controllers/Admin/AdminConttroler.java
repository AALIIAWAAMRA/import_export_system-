package sec_ing.Controllers.Admin;

import java.net.URL;
import java.util.ResourceBundle;

import javafx.fxml.Initializable;
import javafx.scene.layout.BorderPane;
import sec_ing.Models.Model;

public class AdminConttroler  implements Initializable{
   public BorderPane borderPan_continer;

   @Override
   public void initialize(URL location, ResourceBundle resources) {
      Model.getInstance().getViewFactory().getSelectedMenueItem().addListener((observer, old, newVal) -> {
         switch (newVal) {
            case "Dashbored" -> borderPan_continer.setCenter(Model.getInstance().getViewFactory().getDashboredView());
            case "Clients" -> borderPan_continer.setCenter(Model.getInstance().getViewFactory().getCleintsView());
            default -> borderPan_continer.setCenter(Model.getInstance().getViewFactory().getDashboredView());
         }
      });
   }

}
