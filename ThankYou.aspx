<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ThankYou.aspx.cs" Inherits="ThankYou" %>
<%@ Register src="includes/UCHeader.ascx" tagname="header" tagprefix="uc1" %>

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
    <meta property="twitter:description" content="An online quiz experience based on the ideologies of Thanthai Periyar">
    <meta property="twitter:image" content="">
    <!-- Style Sheets  -->
    <link rel="stylesheet" type="text/css" href="css/bootstrap.css" />
    <link rel="stylesheet" type="text/css" href="css/jquery-ui.css" />
    <link rel="stylesheet" type="text/css" href="css/style.css" />

    <link rel="stylesheet" type="text/css" href="css/new.css" />

    <style type="text/css">
        .auto-style1 {
            background: transparent;
            border: 1px solid #707070;
            border-radius: 5px;
            padding: 5px 10px;
        }
        .topBorder {
            height: 2px;
        }
        .mediumFont {
            font-size: 20px;
        }
    </style>


</head>
<body>      
          <!-- Header  -->
          <uc1:header id="header" runat="server" />
        
       <div id="home">
       <div>
           <div class="bannerImage bannerImage2">
               <div class="bannerContent">
                   <div>
                       <div>
                           <h2 class="mb-0 semiBoldFont text-uppercase">
                               Periyar 1000
                           </h2>
                       </div>
                   </div>
               </div>

           </div>
       </div>
                  <!-- ------- -->
                  <div class="col-sm-10 col-11" style="margin-left: auto; margin-right: auto;">
        <div class="registrationFieldBox mb-5 mt-5">
            <div class="container-fluid pb-4">
                <div>
                    <div class=" pb-1 mb-3 ">
                        <div class="pt-4 pl-2">
                            <h2 class="mediumFont  text-center">Thank You!
                                        </h2>

                        </div>
                    </div>
                    <div class="col-md-10 col-12 p-0  m-auto">
                        <div class="mediumFont text-center">
                            <h4 class="mb-3">Registration No : <span class="registerColor">
                                <asp:Label ID="lblRegID" runat="server"></asp:Label></span> </h4>
                        </div>
                    </div>
                    <div>
                        <div class="">
                            <h5 class="text-center">You can take the test anytime during February 16<sup>th</sup>, 17<sup>th</sup> and 18<sup>th</sup>, 2024.</h5>
                        </div>
                        <div class="text-center pt-4">
                            <a href="https://periyarquiz.pmu.edu/" id="btnSubmit" class="submitButton btnclick btn btn-dark text-white">Go to Home</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

                   <!-- E - Books  -->
        <div id="ebooks" class="stripeBg col-12">
            <div class="row justify-content-center justify-content-lg-start">
                <div class="col-lg-6  col-md-9 col-12">
            <div class="pt-5 pb-3">
                <div class="text-start">
                    <div class="text-center">
                        <h4 class="mb-0 mediumFont text-uppercase">
                            REFERENCE E-BOOKS
                        </h4>
                    </div>
                    <div class="d-flex justify-content-center">
                        <div class="topBorder mt-2"></div>
                    </div>
                </div>
                <div class="pt-1 ">
                    <div class="row py-3 mx-0">
                        <div class="col-12 pt-1 text-center">
                            <div>
                                <p class="f-18" >
                                    Periyar 1000 is available in two languages - Tamil and English
                                </p>
                                <div class="d-flex align-items-center justify-content-center">
                                    <div>
                                        <img src="./images/pdf.svg" alt="PDF" />
                                    </div>
                                    <div class="f-18 mediumFont pl-2">
                                        Download E-books here :
                                    </div>
                                    <div class="pl-2">
                                        <a href="./pdf/Vaikkom Periyar 1000 Q&A Tamil Book Form-5.pdf" target="_blank"
                                            class="pdfBooks">Tamil</a>
                                    </div>
                                    <div class="pl-2">
                                        <a href="./pdf/Vaikkom Periyar 1000 Q&A English Book-Form-10.pdf" target="_blank"
                                            class="pdfBooks">English</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                      
                    </div>
                </div>
            </div>
        </div>
        <div class="col-lg-6 col-md-9 col-12">
            <!-- Contact -->
            <div class="pt-5">
                <div>
                    <div class="text-center">
                        <h4 class="mb-0 mediumFont text-uppercase">
                            for further Queries
                        </h4>
                    </div>
                    <div class="d-flex justify-content-center">
                        <div class="topBorder mt-2"></div>
                    </div>
                </div>
                <div class="py-3 container-fluid">
                    <div class="row mx-0 justify-content-md-start justify-content-center align-items-md-start align-items-center">
                        <div class="col-sm-6   col-12 d-flex justify-content-end jusStart pt-2">
                            <div>
                                <div class="d-flex align-items-center">
                                    <div>
                                        <img src="./images/send.svg" alt="Mail" />
                                    </div>
                                    <div class="f-18  pl-2">
                                        <a href="mailto:periyarquister@pmu.edu"
                                            class="blackColor text-decoration-none">periyarquiz@pmu.edu</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6 col-12 pt-2">
                            <div>
                                <div>
                                    <div class="d-flex align-items-center">
                                        <div>
                                            <img src="./images/phone.svg" alt="Call" />
                                        </div>
                                        <div class="f-18  pl-2 d-flex">
                                            <div>
                                                <a href="tel:919442398287" class="blackColor text-decoration-none">+91
                                                    9442398287</a>
                                            </div>
                                            <!--<div class="pl-2">
                                                ,
                                            </div>-->
                                            <!--<div class="pl-2">
                                                <a href="tel:916987543210" class="blackColor text-decoration-none">+91
                                                    6987543210</a>
                                            </div>-->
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
        <footer class="blackBg py-2">
            <div class="container-fluid">
                <div class="d-flex justify-content-between">
                    <div class="whiteColor">
                        © <%=DateTime.Now.Year%> Periyar Quizster
                    </div>
                    <div>
                        <a href="https://duffldigital.com/" target="_blank"
                            class="text-decoration-none whiteColor ">Duffl Digital</a>
                    </div>
                </div>
            </div>
        </footer>
       </div>       
</body>
</html>
