<%--
  Détails d'un échange - Onglet dans la fiche
  Created by IntelliJ IDEA.
  User: safidy
  Date: 19/11/2025
--%>

<%@page import="echange.*"%>
<%@ page import="affichage.*" %>

<%
  try {
    // Vue complète des détails d'échange (avec libellés produits, unités, etc.)
    EchangeDetail t = new EchangeDetail();
    t.setNomTable("ECHANGE_DETAIL");  // Vue qui joint les libellés produits

    String listeCrt[] = {};
    String listeInt[] = {};
    
    // Colonnes brutes de la vue
    String libEntete[] = {
        "id", 
        "idProduit_initialLib", 
        "qte_initiale", 
        "idProduit_nouveauLib", 
        "qte_nouveau", 
        "pu", 
        "motif_ligne", 
        "remarque_ligne"
    };

    PageRecherche pr = new PageRecherche(t, request, listeCrt, listeInt, 3, libEntete, libEntete.length);
    pr.setUtilisateur((user.UserEJB) session.getValue("u"));
    pr.setLien((String) session.getValue("lien"));

    // Filtre obligatoire : on affiche uniquement les lignes de l'échange courant
    if (request.getParameter("id") != null) {
      pr.setAWhere(" AND idEchange = '" + request.getParameter("id") + "'");
    }

    pr.setNpp(100); // On affiche tout (pas de pagination nécessaire dans un onglet détail)

    String[] colSomme = null; // Pas de sommes ici
    pr.creerObjetPage(libEntete, colSomme);

    // Optionnel : si tu veux un lien vers une fiche détail ligne (rarement utilisé)
    // String lienTableau[] = {pr.getLien() + "?but=echange/echange-detail-fiche.jsp"};
    // pr.getTableau().setLien(lienTableau);
    // pr.getTableau().setColonneLien(new String[]{"id"});
%>

<div class="box-body table-responsive no-padding">
  <%
    // Libellés affichés dans le tableau
    String libEnteteAffiche[] = {
        "ID", 
        "Produit initial", 
        "Qté initiale", 
        "Produit de remplacement", 
        "Qté remplacée", 
        "PU (nouveau)", 
        "Motif ligne", 
        "Remarque ligne"
    };
    pr.getTableau().setLibelleAffiche(libEnteteAffiche);

    // Formatage optionnel des nombres
    pr.getTableau().getChamp("qte_initiale").setFormat("number");
    pr.getTableau().getChamp("qte_nouveau").setFormat("number");
    pr.getTableau().getChamp("pu").setFormat("number");

    pr.getTableau().getData();

    if (pr.getTableau().getHtml() != null && pr.getTableau().getNbLigne() > 0) {
      out.println(pr.getTableau().getHtml());
    } else {
  %>
      <center><h4>Aucune ligne d'échange trouvée</h4></center>
  <%
    }
  %>
</div>

<%
  } catch (Exception e) {
    e.printStackTrace();
%>
    <div class="alert alert-danger">
        Erreur lors du chargement des détails : <%= e.getMessage() %>
    </div>
<%
  }
%>