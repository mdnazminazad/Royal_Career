<%@ Page Title="" Language="C#" EnableEventValidation="false" MasterPageFile="~/job_portal/Admin/Admin.Master" AutoEventWireup="true" CodeFile="JobList.aspx.cs" Inherits="WebApplication1.job_portal.Admin.JobList" %>




<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">


    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.0.3/css/font-awesome.css"
        rel="stylesheet" type="text/css" />
    <style type="text/css">
        .checkbox {
            padding-left: 20px;
        }

            .checkbox label {
                display: inline-block;
                vertical-align: middle;
                position: relative;
                padding-left: 5px;
            }

                .checkbox label::before {
                    content: "";
                    display: inline-block;
                    position: absolute;
                    width: 17px;
                    height: 17px;
                    left: 0;
                    margin-left: -20px;
                    border: 1px solid #cccccc;
                    border-radius: 3px;
                    background-color: #fff;
                    -webkit-transition: border 0.15s ease-in-out, color 0.15s ease-in-out;
                    -o-transition: border 0.15s ease-in-out, color 0.15s ease-in-out;
                    transition: border 0.15s ease-in-out, color 0.15s ease-in-out;
                }

                .checkbox label::after {
                    display: inline-block;
                    position: absolute;
                    width: 16px;
                    height: 16px;
                    left: 0;
                    top: 0;
                    margin-left: -20px;
                    padding-left: 3px;
                    padding-top: 1px;
                    font-size: 11px;
                    color: #FF4357;
                }

            .checkbox input[type="checkbox"] {
                opacity: 0;
                z-index: 1;
            }

                .checkbox input[type="checkbox"]:checked + label::after {
                    font-family: "FontAwesome";
                    content: "\f00c";
                }

        .checkbox-primary input[type="checkbox"]:checked + label::before {
            background-color: #FF4357;
            border-color: #FF4357;
        }

        .checkbox-primary input[type="checkbox"]:checked + label::after {
            color: #fff;
        }
    </style>
    <style>
        .radiobuttonlist {
            font: 12px Verdana, sans-serif;
            color: #000; /* non selected color */
        }

            .radiobuttonlist input {
                width: 0px;
                height: 20px;
            }

            .radiobuttonlist label {
                color: #FF4357;
                background-color: #FFF;
                padding-left: 6px;
                padding-right: 6px;
                padding-top: 2px;
                padding-bottom: 2px;
                border: 1px solid #FF4357;
                border-radius: 10%;
                margin: 0px 0px 0px 0px;
                white-space: nowrap;
                clear: left;
                margin-right: 5px;
            }

            .radiobuttonlist span.selectedradio label {
                background-color: #FF4357;
                color: #FFF;
                font-weight: bold;
                border-bottom-color: #F3F2E7;
                padding-top: 4px;
            }

            .radiobuttonlist label:hover {
                color: #CC3300;
                background: #D1CFC2;
            }

        .radiobuttoncontainer {
            position: relative;
            z-index: 1;
        }

        .radiobuttonbackground {
            position: relative;
            z-index: 0;
            border: solid 1px #AcA899;
            padding: 10px;
            background-color: #F3F2E7;
        }
    </style>
</asp:Content>




<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

        <div class="container-fluid pt-4 pb-4">

        <div>
            <asp:Label ID="lblmsg" runat="server" Text=""></asp:Label>
        </div>

        <h3> Job List </h3>                                                                                                         

                 <div class="row mb-3 pt-sm-3">
                             <div class="col-md-12">

    <asp:GridView ID="gv_job_list" runat="server" CssClass="table table-bordered table-hover"
        EmptyDataText="No record found" AllowPaging="True" AutoGenerateColumns="False" PageSize="5" OnPageIndexChanging="gv_job_list_PageIndexChanging"
        DataKeyNames="jobId" OnRowDeleting="gv_job_list_RowDeleting" OnRowCommand="gv_job_list_RowCommand">
        <Columns>
         
            <asp:BoundField DataField="Sr.No" HeaderText="Sr No">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

             

            <asp:BoundField DataField="title" HeaderText="Job Title">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

             <asp:BoundField DataField="NoOfPosts" HeaderText="No Of Posts">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>


             <asp:BoundField DataField="Description" HeaderText="Description">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

             <asp:BoundField DataField="Qualification" HeaderText="Qualifications">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

             <asp:BoundField DataField="Experience" HeaderText="Experience ">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

             <asp:BoundField DataField="LastDateToApply" HeaderText="Last date to apply" DataFormatString="{0:dd MMMM YYYY}">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

             <asp:BoundField DataField="Salary" HeaderText="Salary">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

          
             <asp:BoundField DataField="CompanyName" HeaderText="Company Name">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

             <asp:BoundField DataField="Website" HeaderText="Website">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

             <asp:BoundField DataField="Email" HeaderText="Email">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

             <asp:BoundField DataField="Addresses" HeaderText="Addresses">
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>

            <asp:CommandField  CausesValidation="false" HeaderText="Delete" ShowDeleteButton="true" DeleteImageUrl="~/job_portal/assets/images/icons8-clear-symbol.gif" ButtonType="Image">
                <ControlStyle Height="25px" Width="25px"/>
              <ItemStyle HorizontalAlign="Center" />
            </asp:CommandField>

       

            <asp:TemplateField HeaderText="Edit">
               <ItemTemplate>
                   <asp:LinkButton ID="btnEditJob" runat="server" CommandName="EditJob" CommandArgument='<%#Eval("jobId") %>'>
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

     

