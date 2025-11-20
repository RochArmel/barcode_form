<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Générateur de Code-barres</title>
    <style>
        body { font-family: sans-serif; margin: 2em; }
        form { display: table; }
        p { display: table-row; }
        label { display: table-cell; padding-right: 1em; }
        input { display: table-cell; margin-bottom: 0.5em; }
        .submit-button {
            margin-top: 1em;
            text-align: right;
        }
    </style>
</head>
<body>
    <h1>Générateur de Code-barres Datamatrix</h1>
    <p>Entrez les informations du produit pour générer le code-barres.</p>

    <form action="result.jsp" method="get">
        <p>
            <label for="product_code">Code produit :</label>
            <input type="text" id="product_code" name="product_code" required>
        </p>
        <p>
            <label for="product_label">Libellé du produit :</label>
            <input type="text" id="product_label" name="product_label" required>
        </p>
        <div class="submit-button">
            <input type="submit" value="Générer le code-barre">
        </div>
    </form>
</body>
</html>
