<%@ Page Title="" Language="C#" MasterPageFile="~/job_portal/Admin/Admin.Master" AutoEventWireup="true" CodeFile="ContactList.aspx.cs" Inherits="WebApplication1.job_portal.Admin.ContactList" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>






<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


     <div class="container-fluid pt-4 pb-4">

        <div>
            <asp:Label ID="lbl_contact" runat="server" Text=""></asp:Label>
        </div>

        <h3> Contact List </h3>                                                                                                         

                 <div class="row mb-3 pt-sm-3">
                             <div class="col-md-12">


      <asp:GridView ID="gv_job_list" runat="server" CssClass="table table-bordered table-hover"
        EmptyDataText="No record found" AllowPaging="True" AutoGenerateColumns="False" PageSize="5" OnPageIndexChanging="gv_job_list_PageIndexChanging"
        DataKeyNames="id" OnRowDeleting="gv_job_list_RowDeleting">
        <Columns>
         
            <asp:BoundField DataField="Sr.No" HeaderText="Sr No">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>


            <asp:BoundField DataField="Message" HeaderText="Job Title">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

             <asp:BoundField DataField="Name" HeaderText="No Of Posts">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>


             <asp:BoundField DataField="Email" HeaderText="Description">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

             <asp:BoundField DataField="Subject" HeaderText="Qualifications">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>


            <asp:CommandField  CausesValidation="false" HeaderText="Delete" ShowDeleteButton="true" DeleteImageUrl="~/job_portal/assets/images/icons8-clear-symbol.gif" ButtonType="Image" >
                <ControlStyle Height="25px" Width="25px"/>
              <ItemStyle HorizontalAlign="Center" />
            </asp:CommandField>

       

            <asp:TemplateField HeaderText="Show Contact">
               <ItemTemplate>
                   <asp:LinkButton ID="btnEditJob" runat="server" CommandName="EditJob" CommandArgument='<%#Eval("id") %>'>
                       <asp:Image ID="editBtn" runat="server" ImageUrl="~/job_portal/assets/images/edit.gif" Height="25px"/>
                    </asp:LinkButton>
               </ItemTemplate>
                  <ItemStyle HorizontalAlign="Center" Width="25px"/>
            </asp:TemplateField>


        </Columns>
        <HeaderStyle BackColor="BlueViolet"  ForeColor="WhiteSmoke"/>

    </asp:GridView>


                                 </div>
                     </div>
         </div>

</asp:Content>
