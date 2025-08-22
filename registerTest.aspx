<%@ Page Language="C#" AutoEventWireup="true" CodeFile="registerTest.aspx.cs" Inherits="registerTest" %>

<%@ Register src="includes/UCHeader.ascx" tagname="header" tagprefix="uc1" %>
<%@ Register src="includes/UCFooter.ascx" tagname="footer" tagprefix="uc2" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Primary Meta Tags -->
    <title>Registration | Periyar 1000</title>
    <meta name="title" content="Registration | Periyar 1000">
    <meta name="description" content="An online quiz experience based on the ideologies of Thanthai Periyar.">
    <link rel="icon" type="image/x-icon" href="./images/Favicon.png" />
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="https://periyarquiz.pmu.edu/registrationform.aspx">
    <meta property="og:title" content="Registration | Periyar 1000">
    <meta property="og:description" content="An online quiz experience based on the ideologies of Thanthai Periyar.">
    <meta property="og:image" content="https://periyarquiz.pmu.edu/images/metaimage.jpeg">

    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="https://periyarquiz.pmu.edu/registrationform.aspx">
    <meta property="twitter:title" content="Registration | Periyar 1000">
    <meta property="twitter:description"
        content="An online quiz experience based on the ideologies of Thanthai Periyar.">
    <meta property="twitter:image" content="">
    <!-- Style Sheets  -->
    <link rel="stylesheet" type="text/css" href="css/bootstrap.css" />
    <link rel="stylesheet" type="text/css" href="css/jquery-ui.css" />
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <link rel="stylesheet" type="text/css" href="css/new.css" />


    <style>
        .capt {
            background-color: white;
            border: 0px;
            cursor: pointer;
            /*width: 300px;
    height:100px;*/

        }

        /* #mainCaptcha{
    position: relative;
    left : 60px;
    top: 2px;
    
} */

        #refresh {
            position: relative;
            left: 230px;
            width: 30px;
            height: 30px;
            bottom: 45px;
            background-image: url(rpt.jpg);
        }

.dashedLines:after {
    content: "";
    border-top: 1px dashed #fff;
    width: 117vh;
    position: absolute;
    top: 28%;
    left: 120%;
}
    </style>
    <style>
   
        .otpbtn{
            background: transparent linear-gradient(260deg, #E61D1D 0%, #7B0202 100%) 0% 0% no-repeat padding-box;
             border-top-left-radius: 0px !important;
             border-bottom-left-radius: 0px !important;
             border-color: #E61D1D;
             color: #fff !important;
        }
        .btn:hover{
            color: #fff !important;
        }
        .custom-otpinput{
           border-top-right-radius: 0;
           border-bottom-right-radius: 0px;
           
        }
        .btn.otpbtn.disabled, .btn.otpbtn:disabled{
             opacity: 0.3;
        }
        /* .bannerImage2{
            background-image: url('images/pquiz-banner-1.jpg');
            padding-top: 25%;
            background-position: initial;
        } */


  
      </style>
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
            <form id="form1"  runat="server">
               <asp:ScriptManager ID="ScriptManager2" runat="server"></asp:ScriptManager>
               
                        <!-- Header  -->
                        <uc1:header id="header" runat="server" />

                        <!-- Banner  -->
                        <div id="home">
                            <div>
                                <div class="bannerImage  bannerImage2">
                                    <div class="bannerContent">
                                        <div>
                                            <div>
                                                <h2 class="mb-0 semiBoldFont text-uppercase">Registration
                                                </h2>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>
                            <!-- Main content  -->

                            <div class="registerBgColor">
                                <div class="container-fluid">
                                    <div class="row">
                                        <div class="col-lg-9 pt-4">
                                            <div>
                                                <div class="registrationBox p-3">
                                                    <div class="row mx-0">
                                                        <div class="col-lg-6 d-flex justify-content-start">
                                                            <div class="position-relative dashedLines">
                                                                <div class="d-flex justify-content-center">
                                                                    <div class="whiteRoundBorder transparentBorder">
                                                                        <div class="lightBlackRoundBorder mediumFont">
                                                                            1
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="pt-2 f-18 whiteColor  text-uppercase">
                                                                    Register
                                                                </div>
                                                            </div>
                                                        </div>
                                                       <!--  <div class="col-lg-4 d-flex justify-content-center">
                                                            <div class="position-relative ">
                                                                <div class="d-flex justify-content-center">
                                                                    <div class="whiteRoundBorder">
                                                                        <div class="whiteRoundBorder1 mediumFont">
                                                                            2
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="pt-2 f-18 whiteColor mediumFont text-uppercase">
                                                                    Register
                                                                </div>
                                                            </div>
                                                        </div> -->
                                                        <div class="col-lg-6 d-flex justify-content-end">
                                                            <div>
                                                                <div class="d-flex justify-content-center">
                                                                    <div class="whiteRoundBorder transparentBorder">
                                                                        <div class="lightBlackRoundBorder ">
                                                                            2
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
                                                                <div class="d-flex pb-1 justify-content-sm-between justify-content-center registerBorderBottom flex-wrap">
                                                                    <div>
                                                                        <div class="pt-4 pl-2">
                                                                            <h4 class="mediumFont " style="text-transform: capitalize;">Register with your
                                                                details
                                                                            </h4>
                                                                            <p>
                                                                                Please fill all the fields
                                                                            </p>
                                                                        </div>
                                                                    </div>
                                                                    <!-- <div class="pb-2">
                                                                        <a class="nav-link px-4 py-2  d-flex align-items-center justify-content-center alreadyRegistered"
                                                                            href="already-registered.aspx">
                                                                            <div class="mb-0 ">Already Registered ?</div>
                                                                        </a>
                                                                    </div> -->

                                                                </div>
                                                                <div>
                                                                    <div>
                                                                        <div id="div_form" runat="server">
                                                                            <asp:HiddenField ID="hdnyouare" runat="server" />
                                                                            


                                                                            

                                                                            
                                                                        </div>

                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        



                                                                        
                                                                        <div class="row mx-0 pt-4">
                                                                            <div class="col-lg-9 d-flex" style="justify-content: center;">
                                                                                <div>
                                                                                    <asp:Label ID="ttOTP" runat="server"></asp:Label>
                                                                                    <asp:HiddenField ID="hdnOTP" runat="server" />
                                                                                    <asp:Button ID="btnSubmit" runat="server"
                                                                                        CssClass="submitButton" Text="Submit"
                                                                                        OnClick="btnSubmit_Click" />
                                                                                    <%--<button class="submitButton" onclick="location.href='registered.html'">Submit</button>--%>
                                                                                </div>
                                                                            </div>
                                                                        </div>

                                                                        <%--<div class="row mx-0 pt-4">
                                                                                <div class="col-lg-4">
                                                                                </div>
                                                                                <div class="col-lg-5">
                                                                                        <asp:Button ID="btnValidate" runat="server" CssClass="submitButton" Text="Validate"
                                                                                            OnClick="btnValidate_Click" OnClientClick="if (validatePage()) { this.value='Please wait..';this.style.display='none';getElementById('bWait').style.display = ''; }" />
                                                                                        <input type="button" class="submitButton whiteColor semiBoldFont upperCase" id="bWait" value="Please wait..." disabled="disabled" style="display: none" />
                                                                                    </div>
                                                                            </div>
                                                                         </div>--%>

                                                                       <%-- <div id="" runat="server">--%>
<%--                                                                            <div class="row mx-0 pt-4" runat="server">
                                                                                <div class=" col-xl-4 col-lg-6 col-md-6 col-12">
                                                                                    <div>
                                                                                        <asp:Label ID="lblOTP" CssClass="mb-2 pl-3" Style="font-size: 12px; font-style: italic;" runat="server" Text=""></asp:Label>
                                                                                    </div>
                                                                                </div>                                                                               
                                                                             <%--  <div class=" col-lg-5 col-md-6 col-12">
                                                                                  <div class="d-flex">
                                                                                      <%--<asp:TextBox ID="txtEmailIdOTP" MaxLength="4" placeholder="Enter OTP" autocomplete="off" CssClass="custom-otpinput customInput" runat="server"></asp:TextBox>--%>
                                                                                <%--   <input type="text" class="customInput custom-otpinput customInput" >
                                                                                        <button class="btn  otpbtn" onclick="this.disabled = true;">Send</button>
                                                                                       <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                                                                        <ContentTemplate>
                                                                                            <asp:Button ID="Button1" runat="server" CssClass="btn otpbtn w-auto send-otp" Text="Get OTP" OnClick="btnOTP_Click" ClientIDMode="Static" />
                                                                                        </ContentTemplate>
                                                                                    </asp:UpdatePanel>
                                                                                       <asp:Button ID="lnkResendOTP" runat="server" CssClass="btn otpbtn w-auto" Text="Resend OTP" OnClick="lnkResendOTP_Click" />

                                                                                   </div>                                                                                                                                                                   <asp:Button ID="lnkResendOTP" CssClass="btn otpbtn w-auto" runat="server" OnClick="lnkResendOTP_Click" Text="Resend OTP" OnClientClick="Disablefor10Seconds();" ClientIDMode="Static"></asp:Button>
                                                                                   <div class="errorMessage">
                                                                                       <asp:RequiredFieldValidator
                                                                                           ID="RequiredFieldValidator8"
                                                                                           ForeColor="Red"
                                                                                           ControlToValidate="txtEmailIdOTP"
                                                                                           ValidationGroup="Val" runat="server"
                                                                                           ErrorMessage="Enter OTP">
                                                                                       </asp:RequiredFieldValidator>
                                                                                   </div>
                                                                               </div>
                                                                           </div>--%>
                                                                                
                                                                            </div>
                                                                            <div class="popup">
                                                                                <!-- Button trigger modal -->
                                                                                <!-- <button type="button" class="btn btn-primary" id="modalButton">                                                       
                                                                                       Launch demo modal
                                                                                       </button> -->
                                                                                <!-- Modal -->
                                                                                <div class="modal" id="exampleModalCenter" tabindex="-1"
                                                                                    role="dialog" runat="server"
                                                                                    aria-labelledby="exampleModalCenterTitle"
                                                                                    aria-hidden="true">
                                                                                    <div class="modal-dialog modal-dialog-centered"
                                                                                        role="document">
                                                                                        <div class="modal-content">
                                                                                            <div class="modal-header">
                                                                                                <h5 class="modal-title"
                                                                                                    id="exampleModalLongTitle">Message
                                                                                                </h5>

                                                                                            </div>
                                                                                            <div class="modal-body">
                                                                                                <asp:Label ID="lblMesg" runat="server">
                                                                                                </asp:Label>
                                                                                            </div>
                                                                                            <div class="modal-footer">
                                                                                                <button type="button" id="modalcloseButton"
                                                                                                    class="tryAgain">
                                                                                                    Close</button>
                                                                                            </div>
                                                                                        </div>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                       <%-- </div>--%>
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
                                                    <div class="stepsBox px-3">
                                                        <div>
                                                            <div class="d-flex justify-content-center">
                                                                <div class="simpleSteps mediumFont">
                                                                    Instructions
                                                                </div>
                                                            </div>
                                                            <div class="pt-3">
                                                                <ol class="pl-4">
                                                                    <li class="py-2 registerBorderBottom">Students are advised to make a note of the Register Number.
                                                                    </li>
                                                                    <li class="py-2 registerBorderBottom">Students must fill in their name, class, name of the school, house address and mobile phone number at the specific spot and the same has to be shaded properly and signed.
                                                                    </li>
                                                                    <li class="py-2 registerBorderBottom">
                                                        For objective type questions (choosing the right answer) 45 marks @ 1 mark for each question (the questions will be based on the Compilation of 1000 questions & answers about Thanthai Periyar and Vaikom).
                                                    </li>
                                                                    <li class="py-2 registerBorderBottom">
                                                        No marks will be deducted for incorrect answers.
                                                    </li>
                                                                    <li class="pt-2 pb-3">Only students who have registered will be allowed to attend the test.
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
                                                                        <h4 class="mediumFont">Admission
                                                                    <br />
                                                                            2024</h4>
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
 <%-- $("#ddlCountry").trigger("change");
   $("#<%=ddlCountry.ClientID %>").change(function () {
        alert((this).val());
        if ($(this).val() != "India") {
            ValidatorEnable(document.getElementById("<%=reguMobleno.ClientID %>"), false);
}
else {
    ValidatorEnable(document.getElementById("<%=reguMobleno.ClientID %>"), true);
}


    });--%>
    

  
</script>
                        <script>
                            const btn = document.querySelector('.otpbtn')
                            btn.addEventListener('click', e => {
                                var i = 60;
                                setInterval(() => {
                                    if (i > 0) {
                                        i = i - 1;
                                        btn.innerHTML = "wait(" + i + ")";
                                        // console.log('check')
                                        // console.log(i);
                                    }
                                }, 1000)
                                setTimeout(() => {
                                    btn.disabled = false;
                                    btn.innerHTML = 'send';
                                }, 60000)
                            });
                            function check() {
                            }
                        </script>




                <script>




                    //function validateEmail(email) {
                    //    var emailReg = /^([\w-\.]+@([\w-]+\.)+[\w-]{2,4})?$/;
                    //    if (!emailReg.test(email)) {
                    //        return false;
                    //    } else {
                    //        return true;
                    //    }

                    function validateNumber(event) {

                        var key = window.event ? event.keyCode : event.which;

                        if (event.keyCode == 8
                            || event.keyCode == 37 || event.keyCode == 39) {
                            return true;
                        }
                        else if (key < 48 || key > 57) {
                            return false;
                        }
                        else return true;
                    };

                </script>

                <script>
                    $("#ddlyouare").trigger("change");
                    $("#ddlyouare").change(function () {
                       

                        if ($(this).val() == "Student") {
                            $('#dvschoolname').show();
                            $('#dvddlStandard').show();
                            
                            document.getElementById("<%=hdnyouare.ClientID %>").value = "1";

                                }
                                if ($(this).val() == "Others") {
                                    $('#dvschoolname').hide();
                                    $('#dvddlStandard').hide();
                                    document.getElementById("<%=hdnyouare.ClientID %>").value = "0";
                                }

                                if ($(this).val() == "Select") {
                                    $('#dvschoolname').hide();
                                    $('#dvddlStandard').hide();
                                    document.getElementById("<%=hdnyouare.ClientID %>").value = "0";                                   
                                }
                            });
                </script>


                <script>
                    $(document).ready(function () {
                        $(".takeQuiz-popup").click(function () {
                            $("#takequizPopup").css("display", "block");
                        });
                        $("#closePopup").click(function () {
                            $("#takequizPopup").css("display", "none");
                        });
                    });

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

                    function validateName(e) {
                        var keyCode = e.keyCode || e.which;
                        var emailReg = /^[a-zA-Z\s.]+$/;
                        var isValid = emailReg.test(String.fromCharCode(keyCode));
                        return isValid;
                    }
                    $(function () {

                        $('[id^=txtMobileNo]').keypress(validateNumber);
                        $('[id^=txtZipcode]').keypress(validateNumber);
                        $('[id^=txtFirstName]').keypress(validateName);
                        $('[id^=txtCity]').keypress(validateName);
                        $('[id^=txtSchoolName]').keypress(validateName);
                        $('[id^=txtLastName]').keypress(validateName);
                        //$('#btnSubmit').on('click', function (e) {
                        //    $("#btnSubmit").val("Submit");
                        //    return true;
                        //});
                        $("#txtDOB").datepicker({
                            changeMonth: true,
                            changeYear: true,
                            yearRange: '1960:2015',
                            dateFormat: 'dd/mm/yy',
                            defaultDate: '01/01/1960',
                        });

                        var inputField = document.getElementById("txtDOB");
                        inputField.addEventListener("keydown", function (event) {
                            event.preventDefault();
                        });
                    });
                </script>
                        <script>
                            $("#modalButton").click(function () {
                                $(".modal").css("display", "block");
                                $(".modal").css("background-color", "rgba(0, 0, 0, 0.62)");
                            });
                            $("#modalcloseButton").click(function () {
                                $(".modal").css("display", "none");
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