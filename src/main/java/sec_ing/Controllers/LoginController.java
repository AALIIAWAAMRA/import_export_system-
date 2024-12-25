package sec_ing.Controllers;

import javafx.fxml.FXML;
import javafx.scene.control.Button;
import javafx.scene.control.ChoiceBox;
import javafx.scene.control.Label;
import javafx.scene.control.TextField;

public class LoginController {

    @FXML
    private ChoiceBox<?> choice_box;

    @FXML
    private Label errr_lbl;

    @FXML
    private Button login_btn;

    @FXML
    private TextField passwd_input;

    @FXML
    private Label passwd_lbl;

    @FXML
    private TextField user_nam_input;

    @FXML
    private Label user_nam_lbl;

}
