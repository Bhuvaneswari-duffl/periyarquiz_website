<%@ Page Language="C#" AutoEventWireup="true" CodeFile="v2-quiz.aspx.cs" Inherits="quiz" %>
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
        <script type="text/javascript">
    function confirmSubmit() {
        return confirm('Are you sure you wish to submit the quiz?');

    }
  
</script>
<style>
    .prevNextButton {
        width: auto;padding: 0px 6px;
    }
</style>
</head>

<body class="quizPage">
    <form id="form1" runat="server">

        <!-- Header  -->
        <uc1:header id="header" runat="server" />

        <!-- Main content  -->

        <div class="registerBgColor">
            <div class="container-fluid">
                <div class="row pb-3 justify-content-center wrap-reverse">
                    <div class="col-lg-8 pt-4">
                        <div>
                            <div class="registrationBox p-3">
                                <div class="row mx-0">
                                    <div class="col-lg-4 col-md-4 col-sm-12 col-xs-12 d-flex centerBottom">
                                        <div>
                                            <div class="f-18 whiteColor  text-uppercase">
                                               <asp:Label ID="lblLevels" runat="server" style="display: none;"></asp:Label>
                                                <!-- <span
                                                    class="px-3">|</span> -->
                                                <asp:Label ID="lblLanguage" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-4 col-md-4 col-sm-12 col-xs-12 d-flex justify-content-center centerBottom">
                                        <div>
                                            <div class="f-18 whiteColor mediumFont " style="text-transform: capitalize;">
                                                Enjoy your Quiz Ride !
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-4 col-md-4 col-sm-12 col-xs-12 d-flex justify-content-end centerBottom">
                                        <div>
                                            <div class="f-18 whiteColor  text-uppercase">
                                                Total Questions : <asp:Label ID="lblTotQuestion" runat="server">
                                                </asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="mt-4">
                                <!-- <div class="registrationFieldBox mb-5">

                                </div> -->
                                <div>
                                    <asp:Label ID="Label1" runat="server" Visible="False"></asp:Label>
                                    <asp:Label ID="Label2" runat="server" Visible="False"></asp:Label>
                                    <input type="hidden" id="lefttime" value="30:00" runat="server" />
                                    <input type="hidden" id="statusid" value="0" runat="server" />
                                    <input type="hidden" id="hdntakentime" runat="server" />
                                    <asp:Label ID="lblRegID" runat="server" Visible="False"></asp:Label>
                                    <input type="hidden" id="hdnRegID" runat="server" />
                                    <input type="hidden" id="hdnQuizNo" runat="server" />
                                    <div id="resultsContentWrapOne">
                                        <asp:Label ID="lblResult" runat="server" Visible="False"></asp:Label>
                                        <input type="hidden" class="current_page" />
                                        <input type="hidden" class="show_per_page" />
                                        <input type='hidden' class='total_no_pages' />
                                        <asp:Repeater ID="rprQuiz" runat="server">
                                            <ItemTemplate>
                                                <asp:HiddenField ID="hdnQuestionsID"
                                                    Value='<%# DataBinder.Eval(Container.DataItem,"Sno") %>'
                                                    runat="server" />
                                                <asp:HiddenField ID="hdnCorrectAns"
                                                    Value='<%# DataBinder.Eval(Container.DataItem,"Answer") %>'
                                                    runat="server" />
                                                <div class="registrationFieldBox mb-4">
                                                    <div class="line-content p-3 position-relative">
                                                        <div>
                                                            <div class="questionNumber"> <%#Container.ItemIndex +1 %>
                                                            </div>
                                                        </div>
                                                        <div class="pl-3 pb-3 registerBorderBottom mediumFont">
                                                            <asp:Label ID="lblQuestions" CssClass="quest" runat="server"
                                                                Text='<%# DataBinder.Eval(Container.DataItem,"Questions") %>'>
                                                            </asp:Label>
                                                        </div>
                                                        <div class="pt-3">
                                                            <div class="d-flex flex-wrap">
                                                                <div class="answerWidth">
                                                                    <asp:RadioButton CssClass="rdb" ID="rbOptions1"
                                                                        GroupName="options" runat="server"
                                                                        Text='<%# DataBinder.Eval(Container.DataItem,"OptionsA") %>' />
                                                                    <br />
                                                                    <asp:RadioButton CssClass="rdb" ID="rbOptions2"
                                                                        GroupName="options" runat="server"
                                                                        Text='<%# DataBinder.Eval(Container.DataItem,"OptionsB") %>' />
                                                                    <br />
                                                                    <asp:RadioButton CssClass="rdb" ID="rbOptions3"
                                                                        GroupName="options" runat="server"
                                                                        Text='<%# DataBinder.Eval(Container.DataItem,"OptionsC") %>' />
                                                                    <br />
                                                                    <asp:RadioButton CssClass="rdb" ID="rbOptions4"
                                                                        GroupName="options" runat="server"
                                                                        Text='<%# DataBinder.Eval(Container.DataItem,"OptionsD") %>' />
                                                                    <br />
                                                                </div>

                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </div>
                                    <div id="page_navigation"
                                        class="d-flex justify-content-between jusCenter align-items-center py-4 flex-wrap">

                                        <%--<div class="mr-3 margin0">
                                        <a href="#" class="prevNextButton">Prev</a>
                                    </div>
                                    <div>
                                        <ul id="pagin" class="mb-0"></ul>
                                    </div>
                                    <div class="ml-3 margin0">
                                        <a href="#" class="prevNextButton">Next</a>
                                    </div>--%>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-1 col-lg-2">
                        <div class="stickyMenu">
                            <div class="pt-4 text-center">
                                <div class="countdown-label mediumFont">
                                    <h5 class="mb-0">Time Left </h5>
                                </div>
                                <div id="showlefttime">
                                </div>
                                <div style="padding-top:25px">
                                    <div id="dvfinish" style="display:none">
                                        <asp:Button ID="btnFinish" runat="server" OnClientClick="javascript:return confirmSubmit();" Text="Submit & Proceed"
                                            OnClick="btnFinish_Click" CssClass="submitButton" />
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
        <script type="text/javascript" src="js/Pagination.js"></script>

        <script language="javascript">
            $(document).ready(function () {
                paginateit('#resultsContentWrapOne');
            });
            var str1 = new String();
            var lmin;
            var lsec;
            var leftmin = 30;
            var leftsec = 59;
            var i = 0;
            $(document).ready(function () {
                str1 = document.getElementById("lefttime").value;                
                if (parseInt(document.getElementById("statusid").value) > 0) {
                    leftmin = str1.substring(0, 2);
                    leftsec = str1.substring(3, 5)
                    getremainingtim();
                }
                else {

                }
            });
            var timleft;
            function getremainingtim() {

                if (parseInt(leftsec) > 0) {
                    leftsec = parseInt(leftsec) - 1;
                    document.getElementById("showlefttime").innerHTML = "00:" + String(leftmin).padStart(2, '0') + ":" + String(leftsec).padStart(2, '0') + "";
                    document.getElementById("hdntakentime").value = leftmin + ":" + leftsec;
                }
                else {
                    if (parseInt(leftsec) == 0) {

                        if (parseInt(leftmin) != 0)
                            leftmin = parseInt(leftmin) - 1;
                        if (parseInt(leftmin) == 0 && i == 1) {
                            alert("Sorry ! Your Time is Over");
                            document.getElementById("showlefttime").innerHTML = "Your Time is Over";
                            clearTimeout(timleft);
                        }
                        else {
                            leftsec = 59;
                            if (parseInt(leftmin) == 0)
                                i = 1;
                            document.getElementById("showlefttime").innerHTML = "00:" + String(leftmin).padStart(2, '0') + ":" + String(leftsec).padStart(2, '0') + "";
                            document.getElementById("hdntakentime").value = leftmin + ":" + leftsec;
                        }
                    }
                    //document.getElementById("showlefttime").innerHTML = "Your Left Time  is :" + leftmin + " Minutes ," + leftsec + " Seconds";
                }
                timleft = setTimeout("getremainingtim()", 1000);
            }
            function clearTimeout(timleft) {
                timleft = 0;
                var regID = document.getElementById("hdnRegID").value;
                var qzno = document.getElementById("hdnQuizNo").value;
                location.href = "quizscore.aspx?RegID=" + regID + "&QzNo=" + qzno + "";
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