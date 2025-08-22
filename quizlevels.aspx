<%@ Page Language="C#" AutoEventWireup="true" CodeFile="quizlevels.aspx.cs" Inherits="quizlevels" %>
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
    <!-- Google tag (gtag.js) -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-02NSD1JZR6"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());

  gtag('config', 'G-02NSD1JZR6');
</script>

</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="sm" runat="server"></asp:ScriptManager>
    <!-- Header  -->
     <uc1:header id="header" runat="server" />

    <!-- Banner  -->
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
                                                <div class=" whiteRoundBorder transparentBorder">
                                                    <div class=" lightBlackRoundBorder ">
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
                                                <div class="whiteRoundBorder ">
                                                    <div class="whiteRoundBorder1 mediumFont ">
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
                                    <div class="container-fluid pb-4">
                                        <div>
                                            <div class="d-flex pb-1 justify-content-between registerBorderBottom">
                                                <div>
                                                    <div class="pt-4 pl-2">
                                                        <h4 class="mediumFont " style="text-transform: capitalize;">Choose your Level
                                                        </h4>
                                                        <!-- <p>
                                                            Lorem ipsum Dolor sit
                                                        </p> -->
                                                    </div>
                                                </div>

                                            </div>
                                            <div>
                                                <div>
                                                    <div class="row mx-0 pt-5">
                                                        <div class="col-lg-4">
                                                            <div>
                                                                <div class="f-18 mediumFont">Registration Number <span
                                                                        class="starIcon">*</span></div>
                                                            </div>
                                                        </div>
                                                        <div class="col-lg-5">
                                                            <div>
                                                                <div>
                                                                    <asp:TextBox ID="txtRegNo" runat="server"  CssClass="customInput checkIcon" Enabled="false" ></asp:TextBox>
                                                                    
                                                                </div>
                                                            </div>

                                                        </div>
                                                    </div>

                                                </div>

                                                <div class="row mx-0 pt-5">
                                                    <div class="col-lg-4">
                                                        <div>
                                                            <div class="f-18 mediumFont">Select Language <span
                                                                    class="starIcon">*</span></div>
                                                        </div>
                                                    </div>
                                                    <div class="col-lg-5">
                                                        <div class="d-flex">
                                                            <div class="">
                                                               <asp:RadioButtonList runat="server" ID="rbLanguage" AutoPostBack="true" RepeatDirection="Horizontal" RepeatLayout="Flow" OnSelectedIndexChanged="rbLanguage_SelectedIndexChanged">
                                                    <asp:ListItem Value="Tamil">Tamil</asp:ListItem>
                                                    <asp:ListItem Value="English">English</asp:ListItem>
                                                    <%--<asp:ListItem Value="Others">French</asp:ListItem>--%>
                                                </asp:RadioButtonList>
                                                            </div>
                                                            
                                                        </div>
                                                        <div class="errorMessage">
                                                             <asp:RequiredFieldValidator ID="rvLanguage" runat="server" ValidationGroup="UserValidationGroup"
                                                                  ControlToValidate="rbLanguage" ErrorMessage="Please select language" SetFocusOnError="true"
                                                                  Display="Dynamic">
                                                                </asp:RequiredFieldValidator>
                                                        </div>
                                                    </div>
                                                </div>
                                              <asp:UpdatePanel ID="up" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                    <ContentTemplate>
                                                <div class="row mx-0 pt-5" style="display: none;">
                                                    <div class="col-lg-4">
                                                        <div>
                                                            <div class="f-18 mediumFont">Select Level <span
                                                                    class="starIcon">*</span></div>
                                                        </div>
                                                    </div>
                                                    <div class="col-lg-5">
                                                        <div class="d-flex">
                                                            <div class="">
                                                               <asp:RadioButtonList runat="server" ID="rbLevel" RepeatDirection="Horizontal" RepeatLayout="Flow">
                                                    <asp:ListItem Value="Level 1">Level 1</asp:ListItem>
                                                    <%--<asp:ListItem Value="Level 2">Level 2</asp:ListItem>--%>
                                                   
                                                </asp:RadioButtonList>
                                                            </div>


                                                        </div>
                                                        <div class="errorMessage">
                                                           <%--<asp:RequiredFieldValidator ID="rvLevel" runat="server" ValidationGroup="UserValidationGroup"
                                                                  ControlToValidate="rbLevel" ErrorMessage="Please select level" SetFocusOnError="true"
                                                                  Display="Dynamic">
                                                                </asp:RequiredFieldValidator>--%>
                                                        </div>
                                                    </div>
                                                </div>
                                                        </ContentTemplate>
                                                    
                              <Triggers>
       
          <asp:AsyncPostBackTrigger ControlID="rbLanguage" EventName="SelectedIndexChanged" />
                    
      </Triggers>
                                                    </asp:UpdatePanel>
                                                <div class="row mx-0 pt-5">
                                                    <div class="col-lg-9 d-flex justify-content-end">
                                                        <div>
                                                            <asp:Button ID="btnSubmit" runat="server" Text="Let's Ride" CssClass="submitButton" ValidationGroup="UserValidationGroup"
                                OnClick="btnSubmit_Click" />
                                                            <%--<button class="submitButton"
                                                                onclick="location.href='question.html'">Let's
                                                                Ride</button>--%>
                                                        </div>
                                                    </div>
                                                </div>

                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                       <%-- <div class="pt-5">
                            <button id="loaderButton">CLick to load loader</button>
                        </div>--%>
                        <div class="loader" style="display:none">
                            <div id="loader-wrapper">
                                <div id="loader"></div>

                                <div class="loader-section section-left"></div>
                                <div class="loader-section section-right"></div>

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
            $("#loaderButton").click(function () {
                $(".loader").css("display", "block");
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
