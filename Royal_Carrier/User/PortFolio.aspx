<%@ Page Title="Portfolio" Language="C#" MasterPageFile="~/User/User.Master" AutoEventWireup="true" CodeFile="PortFolio.aspx.cs" Inherits="WebApplication1.job_portal.User.PortFolio" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <form id="form1" runat="server">
    <div> Hi This is the page 
        <br />
        <br />
      
        </div>




    <div class="container pb-5 pt-5">   
        <div class="main_container">
            <asp:DataList ID="DataList" Width="100%">
            <ItemTemplate>

                <div class="row gutters-sm">
                    <div class="col-md-4 mb-3">
                        <div class="card">
                            <div class="card-body">
                                <div class="flex flex-column align-text-center text-center">

                                    <img src="../../employee_image/150/1.jpg" alt="profile_pic" class="rounded-circle"/> 
                                    <h4> This is the heading </h4>


                                    <div class="mt-3" >
                                    <h4 class="text-capitalize"> Name </h4>
                                        <p class="text-capitalize mb-1"> Email </p>
                                        <p class="text-capitalize text-sm-center text-center">


                                            <i class="fade fa-map-marker"> Country</i>
                                        </p>


                                    </div>
                                </div>                
                            </div>
                        </div>
                    </div>
                     
                    
                </div>

                <div class="col-md-8">
                    
                    <div class="card mb-3"> 
                        <div class="card-body">


                           <div class="row">
                                <div class="col-sm-3">
                                    <h6 class="sm-0"> Full Name </h6>
                                </div>

                                <div class="text-sm-9 text-secondary text-capitalize"> 
                                    FullName
                                </div>
                            </div>




                              <div class="row">
                                <div class="col-sm-3">
                                    <h6 class="sm-0"> Email </h6>
                                </div>

                                <div class="text-sm-9 text-secondary text-capitalize"> 
                                    FullName

                                </div>
                              </div>




                              <div class="row">
                                <div class="col-sm-3">
                                    <h6 class="sm-0">  </h6>
                                </div>

                                <div class="text-sm-9 text-secondary text-capitalize"> 
                                    FullName

                                </div>
                              </div>



                              <div class="row">
                                <div class="col-sm-3">
                                    <h6 class="sm-0"> Full Name </h6>
                                </div>

                                <div class="text-sm-9 text-secondary text-capitalize"> 
                                    FullName

                                </div>
                              </div>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
            </asp:DataList>
        </div>
    </div>

    </form>

</asp:Content>
