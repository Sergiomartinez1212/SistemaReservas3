using System;
using System.Collections.Generic;
using System.Web.UI;

namespace SistemaReservas
{
    public partial class Formulario : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["EditarIndex"] != null)
            {
                int index = (int)Session["EditarIndex"];
                List<Reserva> reservas = (List<Reserva>)Session["Reservas"];

                if (reservas != null && index < reservas.Count)
                {
                    Reserva r = reservas[index];
                    txtNombre.Text = r.Nombre;
                    txtCorreo.Text = r.Correo;
                    txtCantidad.Text = r.Cantidad.ToString();
                    ddlSeccion.SelectedValue = r.Seccion;
                }
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int cantidad = int.Parse(txtCantidad.Text);
            if (Session["Reservas"] == null) Session["Reservas"] = new List<Reserva>();
            List<Reserva> reservas = (List<Reserva>)Session["Reservas"];

            if (Session["EditarIndex"] != null)
            {
                int index = (int)Session["EditarIndex"];
                reservas[index].Nombre = txtNombre.Text;
                reservas[index].Correo = txtCorreo.Text;
                reservas[index].Cantidad = cantidad;
                reservas[index].Seccion = ddlSeccion.SelectedValue;
                Session["EditarIndex"] = null;
                lblMensaje.Text = "Actualizado correctamente";
            }
            else
            {
                reservas.Add(new Reserva
                {
                    Nombre = txtNombre.Text,
                    Correo = txtCorreo.Text,
                    Cantidad = cantidad,
                    Seccion = ddlSeccion.SelectedValue
                });
                lblMensaje.Text = "Guardado correctamente";
            }

            Session["Reservas"] = reservas;
            txtNombre.Text = ""; txtCorreo.Text = ""; txtCantidad.Text = ""; ddlSeccion.SelectedIndex = 0;
        }

        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("Listado.aspx");
        }
    }
}