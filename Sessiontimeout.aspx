<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Sessiontimeout.aspx.cs" Inherits="Sessiontimeout" %>
<%@ Register src="includes/UCHeader.ascx" tagname="header" tagprefix="uc1" %>
<%@ Register src="includes/UCFooter.ascx" tagname="footer" tagprefix="uc2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Periyar Quizster</title>
    <meta name="title" content="Periyar Quizster">
    <meta name="description" content="An online quiz experience based on the ideologies of Thanthai Periyar">
    <link rel="icon" type="image/x-icon" href="./images/Favicon.png" />
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="https://pmu.edu/periyarquiz/">
    <meta property="og:title" content="Periyar Quizster">
    <meta property="og:description" content="An online quiz experience based on the ideologies of Thanthai Periyar">
    <meta property="og:image" content="">

    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="https://pmu.edu/periyarquiz/">
    <meta property="twitter:title" content="Periyar Quizster">
    <meta property="twitter:description"
        content="An online quiz experience based on the ideologies of Thanthai Periyar">
    <meta property="twitter:image" content="">
    <!-- Style Sheets  -->
    <link rel="stylesheet" type="text/css" href="css/bootstrap.css" />
    <link rel="stylesheet" type="text/css" href="css/jquery-ui.css" />
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <link rel="stylesheet" type="text/css" href="css/pie-chart.css" />
    <link rel="stylesheet" type="text/css" href="css/new.css" />
        <!-- <script type="text/javascript">
    function confirmSubmit() {
        return confirm('Are you sure you wish to submit the quiz?');

    } -->
    <style>
        .stripeBg {
            height: 500px;
        }
        .timeout-text{
            font-size: 18px;
            font-weight: 100;
        }

    </style>

</head>

    <body>

              <form id="form1"  runat="server">
               <asp:ScriptManager ID="ScriptManager2" runat="server"></asp:ScriptManager>
               
                        <!-- Header  -->
                        <uc1:header id="header" runat="server" />
    <div class="registerBgColor">
        <div class="container-fluid">
            <div class="row py-3 justify-content-center">
                <div class="col-lg-9 pt-5">
                    <div>
    

                        <div class="">
                            <div class="registrationFieldBox mb-5">
                                <div>
                                   <div class="p-5 stripeBg registrationBox1">
                                       <div class="text-center">
                                           <h1 class="mb-4 semiBold">Oops!</h1>  
                                       </div>
                                       <div>

                                          
                                         <div class="pt-3">
                                             <div class="row mx-0">
                                                 <div class="col-8 m-auto pt-2 jusStart">
                                                     
                                                            
                                                             <div class="blackColor mediumFont text-center">
                                                               
                                                                <h4>Something went wrong!</h4>
                                                                <p class="timeout-text">Please try again after sometime.</p>
                                                             </div>
                                   
                                                     
                                                 </div>
                                               
                                               
                                             </div>
                                          
                                         </div>
                                    
                                       </div>

                                   </div>
                                </div>

                            </div>
                        </div>
                    </div>
                </div>
                

            </div>
        </div>
         <uc2:footer id="footer" runat="server" />
    </div>
                  </form>

        </body>
        </html>