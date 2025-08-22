<%@ Page Language="C#" AutoEventWireup="true" CodeFile="thoughtsonperiyar.aspx.cs" Inherits=" thoughtsonperiyar" %>
<%@ Register src="includes/UCFooter.ascx" tagname="footer" tagprefix="uc2" %>
<!DOCTYPE html>



<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Periyar Quizster</title>
    <meta name="title" content="Periyar Quizster"/>
    <meta name="description" content="An online quiz experience based on the ideologies of Thanthai Periyar"/>
    <link rel="icon" type="image/x-icon" href="./images/Favicon.png" />
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website"/>
    <meta property="og:url" content="https://pmu.edu/periyarquiz/"/>
    <meta property="og:title" content="Periyar Quizster"/>
    <meta property="og:description" content="An online quiz experience based on the ideologies of Thanthai Periyar"/>
    <meta property="og:image" content=""/>
    
    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image"/>
    <meta property="twitter:url" content="https://pmu.edu/periyarquiz/"/>
    <meta property="twitter:title" content="Periyar Quizster"/>
    <meta property="twitter:description" content="An online quiz experience based on the ideologies of Thanthai Periyar"/>
    <meta property="twitter:image" content=""/>
    <!-- Style Sheets  -->
    <link rel="stylesheet" type="text/css" href="css/bootstrap.css" />
    <link rel="stylesheet" type="text/css" href="css/jquery-ui.css" />
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <link rel="stylesheet" type="text/css" href="css/pie-chart.css" />

    <link rel="stylesheet" type="text/css" href="css/new.css" />


    <style>
        .error {
            color: red;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
       
 <!-- Header  -->
 <nav class="navbar navbar-expand-lg px-4 header">
    <a class="navbar-brand" href="index.aspx">
        <img src="./images/logo.png" alt="Logo" style="width:100px" />
    </a>
    <button class="navbar-toggler p-0 outlineNone" type="button" data-toggle="collapse"
        data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false"
        aria-label="Toggle navigation">
        <div class="toggleIcon">
            <div></div>
            <div></div>
            <div></div>
        </div>
    </button>

    <div class="collapse navbar-collapse justify-content-around" id="navbarSupportedContent">
        <ul class="navbar-nav  ml-auto">

            <li class="nav-item active px-2 menuBar">
                <a class="nav-link px-3 py-1  activeMenu  menuColor text-uppercase" href="index.aspx">
                    <span>Home</span>
                </a>
            </li>
            <li class="nav-item active px-2 menuBar">
                <a class="nav-link px-3 py-1  menuColor text-uppercase" href="index.aspx#howitworks">
                    <span>How it works</span>
                </a>
            </li>
            <li class="nav-item active px-2">
                <a class="nav-link px-3 py-1  menuColor text-uppercase takeQuiz-popup">
                    <span>Take the Quiz</span>
                </a>
            </li>
            <li class="nav-item active px-2 menuBar">
                <a class="nav-link px-3 py-1  menuColor text-uppercase" href="index.aspx#ebooks">
                    <span>E-Books</span>
                </a>
            </li>
            <li class="nav-item active px-2">
                <div class="d-flex">
                    <a class="nav-link px-2 py-1  menuColor" href="https://www.facebook.com/periyarquizster" target="blank">
                        <img src="./images/facebook-white.svg" alt="Facebook" />
                    </a>
                    <a class="nav-link px-2 py-1  menuColor" href="https://www.instagram.com/periyarquizster/" target="blank">
                        <img src="./images/instagram-white.svg" alt="Instagram" />
                    </a>
                    <a class="nav-link px-2 py-1  menuColor" href="https://wa.me/919442398287" target="blank">
                        <img src="./images/whatsapp-white.svg" alt="Whatsapp" />
                    </a>
                </div>
            </li>
        </ul>
    </div>
</nav>

<div id="takequizPopup" class="overlay-popup-bg">
    <div class="popup-new">
        <a class="close" id="closePopup">&times;</a>
        <div class="content font-weight-bold my-30">
            <h3>Already Registered?</h3>
            <div class="d-flex justify-content-center mt-3">
                <input type="button" class="btn btn-dark py-1 mr-1" onclick="window.location.href='already-registered.aspx'" value="Yes"/>
                <input type="button" class="btn btn-dark py-1" onclick="window.location.href='instructions.aspx'" value="No"/>
            </div>
        </div>
    </div>
</div>

    <!-- Main content  -->

    <div class="registerBgColor">
            <div class="container-fluid">
                <div class="row py-3 justify-content-center">
                    <div class="col-lg-9 pt-5">
                        <div>
                           

                            <div class="mt-5 mb-5 pb-5">
                                <div class="registrationFieldBox mb-5">
                                    <div>
                                       <div class="p-sm-5 py-3 stripeBg registrationBox1">
                                           <div class="text-center">
                                               <h2 class="mb-4 semiBold">Thank you! </h2>  
                                               <p class="col-xl-10 mx-auto">Share your thoughts about Periyar. </p>
                                           </div>

                                           <div class="col-xl-10 mx-auto">
                                            <div class="form-group">
                                                <asp:TextBox ID="txtfeedback"  class="form-control" runat="server" 
                                                    Height="231px" TextMode="MultiLine"></asp:TextBox>

                                                 <asp:RequiredFieldValidator ID="RequiredFieldValidator1" 
                                                     runat="server" ErrorMessage="Enter Your Feedback" 
                                                     ControlToValidate="txtfeedback" ForeColor="#CC3300"></asp:RequiredFieldValidator>

                                                <asp:RegularExpressionValidator  Display = "Dynamic" 
                                                    ControlToValidate = "txtfeedback" 
                                                    ID="RegularExpressionValidator3"
                                                    ValidationExpression = "^[\s\S]{10,}$" runat="server" 
                                                    ErrorMessage="Minimum 10 " ForeColor="#CC3300"></asp:RegularExpressionValidator>
                                            </div>
                                            <div class="col-lg-12 text-center">
                                               
                                                <asp:Button ID="smtbtn" runat="server" OnClick="smtbtn_Click"   value  ="Submit" class="btn btn-dark py-1" Text="Submit" />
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

    <!-- Script  -->
    <script type="text/javascript" src="js/jquery.js"></script>
    <script type="text/javascript" src="js/jquery-ui.js"></script>
    <script type="text/javascript" src="js/bootstrap.js"></script>
      
        <script type="text/javascript">
            $('input[name=]').con('keypress', function (event){
                var x = event.which || event.keycode;
                if (x > 65 && x <= 90)|| (x > 97 && x <= 122){
                    return true;
                }else
                {
                    return false;
                }
            });
            
        </script>
        



    <script>
         $(function () {
                $('.menuBar a').click(function () {
                    $('.menuBar a').removeClass('activeMenu');
                    $(this).addClass('activeMenu');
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

        pageSize = 5;

        var pageCount = $(".line-content").length / pageSize;

        for (var i = 0; i < pageCount; i++) {

            $("#pagin").append('<li><a href="#">' + (i + 1) + '</a></li> ');
        }
        $("#pagin li").first().find("a").addClass("current")
        showPage = function (page) {
            $(".line-content").hide();
            $(".line-content").each(function (n) {
                if (n >= pageSize * (page - 1) && n < pageSize * page)
                    $(this).show();
            });
        }

        showPage(1);

        $("#pagin li a").click(function () {
            $("#pagin li a").removeClass("current");
            $(this).addClass("current");
            showPage(parseInt($(this).text()))
        });
    </script>
    <script>
        var minutes = $('#set-time').val();

        var target_date = new Date().getTime() + ((minutes * 1800) * 1000); // set the countdown date
        var time_limit = ((minutes * 60) * 1000);
        //set actual timer
        

        var days, hours, minutes, seconds; // variables for time units

        var countdown = document.getElementById("tiles"); // get tag element

        getCountdown();

        setInterval(function () { getCountdown(); }, 1000);

        function getCountdown() {

            // find the amount of "seconds" between now and target
            var current_date = new Date().getTime();
            var seconds_left = (target_date - current_date) / 1000;

            if (seconds_left >= 0) {
                console.log(time_limit);
                if ((seconds_left * 1000) < (time_limit / 2)) {
                    $('#tiles').removeClass('color-full');
                    $('#tiles').addClass('color-half');

                }
                if ((seconds_left * 1000) < (time_limit / 4)) {
                    $('#tiles').removeClass('color-half');
                    $('#tiles').addClass('color-empty');
                }

                days = pad(parseInt(seconds_left / 86400));
                seconds_left = seconds_left % 86400;

                hours = pad(parseInt(seconds_left / 3600));
                seconds_left = seconds_left % 3600;

                minutes = pad(parseInt(seconds_left / 60));
                seconds = pad(parseInt(seconds_left % 60));

                // format countdown string + set tag value
                countdown.innerHTML = "<span>" + hours + "</span><span>" + minutes + "</span><span>" + seconds + "</span>";



            }



        }

        function pad(n) {
            return (n < 10 ? '0' : '') + n;
        }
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
