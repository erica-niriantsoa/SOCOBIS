<%--
  Fiche détail d'un échange
--%>
<%@page import="java.util.*"%>
<%@page import="echange.*"%>
<%@page import="user.*"%>
<%@page import="bean.*"%>
<%@page import="affichage.*"%>
<%@page import="utilitaire.*"%>

<%
    UserEJB u = (UserEJB) session.getValue("u");
    String lien = (String) session.getValue("lien");
    String pageActuel = "echange/echange-fiche.jsp";

    try {
        String pageModif = "echange/echange-saisie.jsp";
        Echange f = new Echange();
        f.setNomTable("ECHANGE");

        PageConsulte pc = new PageConsulte(f, request, u);
        pc.setTitre("Fiche échange de produits");

        EchangeLib ech = (EchangeLib) pc.getBase();
        String id = ech.getTuppleID();
        int etat = ech.getEtat();

        // Personnalisation des libellés
        pc.getChampByName("id").setLibelle("ID Échange");
        pc.getChampByName("dateEchange").setLibelle("Date d'échange");
        pc.getChampByName("idBonLivraison").setLibelle("Bon de livraison");
        pc.getChampByName("idClientLib").setLibelle("Client");
        pc.getChampByName("motif").setLibelle("Motif général");
        pc.getChampByName("remarque").setLibelle("Remarque");
        pc.getChampByName("etatlib").setLibelle("État");
        pc.getChampByName("idClient").setVisible(false);
        pc.getChampByName("etat").setVisible(false);

        // Lien vers le bon de livraison
        pc.getChampByName("idBonLivraison").setLien(lien + "?but=vente/bonlivraisonclient/bonlivraisonclient-fiche.jsp", "id=");

        String classe = "echange.Echange";

        // Gestion des onglets
        Map<String, String> map = new HashMap<String, String>();
        map.put("echange-detail-liste", "active");

        String tab = request.getParameter("tab");
        if (tab == null || tab.isEmpty()) tab = "echange-detail-liste";
        tab = "inc/" + tab + ".jsp";
%>
<div class="content-wrapper">
    <h1 class="box-title">
        <a href="<%= lien %>?but=echange/echange-liste.jsp">
            <i class="fa fa-angle-left"></i>
        </a>
        <%= pc.getTitre() %> - <%= id %>
    </h1>

    <div class="row m-0">
        <div class="col-md-3"></div>
        <div class="col-md-6">
            <div class="box-fiche">
                <div class="box">
                    <div class="box-body">
                        <%
                            out.println(pc.getHtml());
                        %>
                        <br/>
                        <div class="box-footer">
                            <% if (etat == 0 || etat < 10) { %>
                                <a class="btn btn-secondary pull-right" 
                                   href="<%= lien %>?but=<%= pageModif %>&id=<%= id %>&acte=update" 
                                   style="margin-right: 10px">Modifier</a>

                                <a class="btn btn-primary pull-right" 
                                   href="<%= lien %>?but=apresTarif.jsp&acte=valider&id=<%= id %>&bute=echange/echange-fiche.jsp&classe=<%= classe %>" 
                                   style="margin-right: 10px">Valider</a>

                                <a class="btn btn-danger pull-left" 
                                   href="<%= lien %>?but=apresTarif.jsp&acte=annuler&id=<%= id %>&bute=echange/echange-fiche.jsp&classe=<%= classe %>">
                                   Annuler
                                </a>
                            <% } 

                            <a class="btn btn-info pull-right" 
                               href="${pageContext.request.contextPath}/ExportPDF?action=echange&id=<%= id %>" 
                               style="margin-right: 10px">
                               Imprimer PDF
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Onglet Détails -->
    <div class="row m-0">
        <div class="col-md-12 nopadding">
            <div class="nav-tabs-custom">
                <ul class="nav nav-tabs">
                    <li class="active">
                        <a href="<%= lien %>?but=<%= pageActuel %>&id=<%= id %>&tab=echange-detail-liste">Détails de l'échange</a>
                    </li>
                </ul>
                <div class="tab-content">
                    <jsp:include page="<%= tab %>">
                        <jsp:param name="id" value="<%= id %>" />
                    </jsp:include>
                </div>
            </div>
        </div>
    </div>
</div>

<%
    } catch (Exception e) {
        e.printStackTrace();
%>
<script>alert("<%= e.getMessage() %>"); history.back();</script>
<%
    }
%>