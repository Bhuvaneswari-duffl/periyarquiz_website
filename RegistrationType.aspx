<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Registrationtype.aspx.cs" Inherits="Registrationtype" %>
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
    <meta property="twitter:description" content="An online quiz experience based on the ideologies of Thanthai Periyar">
    <meta property="twitter:image" content="">
    <!-- Style Sheets  -->
    <link rel="stylesheet" type="text/css" href="css/bootstrap.css" />
    <link rel="stylesheet" type="text/css" href="css/jquery-ui.css" />
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <link rel="stylesheet" type="text/css" href="css/new.css" />
</head>
<body>
    <form id="form1" runat="server">
         <!-- Header  -->
     <uc1:header id="header" runat="server" />

    <!-- Banner  -->
    <div id="home">
        <div>
            <div class="bannerImage bannerImage2">
                <div class="bannerContent">
                    <div>
                        <div>
                            <h2 class="mb-0 semiBoldFont text-uppercase">
                               Choose Registration Type
                            </h2>
                        </div>
                    </div>
                </div>

            </div>
        </div>
        <!-- Main content  -->

        <div class="registerBgColor">
            <div class="container-fluid">
                <div class="row pb-3">
                    <div class="col-lg-9 pt-4">
                        <div>
                            <div class="registrationBox p-3">
                                <div class="row mx-0">
                                    <div class="col-lg-4 d-flex justify-content-center">
                                        <div class="position-relative dashedLines">
                                            <div class="d-flex justify-content-center">
                                                <div class="whiteRoundBorder transparentBorder">
                                                    <div class="lightBlackRoundBorder mediumFont">
                                                        1
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="pt-2 f-18 whiteColor  text-uppercase">
                                                Read Instructions
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-4 d-flex justify-content-center">
                                        <div class="position-relative ">
                                            <div class="d-flex justify-content-center">
                                                <div class="whiteRoundBorder">
                                                    <div class="whiteRoundBorder1 mediumFont">
                                                        2
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="pt-2 f-18 whiteColor mediumFont text-uppercase">
                                                Registration
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-4 d-flex justify-content-center">
                                        <div>
                                            <div class="d-flex justify-content-center">
                                                <div class="whiteRoundBorder transparentBorder">
                                                    <div class="lightBlackRoundBorder ">
                                                        3
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="pt-2 f-18 whiteColor  text-uppercase">
                                                Login & Take Test
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="mt-4">
                                <div class="registrationFieldBox mb-5">
                                    <div>
                                       <div class="p-5 stripeBg registrationBox1 d-flex justify-content-center align-items-center">
                                           <div>
                                             
                                             <div class="pt-3" style="font-size: 20px;text-align: center;">
Choose the type of registration                                             </div>
                                             <div class="pt-4 d-flex justify-content-center">
<a href="registrationform.aspx">
                                                <input type="button" name="button1" value="Individual" id="button1" class="submitButton" > </a>
                                      <p style="padding-left: 10px; padding-right: 10px;"></p>
                                      <a href="SchoolRegistration.aspx">
                                                <input type="button" name="button1" value="School" id="button1" class="submitButton" > </a>
                                             </div>
                                           </div>

                                       </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 pt-4">
                        <div class="stickyMenu">
                            <div>
                                <div class="stepsBox px-3">
                                    <div>
                                        <div class="d-flex justify-content-center">
                                            <div class="simpleSteps mediumFont">
                                                3 Simple Steps To Quiz
                                            </div>
                                        </div>
                                        <div class="pt-3">
                                            <ol class="pl-4">
                                                <li class="py-2 registerBorderBottom">
                                                    Register with your details
                                                </li>
                                                <li class="py-2 registerBorderBottom">
                                                    You will receive your Registration Id
                                                </li>
                                                <!-- <li class="py-2 registerBorderBottom">
                                                    Choose your language preference
                                                </li> -->
                                                <!-- <li class="py-2 registerBorderBottom">
                                                    Choose your level
                                                </li> -->
                                                <li class="pt-2 pb-3">
                                                    Take the quiz ride
                                                </li>
                                            </ol>
                                        </div>

                                    </div>

                                </div>
                                <!-- <div class="py-4">
                                    <a href="http://pmu.edu/" target="_blank" class="text-decoration-none">
                                        <div
                                            class="pmuAdmission1 position-relative p-5 d-flex justify-content-center">
                                            <div class="z-index1">
                                                <div class="d-flex justify-content-center">
                                                    <img src="./images/pmu-logo.png" alt="PMU Logo" />
                                                </div>
                                                <div class="pt-5 mt-5 whiteColor text-center">
                                                    <h4 class="mediumFont"> Explore the <br /> University </h4>
                                                </div>
                                            </div>
                                        </div>
                                    </a>
                                </div> -->
                            </div>

                        </div>
                        <div>

                        </div>
                    </div>

                </div>
            </div>

        </div>

        <!-- Footer  -->
         <uc2:footer id="footer" runat="server" />
        </div>
        <!-- Script  -->
        <script type="text/javascript" src="js/jquery.js"></script>
        <script type="text/javascript" src="js/jquery-ui.js"></script>
        <script type="text/javascript" src="js/bootstrap.js"></script>
        <script>
               $(document).ready(function () {
                $(".takeQuiz-popup").click(function () {
                    $("#takequizPopup").css("display", "block");
                });
                $("#closePopup").click(function () {
                    $("#takequizPopup").css("display", "none");
                });
            });

            
            $(function () {
                $("#datepicker").datepicker({
                    changeMonth: true,
                    changeYear: true,
                    yearRange: '1960:2020',
                    dateFormat: 'dd/mm/yy',
                });
            });
        </script>

    </form>
<!-- Google Tag Manager -->
    <script>(function (w, d, s, l, i) {
            w[l] = w[l] || []; w[l].push({
                'gtm.start':
                    new Date().getTime(), event: 'gtm.js'
            }); var f = d.getElementsByTagName(s)[0],
                j = d.createElement(s), dl = l != 'dataLayer' ? '&l=' + l : ''; j.async = true; j.src =
                    'https://www.googletagmanager.com/gtm.js?id=' + i + dl; f.parentNode.insertBefore(j, f);
        })(window, document, 'script', 'dataLayer', 'GTM-5H893BR');</script>
    <!-- End Google Tag Manager -->

    <!-- Google Tag Manager (noscript) -->
    <noscript><iframe src="https://www.googletagmanager.com/ns.html?id=GTM-5H893BR" height="0" width="0"
            style="display:none;visibility:hidden"></iframe></noscript>
    <!-- End Google Tag Manager (noscript) -->
</body>
</html>
