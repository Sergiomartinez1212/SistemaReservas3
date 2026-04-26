<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Formulario.aspx.cs" Inherits="SistemaReservas.Formulario" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="card p-4 shadow-lg" style="max-width: 500px; margin: auto; mt-5">
        <h2 class="text-center mb-4">Registrar Reserva</h2>

        <asp:Label ID="lblMensaje" runat="server" CssClass="text-success d-block mb-2"></asp:Label>

        <div class="mb-3">
            <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Nombre completo" />
            <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre" 
                ErrorMessage="El nombre es mandatorio" ForeColor="Red" Display="Dynamic" />
        </div>

        <div class="mb-3">
            <asp:TextBox ID="txtCorreo" runat="server" CssClass="form-control" placeholder="Correo electrónico" />
            <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo" 
                ErrorMessage="El correo es obligatorio por favor ingreselo" ForeColor="Red" Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revCorreo" runat="server" ControlToValidate="txtCorreo"
                ErrorMessage="Formato de correo inválido" ForeColor="Red" Display="Dynamic"
                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
        </div>

        <div class="mb-3">
            <asp:TextBox ID="txtCantidad" runat="server" CssClass="form-control" placeholder="Cantidad" TextMode="Number" />
            <asp:RequiredFieldValidator ID="rfvCantidad" runat="server" ControlToValidate="txtCantidad" 
                ErrorMessage="La cantidad es obligatoria porfavor introduscala" ForeColor="Red" Display="Dynamic" />
            <asp:RangeValidator ID="rvCantidad" runat="server" ControlToValidate="txtCantidad"
                MinimumValue="1" MaximumValue="50" Type="Integer"
                ErrorMessage="Entre 1 y 50" ForeColor="Red" Display="Dynamic" />
        </div>

        <div class="mb-3">
            <asp:DropDownList ID="ddlSeccion" runat="server" CssClass="form-control">
                <asp:ListItem Text="Porfavor seleccione" Value="" />
                <asp:ListItem Text="AULA 101" Value="AULA 101" />
                <asp:ListItem Text="AULA 103" Value="AULA 103" />
                <asp:ListItem Text="LABORATORIO" Value="LABORATORIO" />
            </asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvSeccion" runat="server" ControlToValidate="ddlSeccion"
                InitialValue="" ErrorMessage="Seleccione sección" ForeColor="Red" Display="Dynamic" />
        </div>

        <div class="d-grid gap-2">
            <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn btn-primary" OnClick="btnGuardar_Click" />
            <asp:Button ID="btnVolver" runat="server" Text="Volver" CssClass="btn btn-secondary" OnClick="btnVolver_Click" CausesValidation="false" />
        </div>
    </div>
</asp:Content>