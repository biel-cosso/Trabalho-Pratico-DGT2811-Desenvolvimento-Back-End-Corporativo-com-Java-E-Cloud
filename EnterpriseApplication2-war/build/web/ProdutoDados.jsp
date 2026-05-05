<%@page import="cadastroee.model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Dados do Produto</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="container">
        <%
            Produto produto = (Produto) request.getAttribute("produto");
            String acao = (produto == null) ? "incluir" : "alterar";
            String title = (produto == null) ? "Inclusão de Produto" : "Alteração de Produto";
            
            String nome = "";
            String quantidade = "";
            String precoVenda = "";
            Integer id = null;
            
            if (produto != null) {
                id = produto.getId();
                nome = produto.getNome();
                quantidade = String.valueOf(produto.getQuantidade());
                precoVenda = String.valueOf(produto.getPrecoVenda());
            }
        %>
        <h1><%= title %></h1>
        <form action="ServletProdutoFC" method="post" class="form">
            <input type="hidden" name="acao" value="<%= acao %>" />
            <% if (produto != null) { %>
                <input type="hidden" name="id" value="<%= id %>" />
            <% } %>
            
            <div class="mb-3">
                <label for="nome" class="form-label">Nome:</label>
                <input type="text" id="nome" name="nome" value="<%= nome %>" class="form-control" required />
            </div>
            
            <div class="mb-3">
                <label for="quantidade" class="form-label">Quantidade:</label>
                <input type="number" id="quantidade" name="quantidade" value="<%= quantidade %>" class="form-control" required />
            </div>
            
            <div class="mb-3">
                <label for="precoVenda" class="form-label">Preço de Venda:</label>
                <input type="number" step="0.01" id="precoVenda" name="precoVenda" value="<%= precoVenda %>" class="form-control" required />
            </div>
            
            <button type="submit" class="btn btn-primary">
                <%= (produto == null) ? "Incluir" : "Salvar Alterações" %>
            </button>
            <a href="ServletProdutoFC?acao=listar" class="btn btn-secondary">Cancelar</a>
        </form>
        
        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
