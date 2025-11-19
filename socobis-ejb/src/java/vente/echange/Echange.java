package vente.echange;

import bean.ClassMere;
import caisse.DetailsBonCaisse;
import caisse.VirementIntraCaisse;
import bean.ClassMAPTable;
import java.sql.Connection;
import java.sql.Date;
import java.sql.SQLException;
import client.Client;
import constante.ConstanteEtat;

public class Echange extends ClassMere {
    
    protected String id;
    protected Date daty;
    protected String idBondeLivraison;
    protected String idClient;
    protected String idMagasin;
    protected String motif;
    protected String remarque;


    public Echange() {
        this.setNomTable("echange_produit");
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getIdBonDeLivraison() {
        return idBondeLivraison;
    }

    public void setIdBondeLivraison(String idBondeLivraison) throws Exception {
        this.idBondeLivraison = idBondeLivraison;
    }

    public String getIdClient() {
        return idClient;
    }

    public void setIdClient(String idClient) throws Exception {
        this.idClient = idClient;
    }

    public Date getDaty() {
        return daty;
    }

    public void setDaty(Date daty) throws Exception {
        this.daty = daty;
    }

    public String getMotif() {
        return motif;
    }

    public void setMotif(String motif) {
        this.motif = motif;
    }

    public String getRemarque() {
        return remarque;
    }

    public void setRemarque(String remarque) {
        this.remarque = remarque;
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
        this.preparePk("ECH", "getseq_echange");
        this.setId(makePK(c));
    }

    public String getIdMagasin() {
        return idMagasin;
    }

    public void setIdMagasin(String idMagasin) {
        this.idMagasin = idMagasin;
    }
    @Override
    public String getNomClasseFille() {
        return ("vente.echange.EchangeDetail");
    }

    @Override
    public String getLiaisonFille() {
        return "idEchange"  ;
    }

    @Override
    public ClassMAPTable createObject(String u, Connection c) throws Exception {
        this.setEtat(1);
        return super.createObject(u, c);
    }
    
    @Override
    public Object validerObject(String u, Connection c) throws Exception {
        VirementIntraCaisse vic=this.createVirementIntraCaisse();
        vic.createObject(u, c);
        vic.validerObject(u, c);
        DetailsBonCaisse dbc=this.createBonCaisse();
        dbc.createObject(u, c);
        return super.validerObject(u, c); 
    }
}