package vente.echange;

import bean.ClassFille;
import bean.ClassMAPTable;
import java.sql.Connection;
import java.sql.Date;


public class EchangeDetail extends ClassFille {
    
    private String id;
    private String idEchange;
    private String idProduitRetour;
    private String idProduitNouveau;
    private double qteRetour;
    private double qteNouveau;
    private double puRetour;
    private double puNouveau;

    
    public EchangeDetail() {
        super.setNomTable("echange_produit_details");
        try {
            this.setNomClasseMere("vente.echange.Echange");
            this.setLiaisonMere("idEchange");
        } catch (Exception ex) {
        }
    }
    
    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getIdEchange() {
        return idEchange;
    }

    public void setIdEchange(String idEchange) {
        this.idEchange = idEchange;
    }

    public String getIdProduitRetour() {
        return idProduitRetour;
    }

    public void setIdProduitRetour(String idProduitRetour) throws Exception {
        this.idProduitRetour = idProduitRetour;
    }

    public String getIdProduitNouveau() {
        return idProduitNouveau;
    }

    public void setIdProduitNouveau(String idProduitNouveau) throws Exception {
        this.idProduitNouveau = idProduitNouveau;
    }

    public double getQteRetour() {
        return qteRetour;
    }

    public void setQteRetour(double qteRetour) throws Exception {
        this.qteRetour = qteRetour;
    }

    public double getQteNouveau() {
        return qteNouveau;
    }

    public void setQteNouveau(double qte_nouveau) throws Exception {
        this.qteNouveau = qte_nouveau;
    }

    public double getPuRetour() {
        return puRetour;
    }

    public void setPuRetour(double pu) throws Exception {
        this.puRetour = pu;
    }
    
    public double getPuNouveau() {
        return puNouveau;
    }

    public void setPuNouveau(double pu) throws Exception {
        this.puNouveau = pu;
    }
    
    @Override
    public String getTuppleID() {
        return this.id;
    }

    @Override
    public String getAttributIDName() {
        return "id";
    }

    @Override
    public void construirePK(Connection c) throws Exception {
        this.preparePk("ECD", "getseq_echange_detail");
        this.setId(makePK(c));
    }

    @Override
    public void setLiaisonMere(String liaisonMere) {
        super.setLiaisonMere("idEchange");
    }

    @Override
    public String getNomClasseMere() {
    return "vente.echange.Echange";
    }

    @Override
    public String getLiaisonMere() { 
        return "idEchange";
    }
    @Override
    public ClassMAPTable createObject(String u, Connection c) throws Exception {
        return super.createObject(u, c);
    }
}