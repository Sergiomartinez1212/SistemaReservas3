<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Listado.aspx.cs" Inherits="SistemaReservas.Listado"%>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">

<div class="card shadow-lg p-4">

    <h2 class="text-center mb-4">Listado de Reservas</h2>

    <asp:Label ID="lblMensaje" runat="server" CssClass="text-danger"></asp:Label>

    <asp:TextBox ID="txtBuscar" runat="server" CssClass="form-control mb-2"
        placeholder="Buscar..." AutoPostBack="true"
        OnTextChanged="txtBuscar_TextChanged" />

    <asp:Button ID="btnBuscar" runat="server" Text="Buscar"
        CssClass="btn btn-primary mb-3"
        OnClick="btnBuscar_Click" />

    <asp:GridView ID="gvReservas" runat="server"
        AutoGenerateColumns="false"
        CssClass="table table-bordered text-center"
        OnRowCommand="gvReservas_RowCommand">

        <Columns>
            <asp:BoundField DataField="Nombre" HeaderText="Nombre" />
            <asp:BoundField DataField="Correo" HeaderText="Correo" />
            <asp:BoundField DataField="Cantidad" HeaderText="Cantidad" />
            <asp:BoundField DataField="Seccion" HeaderText="Sección" />
            <asp:ButtonField Text="Eliminar" CommandName="Eliminar" />
        </Columns>

    </asp:GridView>

</div>

</asp:Content>