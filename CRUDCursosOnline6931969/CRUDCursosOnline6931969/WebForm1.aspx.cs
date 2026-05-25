using System;
using System.Collections.Generic;
using System.Data;
using System.Data.OleDb;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRUDCursosOnline6931969
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        OleDbConnection con = new OleDbConnection(
        @"Provider=Microsoft.ACE.OLEDB.12.0;
        Data Source=C:\Users\cjfac\OneDrive\Documentos\CursosLinea6931969.accdb");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        //Nuevo 
        protected void Button1_Click(object sender, EventArgs e)
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
            DropDownList1.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";
        }

        //Guardar
        protected void Button2_Click(object sender, EventArgs e)
        {
            OleDbDataAdapter da = new OleDbDataAdapter(

          "insert into Cursos " +
          "(IdCurso, NombreCurso, Categoria, Instructor, Plataforma) " +

          "values(" +

          TextBox1.Text + ", '" +
          TextBox2.Text + "', '" +
          DropDownList1.SelectedItem.Text + "', '" +
          TextBox3.Text + "', '" +
          TextBox4.Text + "')"

          , con);

            DataSet ds = new DataSet();
            da.Fill(ds);

            ScriptManager.RegisterClientScriptBlock(
                this,
                this.GetType(),
                "alertMessage",
                "alert('Curso Guardado')",
                true);
        }

        //Mostrar
        protected void Button5_Click(object sender, EventArgs e)
        {
            OleDbDataAdapter da = new OleDbDataAdapter(
                "select * from Cursos",
                con);

            DataSet ds = new DataSet();

            da.Fill(ds);

            GridView1.DataSource = ds.Tables[0];
            GridView1.DataBind();
        }

        //Eliminar
        protected void Button4_Click(object sender, EventArgs e)
        {
            OleDbDataAdapter da = new OleDbDataAdapter(

                "delete from Cursos where IdCurso=" +
                TextBox1.Text,

                con);

            DataSet ds = new DataSet();

            da.Fill(ds);

            ScriptManager.RegisterClientScriptBlock(
                this,
                this.GetType(),
                "alertMessage",
                "alert('Curso Eliminado')",
                true);
        }

        //Buscar
        protected void Button6_Click(object sender, EventArgs e)
        {
            bool encontrado = false;

            con.Open();

            OleDbCommand cmd = new OleDbCommand(

                "select * from Cursos where IdCurso=" +
                TextBox1.Text,

                con);

            OleDbDataReader dr = cmd.ExecuteReader();

            while (dr.Read())
            {
                TextBox2.Text = dr["NombreCurso"].ToString();

                DropDownList1.Text = dr["Categoria"].ToString();

                TextBox3.Text = dr["Instructor"].ToString();

                TextBox4.Text = dr["Plataforma"].ToString();

                encontrado = true;
            }

            if (encontrado == false)
            {
                Response.Write("Curso no encontrado");
            }

            con.Close();
        }

        //Actualizar
        protected void Button3_Click(object sender, EventArgs e)
        {
            OleDbDataAdapter da = new OleDbDataAdapter(

            "update Cursos set " +

            "NombreCurso='" + TextBox2.Text + "', " +

            "Categoria='" + DropDownList1.SelectedItem.Text + "', " +

            "Instructor='" + TextBox3.Text + "', " +

            "Plataforma='" + TextBox4.Text + "' " +

            "where IdCurso=" + TextBox1.Text,

            con);

            DataSet ds = new DataSet();

            da.Fill(ds);

            ScriptManager.RegisterClientScriptBlock(
                this,
                this.GetType(),
                "alertMessage",
                "alert('Curso Actualizado')",
                true);
        }
    }
}