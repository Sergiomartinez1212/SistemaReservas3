<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="SistemaReservas.Default" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">

<div class="text-center mt-5">
    <h1>Sistema de Reservas</h1>
    <p>Gestiona tus espacios de una manera fácil y rápida.</p>

    <a href="Formulario.aspx" class="btn btn-primary me-2">
        Ir al Formulario
    </a>

    <a href="Listado.aspx" class="btn btn-success">
        Ver Listado
    </a>
</div>

</asp:Content>
