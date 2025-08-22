<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Error.aspx.cs" Inherits="Error" %>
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
    </style>
    <!-- Google tag (gtag.js) -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-02NSD1JZR6"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());

  gtag('config', 'G-02NSD1JZR6');
</script>

</script>
</head>

    <body>
        <form id="form1" runat="server">
         <!-- Header  -->
         <uc1:header id="header" runat="server" />

     
    <div class="registerBgColor">
        <div class="container-fluid">
            <div class="row py-3 justify-content-center">
                <div class="col-lg-9 pt-5">
                    <div>
                        <div class="registrationBox p-3" style="display: none;">
                            <div class="text-uppercase" style="display: none;">
                                <h3 class="whiteColor mediumFont text-center mb-0">Congratulations !</h3>
                            </div>
                        </div>

                        <div class="mt-5">
                            <div class="registrationFieldBox mb-5">
                                <div>
                                   <div class="p-5 stripeBg registrationBox1">
                                       <div class="text-center">
                                           <h2 class="mb-4 semiBold"><asp:Label ID="lblmsg" runat="server" Text=""></asp:Label> </h2>  
                                       </div>
                                       <div>
                                           <div class="d-flex justify-content-center">
                                        <div class="dynamic-pie__container">
                                           
                                           
                                          </div>
                                       </div>
                                          
                                         <div class="pt-3">
                                             <div class="row mx-0">
                                                 <div class="col-lg-4 d-flex align-items-center pt-2 justify-content-end jusStart">
                                                     <div>
                                                         <div class="d-flex">
                                                             <div class="pr-3">
                                                     
                                                             </div>
                                                             <div class="blackColor mediumFont">
                                                       
                                                             </div>
                                                         </div>
                                                     </div>
                                                 </div>
                                                 <div class="col-lg-4 d-flex align-items-center pt-2 justify-content-center jusStart">
                                                    <div>
                                                        <div class="d-flex">
                                                            <div class="pr-3">
                                                              
                                                            </div>
                                                            <div class="blackColor mediumFont">
                                                     
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-lg-4 d-flex align-items-center pt-2 justify-content-start jusStart">
                                                    <div>
                                                        <div class="d-flex">
                                                            <div class="pr-3">
                                                
                                                            </div>
                                                            <div class="blackColor mediumFont">
                                                    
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
                

            </div>
        </div>

    </div>



  

                <!-- Footer  -->
                <uc2:footer id="footer" runat="server" />
                <script>
                     $(document).ready(function () {
                $(".takeQuiz-popup").click(function () {
                    $("#takequizPopup").css("display", "block");
                });
                $("#closePopup").click(function () {
                    $("#takequizPopup").css("display", "none");
                });
            });
                </script>
    </form>
</body>
</html>
