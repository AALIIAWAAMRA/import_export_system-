// this calss controole the GUI  and decied wich stage will show dependind in some event
package sec_ing.Views;

import javafx.fxml.FXMLLoader;
import javafx.scene.Scene;
import javafx.scene.image.Image;
import javafx.scene.layout.AnchorPane;
import javafx.stage.Stage;
import sec_ing.Controllers.Admin.AdminConttroler;

public class ViewFactory {
   

   // admine view
   private AnchorPane Dashbored;

   private boolean isLogin = false ;
   
   public ViewFactory() {
   }
   
   public AnchorPane getDashboredView() {
      if (Dashbored == null) {
         try {
            Dashbored = new FXMLLoader(getClass().getResource("/Fxml/Admin/dashbored.fxml")).load();
         } catch (Exception err) {
            err.printStackTrace();
         }
      }
      return Dashbored;
   }
   


   public void shoingLogingWindow() {
      FXMLLoader loader = new FXMLLoader(getClass().getResource("/Fxml/Login.fxml"));
      isLogin = true;
      createStage(loader);
   }
   

   public void showAdminWindow() {
      FXMLLoader laoder = new FXMLLoader(getClass().getResource("/Fxml/Admin/Admin.fxml"));
      AdminConttroler adminController = new AdminConttroler();
      laoder.setController(adminController);
      isLogin = false;
      createStage(laoder);
   }
   
   public void createStage(FXMLLoader loader) {
      Scene scene = null;
      try {
         scene = new Scene(loader.load());
      } catch (Exception err) {
         err.printStackTrace();
      }
      Stage primaryStage = new Stage();
      Image icon = new Image(getClass().getResourceAsStream("/images/checklist_12247279.png"));
      primaryStage.getIcons().add(icon);
      primaryStage.setScene(scene);
      primaryStage.setTitle("Logciel De Logistique");
      if (isLogin)
         primaryStage.setResizable(false);
      else
         primaryStage.setMaximized(true);
      primaryStage.show();
   }

   public void closeStage(Stage stage) {
      stage.close();
   }

}
