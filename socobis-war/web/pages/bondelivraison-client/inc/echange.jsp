<%@page import="vente.echange.*"%>
<%@ page import="affichage.*" %>

<%
  try {
    // Vue complète des échanges avec libellés
    Echange t = new Echange();
    t.setNomTable("echange_produit"); 

    String listeCrt[] = {};
    String listeInt[] = {};
    
    // Colonnes brutes
    String libEntete[] = {
        "id", 
        "dateEchange", 
        "idBonLivraison", 
        "idClient", 
        "idMagasin", 
        "motif", 
        "remarque"
    };

    PageRecherche pr = new PageRecherche(t, request, listeCrt, listeInt, 3, libEntete, libEntete.length);
    pr.setUtilisateur((user.UserEJB) session.getValue("u"));
    pr.setLien((String) session.getValue("lien"));

    String filtre = "";
    if (request.getParameter("numbl") != null && !request.getParameter("numbl").isEmpty()) {
        filtre = " AND idBondeLivraison = '" + request.getParameter("numbl") + "'";
    }

    pr.setAWhere(filtre);
    pr.setNpp(10); // Tout afficher dans l'onglet

    String[] colSomme = null;
    pr.creerObjetPage(libEntete, colSomme);

    // Lien direct vers la fiche échange
    pr.getTableau().setLien(new String[]{ pr.getLien() + "?but=echange/echange-fiche.jsp" });
    pr.getTableau().setColonneLien(new String[]{ "id" });
%>

<div class="box-body table-responsive no-padding">
  <%
    // Libellés affichés dans le tableau
    String libEnteteAffiche[] = {
        "N° Échange",
        "Date",
        "Bon de livraison",
        "Client",
        "Magasin",
        "Motif",
        "Remarque"
    };
    pr.getTableau().setLibelleAffiche(libEnteteAffiche);

    pr.getTableau().getData();

    if (pr.getTableau().getHtml() != null) {
      out.println(pr.getTableau().getHtml());
    } else {
  %>
      <center><h4>Aucun échange trouvé</h4></center>
  <%
    }
  %>
</div>

<%
  } catch (Exception e) {
    e.printStackTrace();
%>
  <div class="alert alert-danger">
    Erreur lors du chargement des échanges : <%= e.getMessage() %>
  </div>
<%
  }
%>