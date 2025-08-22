<%@ Page Language="C#" AutoEventWireup="true" CodeFile="already-registered1.aspx.cs" Inherits="already_registered" %>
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

    <style type="text/css">
        .auto-style1 {
            background: transparent;
            border: 1px solid #707070;
            border-radius: 5px;
            padding: 5px 10px;
        }
    </style>

</head>
<body>
    <form id="form1" runat="server">
         <uc1:header id="header" runat="server" />
        <div id="home">
        <div>
            <div class="bannerImage">
                <div class="bannerContent">
                    <div>
                        <div>
                            <h2 class="mb-0 semiBoldFont text-uppercase">
                                Registration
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
                                                <div class="whiteRoundBorde transparentBorderr">
                                                    <div class="lightBlackRoundBorder">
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
                                        <div>
                                            <div class="d-flex justify-content-center">
                                                <div class="whiteRoundBorder transparentBorder">
                                                    <div class="lightBlackRoundBorder">
                                                        2
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="pt-2 f-18 whiteColor  text-uppercase">
                                                Registration
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-4 d-flex justify-content-center">
                                        <div>
                                            <div class="d-flex justify-content-center">
                                                <div class="whiteRoundBorder ">
                                                    <div class="whiteRoundBorder1 mediumFont">
                                                        3
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="pt-2 f-18 whiteColor mediumFont  text-uppercase">
                                                Login & Take Test
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="mt-4">
                                <div class="registrationFieldBox mb-5">
                                    <div class="container-fluid pb-4">
                                        <div>
                                            <div class="d-flex pb-1 justify-content-between registerBorderBottom">
                                                <div>
                                                    <div class="pt-4 pl-2">
                                                        <h4 class="mediumFont ">Login
                                                        </h4>
                                                       
                                                    </div>
                                                </div>

                                            </div>
                                            <div>
                                                <div>
                                                    <div class="row mx-0 pt-4">
                                                           <div class="col-lg-4 col-md-5">
                                                            <div class="f-18 mediumFont">
                                                                Registration Number <span
                                                                    class="starIcon">*</span>
                                                            </div>
                                                           </div>
                                                           <div class="col-lg-5 col-md-5">
                                                            <asp:TextBox ID="txtRegNo" runat="server" placeholder="Enter Registration Number"
                                                            autocomplete="off" CssClass="customInput">
                                                        </asp:TextBox>

                                                        <div class="errorMessage">
                                                            <asp:RequiredFieldValidator ID="RvFirstName"
                                                                runat="server" ControlToValidate="txtRegNo"
                                                                ErrorMessage="Please enter your Registration Number"
                                                                ValidationGroup="UserValidationGroup"
                                                                Display="Dynamic" SetFocusOnError="true">
                                                            </asp:RequiredFieldValidator>

                                                        </div>
                                                           </div>
                                                    </div>

                                                    <div class="row mx-0 pt-4">
                                                      <div class="col-lg-4 col-md-5">
                                                        <div class="f-18 mediumFont">
                                                            Password <span
                                                                class="starIcon">*</span>
                                                        </div>
                                                      </div>  
                                                      <div class="col-lg-5 col-md-5">
                                                        <asp:TextBox ID="txtpassword" runat="server" placeholder="Enter password"
                                                        autocomplete="off" CssClass="customInput">
                                                    </asp:TextBox>

                                                    <div class="errorMessage">
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1"
                                                            runat="server" ControlToValidate="txtpassword"
                                                            ErrorMessage="Please enter your password"
                                                            ValidationGroup="UserValidationGroup"
                                                            Display="Dynamic" SetFocusOnError="true">
                                                        </asp:RequiredFieldValidator>
                                                         <asp:Label ID="Label1" runat="server" Text=""></asp:Label>
                                                    </div>
                                                      </div>
                                                    </div>
                                                    <div class="row mx-0 pt-4">
                                                        <div class="col-lg-4 col-md-5"></div>
                                                        <div class="col-lg-5 col-md-5">
                                                            <div class="">
                                                                <div>
                                                                    <asp:Button ID="btnSubmit" runat="server"
                                                                        CssClass="submitButton" Text="Submit"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        OnClick="btnSubmit_Click" />
                                                                    <%--<button class="submitButton" onclick="location.href='choose-level.html'">Submit</button>--%>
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
                   
                    <div class="col-lg-3 py-4">
                        <div class="stickyMenu">
                            <div>
                                <div>
                                    <a href="http://pmu.edu/" target="_blank" class="text-decoration-none">
                                        <div class="pmuAdmission1 position-relative p-5 d-flex justify-content-center">
                                            <div class="z-index1">
                                                <div class="d-flex justify-content-center">
                                                    <img src="./images/pmu-logo.png" alt="PMU Logo" />
                                                </div>
                                                <div class="pt-5 mt-5 whiteColor text-center">
                                                    <h4 class="mediumFont"> Explore the <br /> University  </h4>
                                                </div>
                                            </div>
                                        </div>
                                    </a>
                                </div>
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

            function validatespecialcharctore(e) {
                var keyCode = e.keyCode || e.which;
                var emailReg = /^[a-zA-Z0-9_\s.]+$/;
                var isValid = emailReg.test(String.fromCharCode(keyCode));
                return isValid;
            }

            function validateNumber(event) {

                var key = window.event ? event.keyCode : event.which;

                if (event.keyCode == 8 || event.keyCode == 46
                    || event.keyCode == 37 || event.keyCode == 39) {
                    return true;
                }
                else if (key < 48 || key > 57) {
                    return false;
                }
                else return true;
            };
            

            $(function () {


               
                $('[id^=txtpassword]').keypress(validateNumber);
              




                $('#btnSubmit').on('click', function (e) {
                    $("#btnSubmit").val("submit");
                    return true;
                });
            });
        </script>
        
        <script>
            $(function () {
                $("#datepicker").datepicker({
                    changeMonth: true,
                    changeYear: true,
                    yearRange: '1960:2020',
                    dateFormat: 'dd/mm/yy',
                });
            });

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
