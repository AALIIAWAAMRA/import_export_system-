package sec_ing.Models;

import java.sql.Date;

public class Cleint {

   private int id;
   private Long nis;
   private Long nif;
   private String nom;
   private String prenom;
   private String contact;
   private Date dateDajoute;
   private String addres;

   public Cleint(int id, Long nis, Long nif, String nom, String prenom, String contact, Date dateDajoute,String addres) {
      this.id = id;
      this.nis = nis;
      this.nif = nif;
      this.nom = nom;
      this.prenom = prenom;
      this.contact = contact;
      this.dateDajoute = dateDajoute;
      this.addres = addres;
   }


   public int getId() {
      return id;
   }


   public void setId(int id) {
      this.id = id;
   }

   public Long getNis() {
      return nis;
   }


   public void setNis(Long nis) {
      this.nis = nis;
   }


   public Long getNif() {
      return nif;
   }

   public void setNif(Long nif) {
      this.nif = nif;
   }


   public String getNom() {
      return nom;
   }


   public void setNom(String nom) {
      this.nom = nom;
   }


   public String getPrenom() {
      return prenom;
   }


   public void setPrenom(String prenom) {
      this.prenom = prenom;
   }


   public String getContact() {
      return contact;
   }


   public void setContact(String contact) {
      this.contact = contact;
   }


   public Date getDateDajoute() {
      return dateDajoute;
   }

   public void setDateDajoute(Date dateDajoute) {
      this.dateDajoute = dateDajoute;
   }


   public String getAddres() {
      return addres;
   }


   public void setAddres(String addres) {
      this.addres = addres;
   }

}



