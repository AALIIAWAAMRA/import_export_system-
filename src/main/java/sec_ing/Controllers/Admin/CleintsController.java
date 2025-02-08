package sec_ing.Controllers.Admin;

import java.net.URL;
import java.util.ResourceBundle;

import javafx.fxml.FXML;
import javafx.fxml.Initializable;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.control.ListCell;
import javafx.scene.control.ListView;
import javafx.scene.control.TextField;
import javafx.scene.layout.AnchorPane;
import javafx.scene.layout.HBox;
import sec_ing.Models.Cleint;

public class CleintsController  implements Initializable {

   @FXML
   private Button add_btn;

   @FXML
   private AnchorPane main_continer;

   @FXML
   private Button serch_btn;

   @FXML
   private TextField serch_input;

   @FXML
   private ListView<Cleint> listView;


   @Override
   public void initialize(URL location, ResourceBundle resources) {

   
      serch_input.setPromptText("rechercher un employée");
   
      listView.setCellFactory(lv -> new ListCell<Cleint>() {
      @Override
         protected void updateItem(Cleint item, boolean empty) {
            // item = new Cleint("Matricule","Nom","Prénom","NIS","Position" ,"Contact");
         super.updateItem(item, empty);
         if (empty || item == null) {
               setText(null);
               setGraphic(null);
         } else {
            
            HBox row = new HBox();
            
            // Label nis_lbl = new Label(item.getNis());
            // Label nif_lbl = new Label(item.getNif());
            
            // row.getChildren().addAll(nis_lbl, nif_lbl);
            
         if (getIndex() % 2 == 0) {
               row.setStyle("-fx-background-color: #A9B8B8;");
         } else {
               row.setStyle("-fx-background-color: #D9D9D9;");
         }
         setGraphic(row);
      }
   }
});


   }


}
