package sec_ing.Controllers.Admin;

import java.net.URL;
import java.util.ResourceBundle;

import javafx.fxml.FXML;
import javafx.fxml.Initializable;
import javafx.scene.control.Button;
import sec_ing.Models.Model;



public class AdmineMenueController implements Initializable {

    @FXML
    private Button btnTableauDeBord;
    
    @FXML
    private Button btnClients;
    
    @FXML
    private Button btnEmployes;
    
    @FXML
    private Button btnFactures;
    
    @FXML
    private Button btnBons;
    
    @FXML
    private Button btnStock;
    
    @FXML
    private Button btnTransaction;
    
    @FXML
    private Button btnCamions;
    
    @FXML
    private Button btnFournisseurs;
    
    @FXML
    private Button btnParametres;
    
    @FXML
    private Button btnSeDeconnecter;

    private void addListneres() {
        btnTableauDeBord.setOnAction(_ -> onDashborde());
        btnClients.setOnAction(_ -> onClients());
        btnEmployes.setOnAction(_-> onEmplyees());
    }
    
    private void onDashborde() {
        Model.getInstance().getViewFactory().getSelectedMenueItem().set("Dashbored");
        ;
    }

    private void onClients() {
        Model.getInstance().getViewFactory().getSelectedMenueItem().set("Clients");
        ;
    }

    private void onEmplyees() {
        Model.getInstance().getViewFactory().getSelectedMenueItem().set("Employees");
        ;
    }
    
    

    @Override
    public void initialize(URL location, ResourceBundle resources) {
        addListneres();
    }

}

