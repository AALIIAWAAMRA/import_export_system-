package sec_ing.Controllers;

import java.net.URL;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ResourceBundle;

import javafx.fxml.FXML;
import javafx.fxml.Initializable;
import javafx.scene.control.Button;
import javafx.scene.control.ChoiceBox;
import javafx.scene.control.Label;
import javafx.scene.control.TextField;
import javafx.stage.Stage;
import sec_ing.Models.DatabaseConnection;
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
        validateAdminLogin();
    }

    public void chek_blank() {
        if(user_nam_input.getText().isBlank() == false && passwd_input.getText().isBlank()== false){  
        }else{
        errr_lbl.setText("please enter user name  and password");
        }
    }


    public void validateAccountingLogin() {
        System.out.println("not suporeted");
    }

    public void validateAdminLogin() {
        chek_blank();
        DatabaseConnection connencetNow = new DatabaseConnection();
        Connection connect = connencetNow.getConnection();
        String Statement = "select  * from  admin where mot_de_passe = '" + passwd_input.getText()
                + "'   and nom_utilisateur = '" + user_nam_input.getText() + "'";
        System.out.println("----------------------------dd");
        try {
            Statement my_statment = connect.createStatement();
            ResultSet resulat_query = my_statment.executeQuery(Statement);
            while (resulat_query.next()) {
                if (resulat_query.getInt(1) == 1) {
                    Stage stage = (Stage) user_nam_input.getScene().getWindow();
                    Model.getInstance().getViewFactory().closeStage(stage);
                    Model.getInstance().getViewFactory().showAdminWindow();
                } else {
                    errr_lbl.setText("the passwd or the user name is incorect");
                    user_nam_input.setText("");
                    passwd_input.setText("");

                }
            }
        }catch (SQLException err){
            err.printStackTrace();
        }

        
    }
}

