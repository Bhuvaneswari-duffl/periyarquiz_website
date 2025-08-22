<%@ Page Language="C#" AutoEventWireup="true" CodeFile="v2-instructions.aspx.cs" Inherits="instructions" %>
<%@ Register src="includes/v2UCHeader.ascx" tagname="header" tagprefix="uc1" %>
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
                                                <div class="whiteRoundBorder ">
                                                    <div class="whiteRoundBorder1 mediumFont">
                                                        1
                                                    </div>
                                                </div>
                                                
                                            </div>
                                            <div class="pt-2 f-18 whiteColor mediumFont  text-uppercase">
                                            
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
                                                <div class="whiteRoundBorde transparentBorderr">
                                                    <div class="lightBlackRoundBorder">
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
                                            <div class="d-sm-flex pb-1 justify-content-sm-between justify-content-center registerBorderBottom">
                                                <div>
                                                    <div class="py-sm-3 pt-3">
                                                        <h4 class="mediumFont mb-0 tab-1-cont f-600">Instructions
                                                        </h4>
                                                        <h4 class="mediumFont mb-0 tab-2-cont f-18 pt-2 f-600" style="display: none;">போட்டி நடைமுறைகள்</h4>
                                                       
                                                    </div>
                                                </div>
                                                <div class="language ml-sm-auto align-self-center">
                                                    <div class="selectLang">
                                                      <div class="switch"> <span class="en">English</span>
                                                        <input type="checkbox" id="normal" >
                                                        <label for="normal" class="normalLabel"></label>
                                                        <span class="am">தமிழில்</span> </div>
                                                    </div>
                                                </div>
                            

                                            </div>
                                            <div>
                                                <div>
                                                    <div class="row mx-0 py-3 instruction-section ">
                                                        <div class="tab-1-cont">
                                                            <ul>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    <span>
                                                                        All registrations should be completed with required details in the prescribed format and to be submitted
                                                to respective coordinators <b>latest by August 13, 2022</b>.
                                                                    </span>
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    The Answer Sheet will be in the form of a coding sheet. It contains circles to be shaded.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    The printed Coding sheet number will be your Register Number and it will be used for identity purposes
                                                also.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    Students are advised to make a note of the Register Number. The winner's register number will be
                                                announced in the final result.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    Students must fill in their name, class, name of the school, house address and mobile phone number at
                                                the specific spot and the same has to be shaded properly and signed.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    <span>
                                                                        The District code number given by the coordinator should be filled in column '2. District code' and
                                                shaded properly.
                                                                    </span>
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    <span>
                                                                        The printed code and number on the Question sheet (A, B, C, D, E, F, G, H, I, J) must be filled in the
                                                column '3. Question code' and shaded properly.
                                                                    </span>
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    The Question sheet will contain 45 questions. Four (4) answers will be given for each question (A, B, C
                                                                    and D). The correct answer must be chosen and the corresponding letter specified for it must be fully
                                                                    shaded. (A model sheet is attached)
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    For objective type questions (choosing the right answer) 45 marks @ 1 mark for each question (the
                                                questions will be based on the Compilation of 1000 questions &amp; answers about Thanthai Periyar);
                                                5 marks for written answers. The last question will be a descriptive one and it should be written in a
                                                separate white paper. The test will be conducted totally for 50 marks
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    No marks will be deducted for incorrect answers.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    Only students who have registered will be allowed to attend the test.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    <span>Results will be published on <b>10th Sep. 2022</b> through <a href="https://pmu.edu/periyarquiz/"> https://pmu.edu/periyarquiz</a> website.</span>
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    <span>Prize distribution will be on <b>17th Sep. 2022.</b> Three prizes will be given for each school.</span>
                                                                </li><li>
                                                                    <img src="images/bullet-icon.png">
                                                                    Top 3 winners in the District will be given cash awards. If there is more than one winner carrying equal
                                                marks in any category; prize money will be equally shared among winners.
                                                                </li>
                                                              
                                                                
                                                            </ul>
                                                        </div>
                                                        <div class="tab-2-cont" style="display: none;">
                                                            <ul>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    <span>அனைத்து பதிவுகளும் பரிந்துரைக்கப்பட்ட வடிவத்தில் தேவையான விவரங்களுடன்
                                                                        முடிக்கப்பட்டு, <b>ஆகஸ்ட் 13, 2022க்குள்</b> தொடர்புடைய ஒருங்கிணைப்பாளர்களிடம்
                                                                        சமர்ப்பிக்கப்பட வேண்டும்.</span>
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    ‘Coding Sheet’ வடிவமைப்பில் கொடுக்கப்பட்டிருக்கும் விடைத்தாள் நிழலிடப்பட வேண்டிய
                                                                    வட்டங்களைக் கொண்டதாக இருக்கும்.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    இதில் காணப்படும் பதிவு எண்ணே (Register No.) மாணவர்களுக்குரிய அடையாளப் பதிவு
                                                எண்ணாகும்.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    மாணவர்கள் அந்த எண்ணை தனியே குறித்து வைத்துக் கொள்ளவேண்டும். இந்தப் பதிவு எண்
                                                மூலம்தான் தேர்வு முடிவை அறிந்து கொள்ள முடியும்.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    மாணவர்கள் தங்கள் பெயர், வகுப்பு, பள்ளி, இல்ல முகவரி, கைப்பேசி எண் ஆகியவற்றை
                                                உரிய இடத்தில் நிரப்பி, நிழலிட்டு, கையொப்பம் இடவேண்டும்.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">ஒருங்கிணைப்பாளர் அறிவிக்கும் மாவட்ட குறியீட்டு எண்ணை ‘2.District Code’ என்ற
                                                                    இடத்தில் நிரப்பி, நிழலிட வேண்டும்.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    வினாத் தாளிலுள்ள குறியீடு (A, B, C, D, E, F, G, H, I, J ) மற்றும் குறியீட்டு எண்ணை (1, 2, 3)
                                                ‘3.Question Code’ என்ற இடத்தில் நிரப்பி, நிழலிட வேண்டும்.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    45 வினாக்களைக் கொண்ட வினாத் தாளில், ஒவ்வொரு வினாவிற்கும் 4 விடைகள் (A, B, C, D) கொடுக்கப்பட்டிருக்கும். சரியான விடையைத் தெரிவு செய்து, விடைத்தாளில் அதற்குரிய
                                                எழுத்தை முழுமையாக நிழலிட்டு நிரப்ப வேண்டும் (மாதிரி இணைக்கப்பட்டுள்ளது).
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    இறுதியாகக் கேட்கப்படும் வினாவிற்கு விளக்கமான விடை (எழுத்தில்) அளிக்க வேண்டும்.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    கொள்குறி வினாக்களுக்கு (தந்தை பெரியார் பற்றிய 1000 வினா - விடைகள்
                                                தொகுப்பிலிருந்து வினாக்கள் அமைந்திருக்கும்) தலா 1 மதிப்பெண் வீதம் 45 மதிப்பெண்கள்,
                                                எழுத்து வினாவிற்கு 5 மதிப்பெண்கள் மொத்தம் 50 மதிப்பெண்களுக்கு தேர்வு நடைபெறும்
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    தவறான விடைக்கு மதிப்பெண் குறைப்பு இல்லை. முன் பதிவு செய்த
                                                மாணவர்கள் மட்டுமே தேர்வு எழுத அனுமதிக்கப்படுவர்.
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                   <span>
                                                                    <b> செப்டம்பர் 10, 2022</b> அன்று முடிவுகள் <b><a href="https://pmu.edu/periyarquiz/"> 'https://pmu.edu/periyarquiz'</a></b> இணையதளத்தில்
                                                                    வெளியிடப்படும்.
                                                                   </span>
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                   <span>
                                                                    <b>செப்டம்பர் 17 </b> அன்று பரிசுகள் வழங்கப்படும். ஒவ்வொரு பள்ளிக்கும் மூன்று பரிசுகள்
                                                                    வழங்கப்படும்.
                                                                   </span>
                                                                </li>
                                                                <li>
                                                                    <img src="images/bullet-icon.png">
                                                                    மாவட்ட அளவில் முதல் 3 வெற்றியாளர்களுக்கு ரொக்கப் பரிசு வழங்கப்படும். எந்தப்
                                                பிரிவிலும் ஒன்றுக்கு மேற்பட்ட வெற்றியாளர்கள் இருந்தால், பரிசுத் தொகை அவர்களுக்கு
                                                சமமாகப் பகிர்ந்து அளிக்கப்படும்.
                                                                </li>
                                                              
                                                      
                                                            </ul>
                                                        </div>
                                                        <div class="text-center regi_btn">
                                                            <a href="v2-registrationform.aspx" class="alreadyRegistered">Register Now</a>
                                                        </div>
                                                        <!-- <div class="col-lg-4">
                                                            <div>
                                                                <div class="f-18 mediumFont">Registration Number <span
                                                                        class="starIcon">*</span></div>
                                                            </div>
                                                        </div>
                                                        <div class="col-lg-8">
                                                            <div class="d-flex flex-wrap">
                                                                <div class="w60">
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
                                                                <div class="ml-5">
                                                                    <div>
                                                                        <asp:Button ID="btnSubmit" runat="server"
                                                                        CssClass="submitButton" Text="Submit"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        OnClick="btnSubmit_Click" />
                                                                        <%--<button class="submitButton" onclick="location.href='choose-level.html'">Submit</button>--%>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div> -->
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
            $(function () {
                $("#datepicker").datepicker({
                    changeMonth: true,
                    changeYear: true,
                    yearRange: '1960:2020',
                    dateFormat: 'dd/mm/yy',
                });
            });

            $(function(){
                $('#normal').click(function() {
                    if($(this).is(':checked')) {
                        $('.tab-2-cont').show();
                        $('.tab-1-cont').hide();
                        $('.am').css('color', '#9A0012');
                        $('.en').css('color', '#000');
                    }
                    else {
                        $('.tab-2-cont').hide();
                        $('.tab-1-cont').show();
                        $('.en').css('color', '#9A0012');
                        $('.am').css('color', '#000');
                    }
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
