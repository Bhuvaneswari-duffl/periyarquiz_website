<%@ Page Language="C#" AutoEventWireup="true" CodeFile="results.aspx.cs" Inherits="result" %>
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
    <link rel="stylesheet" type="text/css" href="css/results.css">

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
    <form id="form1" runat="server">
        <uc1:header id="header" runat="server" />

        <div id="home">
                            <div>
                                <div class="bannerImage  bannerImage2">
                                    <div class="bannerContent">
                                        <div>
                                            <div>
                                                <h2 class="mb-0 semiBoldFont text-uppercase"> Results
                                                </h2>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>
                             
                  <!-- ------- -->
                    <div class="registerBgColor">
                                <div class="container-fluid">
                                    <div class="row"> 
                  <div class="col-sm-9 " style="margin-left: auto; margin-right: auto;">
                  <div class="registrationFieldBox mb-5 mt-5">
                    <div class="container-fluid pb-4">
                        <section class="results px-3 col-lg-5 col-md-8 col-sm-11 col-12 mx-auto">
    
                           
                            <div class="d-flex align-items-sm-start flex-sm-row flex-column  form-group align-items-center justify-content-center" id="finalregistration" runat="server">
                                <div style="min-width: 75%;">
                                    <label class="">Enter Registration Number:</label>
                                    <asp:TextBox ID="txtRegNo" runat="server" CssClass="form-control" autocomplete="off"
                                    placeholder=" "></asp:TextBox>
                                    
                              <!-- <input type="text" class="form-control" placeholder="Enter the registration number">
                              <span class="error" style="display: none;">
                          
                                Enter valid field
                              </span> -->
                              <span class="error">
                                <asp:Label ID="lblDisplay" runat="server" ForeColor="Red"></asp:Label>
                              </span>
                            <span class="error">
                              <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                ErrorMessage="Please enter Registration No." style="font-size:12px;color:Red"
                                ControlToValidate="txtRegNo"></asp:RequiredFieldValidator>
                            </span>
                
                            
                

                                </div> 
                                <asp:Button ID="btnLogin" runat="server" CssClass="btn-btn-default submit mt-sm-2 mt-3" Text="Submit"
                                OnClick="btnLogin_Click" />
                            
                              <!-- <a href="Javascript:void(0)" class="mt-sm-4 mt-2"><button type="submit" class="btn-btn-default submit mt-sm-2" id="submit">Submit</button></a> -->
                            </div>
                      
                        
                          
                        </section>
                        <section class="final-result px-3" id="finalresult" runat="server" style="display:none">
    
                            <div class="row justify-content-center mx-0">
                            <div class=" col-lg-5 col-sm-11 col-12 pr-0 pl-0 final-result-inner">
                              <div class="form-group">
                                <label for="inputname" class=" col-xl-3 col-lg-3 col-md-3 col-sm-3 col-3 pl-0 mb-0"> Name</label>
                                <div class=" col-xl-9 col-lg-9 col-md-9 col-sm-9 col-9 form-control">
                                <asp:Label ID="lblName" runat="server"></asp:Label>
                                </div>
                              </div>
                              <div class="horizontal-line"></div>
                              <div class="form-group">
                                <label for="regno" class=" col-xl-3 col-lg-3 col-md-3 col-sm-3 col-3 pl-0 mb-0"> Reg. No.</label>
                                <div class="col-xl-9 col-lg-9 col-md-9 col-sm-9 col-9 form-control name">
                                    <asp:Label ID="lblBarcode" runat="server"></asp:Label>
                                  </div>
                                <!-- <input type="text" class="  col-xl-9 col-lg-9 col-md-9 col-sm-9 col-9 form-control" value="12345678" readonly=""> -->
                              </div>
                              
                            </div>
                            
                          </div>
                              <div class="row justify-content-center">
                                <div class="col-md-4 col-sm-11 col-10 pr-0 pl-0 text-center" >
                                <figure class="congratz">
                                    <img src="images/congraz-img.png" alt="image" title="image">
                                </figure>
                                <h3 class="marks-scored">Marks Scored</h3>
                                <div class="outer-circle">
                                <div class="score text-center">
                                  <h2><asp:Label ID="lblMarks2" runat="server"></asp:Label></h2>
                                </div>
                                </div>
                               
                              
                                 </div>
                              </div>
                            
                          </section>
                      
                    </div>
                </div>
            </div>

   <div class="col-lg-3 pt-4">
                                            <div class="stickyMenu">
                                               
                                                    <div class="py-4">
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
                                                    </div>
                                            



 </div>
                </div>
            </div>

                 
        
        <!-- Footer  -->
        <footer class="blackBg py-2">
            <div class="container-fluid">
                <div class="d-flex justify-content-between">
                    <div class="whiteColor">
                        © <script type="text/javascript">
                            var today = new Date()
                            var year = today.getFullYear()
                            document.write(year)
                        </script> Periyar Quizster
                    </div>
                    <div>
                        <a href="https://duffldigital.com/" target="_blank"
                            class="text-decoration-none whiteColor ">Duffl Digital</a>
                    </div>
                </div>
            </div>
        </footer>

       </div>
       </form>

       <script src="../js/jquery.js"></script>

       <script>
        $("#submit").click(function(e){
            e.preventDefault();
            $('#final-result').show();
        })
       </script>

</body>
</html>