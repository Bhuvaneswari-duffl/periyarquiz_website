<%@ Page Language="C#" AutoEventWireup="true" CodeFile="v2-index.aspx.cs" Inherits="index" %>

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
    <link rel="stylesheet" type="text/css" href="css/style.css" />

    <link rel="stylesheet" type="text/css" href="css/new.css" />
</head>

<body>
    <form id="form1" runat="server">

        <!-- Header  -->
        <nav class="navbar navbar-expand-lg px-4 header">
            <a class="navbar-brand" href="index.aspx">
                <img src="./images/logo.png" alt="Logo" />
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
                        <input type="button" class="btn btn-dark py-1 mr-1" onclick="window.location.href='v2-already-registered.aspx'" value="Yes">
                        <input type="button" class="btn btn-dark py-1" onclick="window.location.href='v2-instructions.aspx'" value="No">
                    </div>
                </div>
            </div>
        </div>

        <!-- Banner  -->
        <div id="home">
            <div>
                <div class="bannerImage bannerImage1">
                    <div class="bannerContent">
                        <div>
                            <div>
                                <h4 class="mb-0 semiBoldFont">
                                    Unlocking Knowledge at the  <br />
                                    speed of thought
                                </h4>
                                <div class="pt-4">
                                    <div class="d-flex justify-content-center">
                                        <a class="nav-link px-4 py-2  quizButton  text-uppercase takeQuiz-popup"
                                            >
                                            <span>Take Quiz</span>
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
            <!-- About  -->
            <div class="pb-5 padding0">
                <div class="row mx-0 align-items-center">
                    <div class="col-lg-3 pt-5">
                        <div>
                            <div class="text-uppercase">
                                <div class="topBorder mb-5"></div>
                                <h1 class="semiBoldFont">
                                    The Man.
                                </h1>
                                <h1 class="semiBoldFont">
                                    The History.
                                </h1>
                                <div class="bottomBorder mt-5"></div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-9 pt-5">
                        <div class="f-18">
                            <p>
                                Periyar Quizster is an online quiz experience that is all about rationalist thinking.
                                Based
                                on the ideologies of Thanthai Periyar whom the UNESCO has described as "the prophet of
                                the
                                new age, the Socrates of South East Asia, father of social reform movement and an arch
                                enemy
                                of ignorance, superstitions, meaningless customs and base manners", this quiz game is
                                fast
                                enough to play on the go and tricky enough to keep you guessing.
                            </p>
                            <p>
                                Set across various chapters of choice like his own history, thoughts & ideologies and
                                public
                                life to name a few, this online quiz will keep the player interested. An excellent
                                brainy
                                experience & a knowledgeable time pass, this quiz is not only for ardent lovers of
                                biographies but also the general mass with an extra edge towards quizzes.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- How It Works  -->
        <div id="howitworks">
            <div>
                <div class="row mx-0">
                    <div class="col-lg-6 px-0 position-relative pt-4">
                        <div class="p-4 greyBg">
                            <div class="pt-2">
                                <h4 class="mb-0 mediumFont">
                                    How it Works
                                </h4>
                                <div class="topBorder mt-3"></div>
                                <div class="pt-4 f-18">
                                    <p>
                                        This online quiz is based on the life history, thoughts and idealogies of
                                        Thanthai
                                        Periyar detailed in two wonderfully composed books – Periyar 1000 and Sinthanai
                                        Cholai.
                                    </p>
                                    <p>
                                       The quiz is available in two languages - English & Tamil and is based on
                                        Periyar 1000. 
                                    </p>
                                </div>
                            </div>

                        </div>
                        <div>
                            <div class="pl-4">
                                <div class="d-flex">
                                    <a class="nav-link px-4 py-2  d-flex align-items-center justify-content-center quizButton2 takeQuiz-popup"
                                        >
                                        <h4 class="mb-0 mediumFont">Take The Quiz</h4>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6 px-0 pt-4">
                        <div class="pr-0 p-2 lightblackBorder">
                            <div class="lightblackColor p-3">
                                <div class="pt-2">
                                    <div>
                                        <div class="d-flex align-items-center pb-3 bottomBorderWhite">
                                            <div>
                                                <img src="./images/hourglass.svg" alt="Timer" />
                                            </div>
                                            <div class="pl-3">
                                                <h5 class="mb-0 mediumFont whiteColor text-uppercase">
                                                    Timer
                                                </h5>
                                            </div>
                                        </div>
                                        <div class="pt-4 f-18 whiteColor">
                                            The total quiz time is 30 minutes and once you start the quiz , the timer
                                            starts
                                            to elapse.
                                        </div>
                                    </div>
                                </div>
                                <div class="pt-5">
                                    <div>
                                        <div class="d-flex align-items-center pb-3 bottomBorderWhite">
                                            <div>
                                                <img src="./images/analysis.svg" alt="Score" />
                                            </div>
                                            <div class="pl-3">
                                                <h5 class="mb-0 mediumFont whiteColor text-uppercase">
                                                    Score
                                                </h5>
                                            </div>
                                        </div>
                                        <div class="pt-4 f-18 whiteColor">
                                            After successful completion of the quiz, your score card will be displayed
                                            which
                                            will inform you on the percentage scored, no. of questions attended and the
                                            correct and wrong answers.
                                        </div>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- E - Books  -->
        <div id="ebooks" class="stripeBg">
            <div class="pt-5 pb-3">
                <div>
                    <div class="text-center">
                        <h4 class="mb-0 mediumFont text-uppercase">
                            REFERENCE E-BOOKS
                        </h4>
                    </div>
                    <div class="d-flex justify-content-center">
                        <div class="topBorder mt-2"></div>
                    </div>
                </div>
                <div class="pt-4 container-fluid">
                    <div class="row mx-0">
                        <div class="col-lg-10 pt-3">
                            <div>
                                <p class="f-18" >
                                    Periyar 1000 is available in two languages – Tamil and English
                                </p>
                                <div class="d-flex align-items-center">
                                    <div>
                                        <img src="./images/pdf.svg" alt="PDF" />
                                    </div>
                                    <div class="f-18 mediumFont pl-2">
                                        Download E-books here :
                                    </div>
                                    <div class="pl-2">
                                        <a href="./pdf/Level1_Periyar_1000_Tamil_1.pdf" target="_blank"
                                            class="pdfBooks">Tamil</a>
                                    </div>
                                    <div class="pl-2">
                                        <a href="./pdf/Level1_Periyar_1000_English_1.pdf" target="_blank"
                                            class="pdfBooks">English</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!-- <div class="col-lg-6 pt-3">
                            <div>
                                <p class="f-18">
                                    Sinthanai Cholai for Level 2, is available in Tamil
                                </p>
                                <div class="d-flex align-items-center">
                                    <div>
                                        <img src="./images/pdf.svg" alt="PDF" />
                                    </div>
                                    <div class="f-18 mediumFont pl-2">
                                        Download E-books here :
                                    </div>
                                    <div class="pl-2">
                                        <a href="./pdf/Level2Sinthanai_Cholai_Tamil.pdf" target="_blank"
                                            class="pdfBooks">Tamil</a>
                                    </div>

                                </div>
                            </div>
                        </div> -->
                    </div>
                </div>
            </div>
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
                <div class="py-4 container-fluid">
                    <div class="row mx-0">
                        <div class="col-lg-6 d-flex justify-content-end jusStart pt-2">
                            <div>
                                <div class="d-flex align-items-center">
                                    <div>
                                        <img src="./images/send.svg" alt="Mail" />
                                    </div>
                                    <div class="f-18  pl-2">
                                        <a href="mailto:periyarquister@pmu.edu"
                                            class="blackColor text-decoration-none">periyarquister@pmu.edu</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-6 pt-2">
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
        <!-- Footer  -->
        <footer class="blackBg py-2">
            <div class="container-fluid">
                <div class="d-flex justify-content-between">
                    <div class="whiteColor">
                        © <%=DateTime.Now.Year%> Periyar Quizster
                    </div>
                    <div>
                        <a href="https://duffldigital.com/" target="_blank"
                            class="text-decoration-none whiteColor mediumFont">Duffl Digital</a>
                    </div>
                </div>
            </div>
        </footer>

        <!-- Script  -->
        <script type="text/javascript" src="js/jquery.js"></script>
        <script type="text/javascript" src="js/bootstrap.js"></script>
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