<%@ Page Language="C#" AutoEventWireup="true" CodeFile="registrationform-school.aspx.cs" Inherits="registrationform" %>
<%@ Register src="includes/UCHeader.ascx" tagname="header" tagprefix="uc1" %>
<%@ Register src="includes/UCFooter.ascx" tagname="footer" tagprefix="uc2" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Primary Meta Tags -->
    <title>Registration | Periyar Quizster</title>
    <meta name="title" content="Registration | Periyar Quizster">
    <meta name="description" content="An online quiz experience based on the ideologies of Thanthai Periyar.">
    <link rel="icon" type="image/x-icon" href="./images/Favicon.png" />
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="https://pmu.edu/periyarquiz/registrationform.aspx">
    <meta property="og:title" content="Registration | Periyar Quizster">
    <meta property="og:description" content="An online quiz experience based on the ideologies of Thanthai Periyar.">
    <meta property="og:image" content="">

    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="https://pmu.edu/periyarquiz/registrationform.aspx">
    <meta property="twitter:title" content="Registration | Periyar Quizster">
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
        label {
            background-image : none !important;

        }
         .upload {
            background: transparent;
    border: 1px solid #707070;
    border-radius: 5px;
    padding: 5px 10px;
    width: 100%;
    height: 40px;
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
    </style>
</head>

<body>
    <form id="form1" runat="server">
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
                    <div class="row">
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
                                                    <div class="pb-2">
                                                        <a class="nav-link px-4 py-2  d-flex align-items-center justify-content-center alreadyRegistered"
                                                            href="already-registered.aspx">
                                                            <div class="mb-0 ">Already Registered ?</div>
                                                        </a>
                                                    </div>

                                                </div>
                                                <div>
                                                    <div>

                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">School Name<span class="starIcon">*</span></div>
                                                                   
                                                                </div>
                                                            
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <div>
                                                              
                                                                    <asp:TextBox ID="txtSchoolName" runat="server"
                                                                    autocomplete="off" CssClass="customInput" placeholder="School name">
                                                                </asp:TextBox>
                                                                </div>
                                                                <div class="errorMessage">
                                                                    <div class="errorMessage">
                                                                        <asp:RequiredFieldValidator
                                                                            ID="RequiredFieldValidator1" runat="server"
                                                                            ControlToValidate="txtSchoolName"
                                                                            ErrorMessage="Please enter school name"
                                                                            ValidationGroup="UserValidationGroup"
                                                                            Display="Dynamic" SetFocusOnError="true">
                                                                        </asp:RequiredFieldValidator>
                                                                        <asp:RegularExpressionValidator
                                                                            ID="RegularExpressionValidator2"
                                                                            Display="Dynamic" SetFocusOnError="true"
                                                                            runat="server"
                                                                            ValidationGroup="UserValidationGroup"
                                                                            ControlToValidate="txtSchoolName"
                                                                            ErrorMessage="Please enter a valid school name"
                                                                            ValidationExpression="^[a-zA-Z\s.]+$">
                                                                        </asp:RegularExpressionValidator>
                                                                    </div>
<!--                                                                     
                                                                    <span id="RvFirstName" style="display:none;">Please enter school name</span>
                                                                    <span id="RegularExpressionValidator1" style="display:none;">Please enter a valid school name</span> -->
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">City / Location<span class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <asp:TextBox ID="txtCity" runat="server"
                                                                    placeholder="Residing city" autocomplete="off"
                                                                    CssClass="customInput"></asp:TextBox>

                                                                <div class="errorMessage">
                                                                    <asp:RequiredFieldValidator
                                                                        ID="RequiredFieldValidator7"
                                                                        runat="server"
                                                                        ControlToValidate="txtCity"
                                                                        ErrorMessage="Please enter your city"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        Display="Dynamic"
                                                                        SetFocusOnError="true">
                                                                    </asp:RequiredFieldValidator>
                                                                    <asp:RegularExpressionValidator
                                                                        ID="RegularExpressionValidator31"
                                                                        Display="Dynamic" SetFocusOnError="true"
                                                                        runat="server"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        ControlToValidate="txtCity"
                                                                        ErrorMessage="Please enter a valid city name"
                                                                        ValidationExpression="^[a-zA-Z\s.]+$">
                                                                    </asp:RegularExpressionValidator>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Board<span class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <asp:TextBox ID="txtBoard" runat="server"
                                                                    placeholder="Board" autocomplete="off"
                                                                    CssClass="customInput"></asp:TextBox>

                                                                <div class="errorMessage">
                                                                    <asp:RequiredFieldValidator
                                                                        ID="RequiredFieldValidator11"
                                                                        runat="server"
                                                                        ControlToValidate="txtBoard"
                                                                        ErrorMessage="Please enter board"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        Display="Dynamic"
                                                                        SetFocusOnError="true">
                                                                    </asp:RequiredFieldValidator>
                                                                    <asp:RegularExpressionValidator
                                                                        ID="RegularExpressionValidator111"
                                                                        Display="Dynamic" SetFocusOnError="true"
                                                                        runat="server"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        ControlToValidate="txtBoard"
                                                                        ErrorMessage="Please enter a valid board name"
                                                                        ValidationExpression="^[a-zA-Z\s.]+$">
                                                                    </asp:RegularExpressionValidator>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Total no. of students<span class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <asp:TextBox ID="txtstudents" runat="server"
                                                                    placeholder="Total no. of students" autocomplete="off"
                                                                    CssClass="customInput"></asp:TextBox>

                                                                <div class="errorMessage">
                                                                    <asp:RequiredFieldValidator
                                                                        ID="RequiredFieldValidator12"
                                                                        runat="server"
                                                                        ControlToValidate="txtstudents"
                                                                        ErrorMessage="Please enter the total no. of students taking the test"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        Display="Dynamic"
                                                                        SetFocusOnError="true">
                                                                    </asp:RequiredFieldValidator>
                                                                    <asp:RegularExpressionValidator
                                                                        ID="RegularExpressionValidator112"
                                                                        Display="Dynamic" SetFocusOnError="true"
                                                                        runat="server"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        ControlToValidate="txtstudents"
                                                                        ErrorMessage="Please enter no. of students taking test"
                                                                        ValidationExpression="^[a-zA-Z\s.]+$">
                                                                    </asp:RegularExpressionValidator>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Principal / Headmaster Name<span class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <asp:TextBox ID="txthmname" runat="server"
                                                                    placeholder="Principal / Headmaster name" autocomplete="off"
                                                                    CssClass="customInput"></asp:TextBox>

                                                                <div class="errorMessage">
                                                                    <asp:RequiredFieldValidator
                                                                        ID="RequiredFieldValidator13"
                                                                        runat="server"
                                                                        ControlToValidate="txthmname"
                                                                        ErrorMessage="Please enter principal / headmaster name"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        Display="Dynamic"
                                                                        SetFocusOnError="true">
                                                                    </asp:RequiredFieldValidator>
                                                                    <asp:RegularExpressionValidator
                                                                        ID="RegularExpressionValidator114"
                                                                        Display="Dynamic" SetFocusOnError="true"
                                                                        runat="server"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        ControlToValidate="txthmname"
                                                                        ErrorMessage="Please enter a valid principal / headmaster name"
                                                                        ValidationExpression="^[a-zA-Z\s.]+$">
                                                                    </asp:RegularExpressionValidator>
                                                                </div>
                                                            </div>
                                                        </div>
                     
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Coordinator Name<span
                                                                            class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <div>
                                                                    <asp:TextBox ID="txtFirstName" runat="server"
                                                                        autocomplete="off" CssClass="customInput" placeholder="Full name">
                                                                    </asp:TextBox>

                                                                </div>
                                                                <div class="errorMessage">
                                                                    <asp:RequiredFieldValidator ID="RvFirstName"
                                                                        runat="server" ControlToValidate="txtFirstName"
                                                                        ErrorMessage="Please enter name"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        Display="Dynamic" SetFocusOnError="true">
                                                                    </asp:RequiredFieldValidator>
                                                                    <asp:RegularExpressionValidator
                                                                        ID="RegularExpressionValidator1"
                                                                        Display="Dynamic" SetFocusOnError="true"
                                                                        runat="server"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        ControlToValidate="txtFirstName"
                                                                        ErrorMessage="Please enter a valid name"
                                                                        ValidationExpression="^[a-zA-Z\s.]+$">
                                                                    </asp:RegularExpressionValidator>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <%-- <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Last Name<span
                                                                            class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                  
                                                        </div> --%>
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Email ID<span class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <asp:TextBox ID="txtEmail" runat="server"
                                                                            autocomplete="off" CssClass="customInput"
                                                                            placeholder="Email ID">
                                                                        </asp:TextBox>

                                                                        <div class="errorMessage">
                                                                            <asp:RequiredFieldValidator
                                                                                ID="RequiredFieldValidator3"
                                                                                runat="server"
                                                                                ValidationGroup="UserValidationGroup"
                                                                                ControlToValidate="txtEmail"
                                                                                ErrorMessage="Please enter your email "
                                                                                Display="Dynamic">
                                                                            </asp:RequiredFieldValidator>
                                                                            <asp:RegularExpressionValidator
                                                                                ID="RegularExpressionValidator11"
                                                                                Display="Dynamic" SetFocusOnError="true"
                                                                                runat="server"
                                                                                ValidationGroup="UserValidationGroup"
                                                                                ControlToValidate="txtEmail"
                                                                                ErrorMessage="Please enter a valid email address"
                                                                                ValidationExpression="^([a-zA-Z0-9_\-\.]+)@[a-z0-9-]+(\.[a-z0-9-]+)*(\.[a-z]{2,3})$">
                                                                            </asp:RegularExpressionValidator>
                                                                        </div>
                                                            </div>
                                                        </div>
                                                     
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Mobile No.<span
                                                                            class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <asp:TextBox ID="txtMobileNo" runat="server"
                                                                autocomplete="off" CssClass="customInput" MaxLength="10"
                                                                placeholder="Mobile number"></asp:TextBox>
                                                                <div class="errorMessage">
                                                                    <asp:RequiredFieldValidator
                                                                        ID="RequiredFieldValidator4"
                                                                        runat="server"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        ControlToValidate="txtMobileNo"
                                                                        ErrorMessage="Please enter mobile no"
                                                                        Display="Dynamic">
                                                                    </asp:RequiredFieldValidator>
                                                                    <asp:RegularExpressionValidator Id="RegularExpressionValidator4"
                                                Display="Dynamic" SetFocusOnError="true" RunAt="server"
                                                ValidationGroup="valLogin" ForeColor="Red"
                                                ControlToValidate="txtMobileNo"
                                                ErrorMessage="Please enter a valid mobile no"
                                                ValidationExpression="[0-9]{10,10}">
                                            </asp:RegularExpressionValidator>

                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Date of Examination<span
                                                                            class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <div>
                                                                    <asp:TextBox ID="txtDOB" runat="server"
                                                                        CssClass="customInput"
                                                                        placeholder="Date / Month / Year"></asp:TextBox>

                                                                </div>
                                                                <div class="errorMessage">
                                                                    <asp:RequiredFieldValidator
                                                                        ID="RequiredFieldValidator2" runat="server"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        ControlToValidate="txtDOB"
                                                                        ErrorMessage="Please select your Date of Birth"
                                                                        Display="Dynamic">
                                                                    </asp:RequiredFieldValidator>

                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Upload Student Data<span
                                                                            class="starIcon">*</span></div>
                                                                </div>
                                                            </div>



                                                            <div class="col-lg-5">
                                                            <div class="custom-file upload">
                                                                <asp:FileUpload ID="Flupload" runat="server" CssClass="custom-file-input" onchange="return fileValidation()"/>
                                                                <label for="logo" class="custom-file-label text-truncate">Choose file...</label>
                                                             </div>
                                                                <span class="error"> <asp:RequiredFieldValidator ID="RequiredFieldValidator15" runat="server" ErrorMessage="Please choose file" Display="Dynamic"
                                                                        ControlToValidate="Flupload"  ValidationGroup="val"></asp:RequiredFieldValidator>                    
                                                                <asp:RegularExpressionValidator id="Validator" runat="server" ErrorMessage="Please upload only Excel" Display="Dynamic" 
                                                                    ValidationExpression="([a-zA-Z0-9\s_\\.\-:])+(.xls|.xlsx|.XLS|.XLSX)$" ValidationGroup="val" ControlToValidate="Flupload" />
                                                                 <span id="ërr_file"></span>
                                                            </span>
                                                        </div>
                                                        </div>
                                                     
                                                        <%--<div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Standard<span class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <asp:DropDownList ID="ddlStandard" runat="server"
                                                                            CssClass="customSelect">
                                                                            <asp:ListItem>Select standard you are studying in</asp:ListItem>
                                                                            <asp:ListItem>6</asp:ListItem>
                                                                            <asp:ListItem>7</asp:ListItem>
                                                                            <asp:ListItem>8</asp:ListItem>
                                                                            <asp:ListItem>9</asp:ListItem>
                                                                            </asp:DropDownList>
                                                                <!-- <select class="customSelect">
                                                                    <option>Select</option>
                                                                    <option value="6th std">6th std</option>
                                                                    <option value="9th std">9th Std</option>
                                                                </select> -->
                                                                <div class="errorMessage">
                                                                    <asp:RequiredFieldValidator
                                                                                ID="RequiredFieldValidator16"
                                                                                runat="server"
                                                                                ControlToValidate="ddlStandard"
                                                                                InitialValue="Select Standard"
                                                                                ErrorMessage="Please select standard"
                                                                                ValidationGroup="UserValidationGroup"
                                                                                Display="Dynamic"
                                                                                SetFocusOnError="true">
                                                                            </asp:RequiredFieldValidator>
                                                                    <!-- <span style="display:none;">Please select standard</span> -->
                                                                </div>
                                                            </div>
                                                        </div>--%>
                                                      

                                                        
                                                        
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Pincode<span class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <asp:TextBox ID="txtZipcode" runat="server"
                                                                MaxLength="6" autocomplete="off"
                                                                placeholder="Pincode"
                                                                CssClass="customInput"></asp:TextBox>

                                                            <div class="errorMessage">
                                                                <asp:RequiredFieldValidator
                                                                    ID="RequiredFieldValidator9"
                                                                    runat="server"
                                                                    ControlToValidate="txtZipcode"
                                                                    ErrorMessage="Please enter your pincode"
                                                                    ValidationGroup="UserValidationGroup"
                                                                    Display="Dynamic"
                                                                    SetFocusOnError="true">
                                                                </asp:RequiredFieldValidator>

                                                            </div>
                                                            </div>
                                                        </div>
                                                        
                                                        <%-- <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Address<span
                                                                            class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <div>
                                                                    <asp:TextBox ID="txtAddrLine" CssClass="customInput"
                                                                        autocomplete="off" runat="server"
                                                                        placeholder="Address"></asp:TextBox>
                                                                    <div class="errorMessage">
                                                                        <asp:RequiredFieldValidator
                                                                            ID="RequiredFieldValidator5" runat="server"
                                                                            ValidationGroup="UserValidationGroup"
                                                                            ControlToValidate="txtAddrLine"
                                                                            ErrorMessage="Please enter your address"
                                                                            Display="Dynamic" Font-Size="Small">
                                                                        </asp:RequiredFieldValidator>

                                                                    </div>
                                                                </div>
                                                                <div class="d-flex pt-4">
                                                                    <div class="w50 p-r-10">
                                                                        <asp:DropDownList ID="ddlCountry" runat="server"
                                                                            CssClass="customSelect">
                                                                            <asp:ListItem>Select Country</asp:ListItem>
                                                                            <asp:ListItem>Afghanistan</asp:ListItem>
                                                                      
                                                                        </asp:DropDownList>

                                                                        <div class="errorMessage">
                                                                            <asp:RequiredFieldValidator
                                                                                ID="RequiredFieldValidator6"
                                                                                runat="server"
                                                                                ControlToValidate="ddlCountry"
                                                                                InitialValue="Select Country"
                                                                                ErrorMessage="Please select your country"
                                                                                ValidationGroup="UserValidationGroup"
                                                                                Display="Dynamic"
                                                                                SetFocusOnError="true">
                                                                            </asp:RequiredFieldValidator>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="d-flex pt-4">
                                                                    <div class="w50 p-r-10">
                                                                        <asp:TextBox ID="txtState" runat="server"
                                                                            placeholder="State" autocomplete="off"
                                                                            CssClass="customInput"></asp:TextBox>

                                                                        <div class="errorMessage">
                                                                            <asp:RequiredFieldValidator
                                                                                ID="RequiredFieldValidator8"
                                                                                runat="server"
                                                                                ControlToValidate="txtState"
                                                                                ErrorMessage="Please enter your state"
                                                                                ValidationGroup="UserValidationGroup"
                                                                                Display="Dynamic"
                                                                                SetFocusOnError="true">
                                                                            </asp:RequiredFieldValidator>

                                                                        </div>
                                                                    </div>
                                                                    <div class="w50">

                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div> --%>

                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">

                                                            </div>
                                                            <div class="col-lg-5 d-flex justify-content-center">
                                                                <div>
                                                                    <asp:HiddenField ID="hdncode" runat="server" />
                                                                    <strong>
                                                                        <asp:Label ID="mainCaptcha" runat="server"
                                                                            Font-Size="20px"></asp:Label>
                                                                    </strong>
                                                                    <button onclick="Captcha();return false;"
                                                                        class="capt"><img
                                                                            src="./images/refreshicon.png" /></button>
                                                                    <%-- <h3 class="paddingTop10" id="mainCaptcha"></h3> --%>
                                                                    <div style="padding-left:20px;">
                                                                        <div class="marginTop"></div>


                                                                    </div>

                                                                </div>

                                                            </div>
                                                        </div>
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Verification Code<span
                                                                            class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <div>
                                                                    <asp:TextBox ID="txtVerification" runat="server"
                                                                        autocomplete="off" CssClass="customInput">
                                                                    </asp:TextBox>

                                                                </div>
                                                                <div class="errorMessage">
                                                                    <asp:RequiredFieldValidator
                                                                        ID="RequiredFieldValidator10" runat="server"
                                                                        ControlToValidate="txtVerification"
                                                                        ErrorMessage="Please enter verification code"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        Display="Dynamic" SetFocusOnError="true">
                                                                    </asp:RequiredFieldValidator>

                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-9 d-flex" style="justify-content: center;">
                                                                <div>
                                                                    <asp:Button ID="btnSubmit" runat="server"
                                                                        CssClass="submitButton" Text="Submit"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        OnClick="btnSubmit_Click" />
                                                                    <%--<button class="submitButton" onclick="location.href='registered.html'">Submit</button>--%>
                                                                </div>
                                                            </div>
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
                                                                                class="tryAgain">Close</button>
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
                                    <div class="py-4">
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
             $(document).ready(function () {
                $(".takeQuiz-popup").click(function () {
                    $("#takequizPopup").css("display", "block");
                });
                $("#closePopup").click(function () {
                    $("#takequizPopup").css("display", "none");
                });
            });

            $('.custom-file-input').on('change', function() { 
   let fileName = $(this).val().split('\\').pop(); 
   $(this).next('.custom-file-label').addClass("selected").html(fileName); 
});

            function fileValidation() {
    var fileInput = document.getElementById("<%=Flupload.ClientID %>");
    var files = fileInput.files;
    var file = files[0];
    var size = parseFloat(files[0].size / 1024).toFixed(2);
    var r = (size / 1024).toFixed(2);
   
    if (r >= 1) {
        document.getElementById("ërr_file").innerText = "File size exceeds 1 MB";
        return false;
    }
    else {
        return false;
    }
   
} 
            
            function Captcha() {
                var alpha = new Array('A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z',
                    'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z',
                    '1', '2', '3', '4', '5', '6', '7', '8', '9');
                var i;
                for (i = 0; i < 6; i++) {
                    var a = alpha[Math.floor(Math.random() * alpha.length)];
                    var b = alpha[Math.floor(Math.random() * alpha.length)];
                    var c = alpha[Math.floor(Math.random() * alpha.length)];
                    var d = alpha[Math.floor(Math.random() * alpha.length)];
                    var e = alpha[Math.floor(Math.random() * alpha.length)];
                    var f = alpha[Math.floor(Math.random() * alpha.length)];
                    var g = alpha[Math.floor(Math.random() * alpha.length)];
                }
                var code = a + ' ' + b + ' ' + ' ' + c + ' ' + d + ' ' + e + ' ' + f + ' ' + g;
                document.getElementById("mainCaptcha").innerHTML = code
                document.getElementById("mainCaptcha").value = code
                $("#hdncode").val(code);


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
            function validateName(e) {
             var keyCode = e.keyCode || e.which;
            var emailReg = /^[a-zA-Z\s.]+$/;
            var isValid = emailReg.test(String.fromCharCode(keyCode));
            return isValid;
            }
            $(function () {
                Captcha();
                $('[id^=txtMobileNo]').keypress(validateNumber);
                $('[id^=txtZipcode]').keypress(validateNumber);
                $('[id^=txtFirstName]').keypress(validateName);
                 $('[id^=txtCity]').keypress(validateName);
                 $('[id^=txtSchoolName]').keypress(validateName);
                 $('[id^=txtLastName]').keypress(validateName);
                $('#btnSubmit').on('click', function (e) {
                    $("#btnSubmit").val("Submit");
                    return true;
                });
                $("#txtDOB").datepicker({
                    changeMonth: true,
                    changeYear: true,
                    yearRange: '1960:2020',
                    dateFormat: 'dd/mm/yy',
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