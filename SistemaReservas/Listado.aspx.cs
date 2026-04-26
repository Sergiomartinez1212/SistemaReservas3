using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;

namespace SistemaReservas
{
    public partial class Listado : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                CargarDatos();
            }
        }

        private void CargarDatos()
        {
            if (Session["Reservas"] != null)
            {
                List<Reserva> reservas = (List<Reserva>)Session["Reservas"];
                gvReservas.DataSource = reservas;
                gvReservas.DataBind();
            }
        }

        private void FiltrarDatos(string filtro)
        {
            if (Session["Reservas"] != null)
            {
                List<Reserva> reservas = (List<Reserva>)Session["Reservas"];

                var filtradas = reservas.Where(r =>
                    (r.Nombre ?? "").ToLower().Contains(filtro.ToLower()) ||
                    (r.Correo ?? "").ToLower().Contains(filtro.ToLower()) ||
                    (r.Seccion ?? "").ToLower().Contains(filtro.ToLower())
                ).ToList();

                gvReservas.DataSource = filtradas;
                gvReservas.DataBind();
            }
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            string filtro = txtBuscar.Text.Trim();

            if (string.IsNullOrEmpty(filtro))
            {
                lblMensaje.Text = "";
                CargarDatos();
            }
            else
            {
                lblMensaje.Text = "Mostrando resultados de búsqueda";
                FiltrarDatos(filtro);
            }
        }

        protected void txtBuscar_TextChanged(object sender, EventArgs e)
        {
            btnBuscar_Click(sender, e);
        }

        protected void gvReservas_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Eliminar")
            {
                int index = Convert.ToInt32(e.CommandArgument);

                List<Reserva> reservas = (List<Reserva>)Session["Reservas"];

                reservas.RemoveAt(index);

                Session["Reservas"] = reservas;

                lblMensaje.Text = "Reserva eliminada correctamente";

                CargarDatos();
            }
        }

        protected void btnCerrarSesion_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }

        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }
    }
}