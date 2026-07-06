<%@ Page Title="" Language="C#" MasterPageFile="~/job_portal/Admin/Admin.Master" AutoEventWireup="true" CodeFile="NewJob.aspx.cs" Inherits="WebApplication1.job_portal.Admin.NewJob" %>




<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">


</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="container pt-4 pb-4" style="background-image:src('../../images/add%20new%20jobs.jpg'); background-repeat:no-repeat;background-attachment:fixed;background-size:cover;">
  
   

   <form>

                                           <h3 class="text-center"> Add New Job</h3>

                          <div class="form-row">
                            <div class="form-group col-md-6">
                              <label for="inputEmail4">Job Title</label>
                                <asp:TextBox runat="server" type="email" CssClass="form-control" id="txtjobTitle" placeholder="Ex. Web Developer,App Developer" required></asp:TextBox>
                            </div>



                            <div class="form-group col-md-6">
                              <label for="inputPassword4"> No Of Posts </label>
                                 <asp:TextBox runat="server" CssClass="form-control" id="txtNoOfPosts" placeholder="Ex. Web Developer,App Developer" TextMode="Number" required></asp:TextBox>
                            </div>
                          </div>


                          <div class="form-group">
                            <label for="inputAddress">Description</label>
                              <asp:TextBox  type="text" CssClass="form-control" id="txtDescription" placeholder="Enter The Job Description" runat="server" TextMode="MultiLine" required></asp:TextBox>
                          </div>


                    
                          <div class="form-row">
                            <div class="form-group col-md-6">
                              <label for="inputCity">Qualification</label>
                 
                                <asp:TextBox  type="text" CssClass="form-control" id="txtQualification" runat="server" TextMode="SingleLine" placeholder="Enter the Qualification" required></asp:TextBox>
                                
                            </div>


                            <div class="form-group col-md-4">
                              <label for="inputState">Experience</label>
                              <select id="inputState" class="form-control">
                                <option selected> Choose...</option>
                                <option>1</option>
                                <option>2</option>
                                <option>3</option>
                                <option>4</option>
                                <option>5</option>
                                <option>6</option>
                              </select>
                            </div>


                              <!---extra curriculum activities-->
                      
                          <div class="form-group">
                            <label for="inputAddress">Specializations</label>
                              <asp:TextBox  type="text" CssClass="form-control" id="txtSpecialization" placeholder="Enter extra curriculler activities" runat="server" TextMode="MultiLine" required></asp:TextBox>
                          </div>



                            <div class="form-row">
                            
                            <div class="form-group col-md-6">
                              <label for="inputEmail4"> Date Of Published</label>
                                <asp:TextBox runat="server" type="text" class="form-control" id="txtDateOfPublications" placeholder="Date of Publications" TextMode="DateTime" required></asp:TextBox>
                            </div>
                                
                                
                                
                                
                                <div class="form-group col-md-6">
                              <label for="inputEmail4">Last Date Of Apply</label>
                                <asp:TextBox runat="server" type="text" class="form-control" id="txtLastDate" placeholder="Date of apply" TextMode="DateTime" required></asp:TextBox>

                            </div>



                            <div class="form-group col-md-4">
                              <label for="inputPassword4"> Salary </label>
                                <asp:TextBox TextMode="Number" runat="server" CssClass="form-control" id="txtSalary" placeholder="Salary" required></asp:TextBox>
                            </div>
                          </div>
                              
                         

                
                          <div class="form-group col-md-10">
                            <label for="inputAddress">Addresses</label>
                              <asp:TextBox  type="text" CssClass="form-control" id="txtAddresses" placeholder="House#13, Lane04, Muktadhara,Dhaka - 1236" runat="server" TextMode="MultiLine" required></asp:TextBox>
                          </div>

             

                              <asp:Button ID="button_submit" runat="server" Text="Button" CssClass="form-control col-md-6"/>
                         
  </form>


</div>




</asp:Content>
