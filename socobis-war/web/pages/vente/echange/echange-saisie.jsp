<%@page import="vente.echange.*"%>
<%@page import="bean.TypeObjet"%>
<%@page import="user.*"%> 
<%@ page import="bean.*" %>
<%@page import="affichage.*"%>
<%@page import="utilitaire.*"%>
<%@ page import="client.Client" %>
<%@ page import="java.util.Calendar" %>
<%@ page import="java.util.Date" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="vente.As_BondeLivraisonClient" %>

<%
    try {
        UserEJB u = null;
        u = (UserEJB) session.getValue("u");
        String nomtable = "echange_produit";
        Echange mere = new Echange();
        mere.setNomTable(nomtable);
        EchangeDetail fille = new EchangeDetail();
        fille.setNomTable("echange_produit_details");
        int nombreLigne = 10;
        String  idbl = request.getParameter("id");
        Echange ech=null;
        
        PageInsertMultiple pi = new PageInsertMultiple(mere, fille, request, nombreLigne, u);
        pi.setLien((String) session.getValue("lien"));
        
        // Configuration des champs du formulaire principal (Echange)

        pi.getFormu().getChamp("idBondeLivraison").setLibelle("Bon de livraison");
        pi.getFormu().getChamp("idBondeLivraison").setAutre("readonly");
        
        pi.getFormu().getChamp("idClient").setLibelle("Client");
        pi.getFormu().getChamp("idClient").setAutre("readonly");

        pi.getFormu().getChamp("idMagasin").setLibelle("Magasin");
        pi.getFormu().getChamp("idMagasin").setAutre("readonly");

        pi.getFormu().getChamp("daty").setLibelle("Date d'&eacute;change");
        pi.getFormu().getChamp("motif").setLibelle("Motif de l'&eacute;change");
        pi.getFormu().getChamp("remarque").setLibelle("Remarque");
        pi.getFormu().getChamp("etat").setVisible(false);
        
        if(idbl != null && !idbl.equals("")){
            ech  = new As_BondeLivraisonClient().genererEchange(null, idbl);
            pi.getFormu().getChamp("idBondeLivraison").setDefaut(ech.getIdBonDeLivraison());
            pi.getFormu().getChamp("idClient").setDefaut(ech.getIdClient());
        }
        affichage.Champ.setPageAppelComplete(
            pi.getFormufle().getChampFille("idProduitNouveau"),
            "produits.IngredientsLib",
            "id",
            "AS_INGREDIENT_VENTE_LIB",
            "pv",
            "puRetour"
        );

        
        // Libellés des colonnes filles
        pi.getFormufle().getChamp("idProduitRetour_0").setLibelle("Produit initial");
        pi.getFormufle().getChamp("idProduitNouveau_0").setLibelle("Produit de remplacement");
        pi.getFormufle().getChamp("qteRetour_0").setLibelle("Qté initiale");
        pi.getFormufle().getChamp("qteNouveau_0").setLibelle("Qté nouveau");

        
        for(int i=0;i<nombreLigne;i++){
            pi.getFormufle().getChamp("idProduitRetour_"+i).setAutre("readonly");
            pi.getFormufle().getChamp("qteRetour_"+i).setAutre("readonly");
        }
        // Champs invisibles
        pi.getFormufle().getChampMulitple("id").setVisible(false);
        pi.getFormufle().getChampMulitple("idEchange").setVisible(false);
        pi.getFormufle().getChampMulitple("puRetour").setVisible(false);
        pi.getFormufle().getChampMulitple("puNouveau").setVisible(false);

         if(idbl != null && !idbl.equals("")){
            pi.setDefautFille(ech.getFille());
         }
        
        // Ordre des champs du formulaire
        String[] order_form = {"daty", "idBondeLivraison", "idClient","idMagasin", "motif", "remarque"};
        pi.getFormu().setOrdre(order_form);
        
        pi.preparerDataFormu();
        
        // Ordre des colonnes filles
        String[] order = {
            "idProduitRetour", "qteRetour", "idProduitNouveau", 
            "qteNouveau", "puRetour","puNouveau"
        };
        pi.getFormufle().setColOrdre(order);
        
        // Variables de navigation
        String classeMere = "vente.echange.Echange";
        String classeFille = "vente.echange.EchangeDetail";
        String butApresPost = "vente/echange/echange-fiche.jsp";
        String colonneMere = "idEchange";
        
        // Préparer les affichages
        pi.getFormu().makeHtmlInsertTabIndex();
        pi.getFormufle().makeHtmlInsertTableauIndex();
        
        String titre = "Enregistrement d'un &eacute;change de produits";
        if (request.getParameter("acte") != null && request.getParameter("acte").equals("modifier")) {
            titre = "Modification de l'&eacute;change";
        }
%>
<div class="content-wrapper">
    <h1><%= titre %></h1>
    <div class="box-body">
        <form id="formId" class='container' action="<%=pi.getLien()%>?but=apresMultiple.jsp" method="post">
            <%
                out.println(pi.getFormu().getHtmlInsert());
            %>
            <div class="col-md-12">
                <div id="butfillejsp">
                    <%
                        out.println(pi.getFormufle().getHtmlTableauInsert());
                    %>
                </div>
                
                <input name="acte" type="hidden" id="nature" value="insert">
                <input name="bute" type="hidden" id="bute" value="<%= butApresPost %>">
                <input name="classe" type="hidden" id="classe" value="<%= classeMere %>">
                <input name="classefille" type="hidden" id="classefille" value="<%= classeFille %>">
                <input name="nombreLigne" type="hidden" id="nombreLigne" value="<%= nombreLigne %>">
                <input name="colonneMere" type="hidden" id="colonneMere" value="<%= colonneMere %>">
                <input name="nomtable" type="hidden" id="nomtable" value="<%= nomtable %>">
            </div>
        </form>
    </div>     
</div>


<style>
    .cardradius {
        border-radius: 16px;
        margin-bottom: 20px;
    }
    
    .fontinter {
        font-family: 'Inter', sans-serif;
    }
    
    #montanttotal, #difference {
        font-weight: bold;
        font-size: 1.2em;
    }
    
    input[readonly] {
        background-color: #f5f5f5;
        cursor: not-allowed;
    }
    
    .table-responsive {
        overflow-x: auto;
    }
    
    .box-body {
        padding: 20px;
    }
    
    h1 {
        color: #333;
        margin-bottom: 20px;
    }
</style>

<%
    } catch (Exception e) {
        e.printStackTrace();
%>
    <script language="JavaScript">
        alert('<%=e.getMessage()%>');
        history.back();
    </script>
<% } %>