<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.net.URLEncoder" %>
<%
    // Récupérer les paramètres de la requête
    String productCode = request.getParameter("product_code");
    String productLabel = request.getParameter("product_label");

    // S'assurer que les valeurs ne sont pas nulles pour éviter les erreurs
    if (productCode == null) productCode = "";
    if (productLabel == null) productLabel = "N/A";

    // Encoder le code produit pour l'URL, c'est une bonne pratique
    String encodedProductCode = URLEncoder.encode(productCode, "UTF-8");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Résultat - Code-barres</title>
    <style>
        body { font-family: sans-serif; margin: 2em; }
        .result-container { border: 1px solid #ccc; padding: 1em; display: inline-block; }
        h2 { margin-top: 0; }
        p { margin-bottom: 1em; }
        .barcode { min-height: 50px; } /* Pour éviter le saut de page pendant le chargement */
    </style>
</head>
<body>
    <h1>Résultat de la Génération</h1>

    <div class="result-container">
        <h2><%= productLabel %></h2>
        <p><strong>Code produit :</strong> <%= productCode %></p>

        <p><strong>Code-barres (Datamatrix) :</strong></p>
        <% if (!productCode.isEmpty()) { %>
            <img class="barcode" src="barcode?msg=<%= encodedProductCode %>&type=datamatrix" alt="Code-barres pour <%= productCode %>">
        <% } else { %>
            <p>Le code produit est vide, impossible de générer un code-barres.</p>
        <% } %>
    </div>

    <p style="margin-top: 2em;">
        <a href="index.jsp">Retourner au formulaire</a>
    </p>

</body>
</html>
