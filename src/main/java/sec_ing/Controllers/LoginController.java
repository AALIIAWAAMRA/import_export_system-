package sec_ing.Controllers;

import java.net.URL;
import java.util.ResourceBundle;

import javafx.fxml.FXML;
import javafx.fxml.Initializable;
import javafx.scene.control.Button;
import javafx.scene.control.ChoiceBox;
import javafx.scene.control.Label;
import javafx.scene.control.TextField;
import javafx.stage.Stage;
import sec_ing.Models.Model;
import javafx.scene.control.PasswordField;

public class LoginController implements Initializable {

    @FXML
    private ChoiceBox<?> choice_box;

    @FXML
    private Label errr_lbl;

    @FXML
    private Button login_btn;

    @FXML
    private PasswordField passwd_input;

    @FXML
    private Label passwd_lbl;

    @FXML
    private TextField user_nam_input;

    @FXML
    private Label user_nam_lbl;

    @Override
    public void initialize(URL location, ResourceBundle resources) {
        user_nam_input.setPromptText("saizier votre nom ");
        passwd_input.setPromptText("saisir votre mot de pass ");
        login_btn.setOnAction(event -> onLogin());
    }

    public void onLogin() {
        Stage stage = (Stage)user_nam_lbl.getScene().getWindow();
        Model.getInstance().getViewFactory().closeStage(stage);
        Model.getInstance().getViewFactory().showAdminWindow();
    }

}
