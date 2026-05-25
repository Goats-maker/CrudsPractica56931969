<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="CRUDCursosOnline6931969.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Cursos Online</title>
 <style>
        body{
            font-family: Arial;
        }

        .titulo{
            font-size:35px;
            font-weight:bold;
        }

        table{
            width:70%;
        }

        td{
            padding:10px;
            font-size:20px;
        }

        .btn{
            font-size:20px;
            padding:10px;
        }
    </style>

</head>
<body>
    <form id="form1" runat="server">

        <center>

            <h1 class="titulo">CRUD CURSOS ONLINE</h1>

            <table>

                <tr>
                    <td>ID Curso</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>

                        <asp:Button ID="Button6"
                            runat="server"
                            Text="Buscar"
                            OnClick="Button6_Click" />
                    </td>
                </tr>

                <tr>
                    <td>Nombre Curso</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>Categoría</td>
                    <td>:</td>
                    <td>

                        <asp:DropDownList ID="DropDownList1" runat="server">

                            <asp:ListItem>Programación</asp:ListItem>
                            <asp:ListItem>Diseño</asp:ListItem>
                            <asp:ListItem>Marketing</asp:ListItem>
                            <asp:ListItem>Base de Datos</asp:ListItem>

                        </asp:DropDownList>

                    </td>
                </tr>

                <tr>
                    <td>Instructor</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>Plataforma</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                    </td>
                </tr>

            </table>

            <br />

            <asp:Button ID="Button1" runat="server"
                Text="Nuevo"
                CssClass="btn"
                OnClick="Button1_Click" />

            <asp:Button ID="Button2" runat="server"
                Text="Guardar"
                CssClass="btn"
                OnClick="Button2_Click" />

            <asp:Button ID="Button3" runat="server"
                Text="Actualizar"
                CssClass="btn"
                OnClick="Button3_Click" />

            <asp:Button ID="Button4" runat="server"
                Text="Eliminar"
                CssClass="btn"
                OnClick="Button4_Click" />

            <asp:Button ID="Button5" runat="server"
                Text="Mostrar"
                CssClass="btn"
                OnClick="Button5_Click" />

            <br /><br />

            <asp:GridView ID="GridView1"
                runat="server"
                Width="70%" CellPadding="4" ForeColor="#333333" GridLines="None">
                <AlternatingRowStyle BackColor="White" />
                <EditRowStyle BackColor="#2461BF" />
                <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#EFF3FB" />
                <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#F5F7FB" />
                <SortedAscendingHeaderStyle BackColor="#6D95E1" />
                <SortedDescendingCellStyle BackColor="#E9EBEF" />
                <SortedDescendingHeaderStyle BackColor="#4870BE" />
            </asp:GridView>

        </center>

    </form>
</body>
</html>
