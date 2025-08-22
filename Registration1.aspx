<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Registration1.aspx.cs" Inherits="Registration1" %>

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
        <%--<uc1:header id="header" runat="server" />--%>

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
                                                                    <div class="f-18 mediumFont">Name<span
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
                                                        <%--<div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Email ID<span class="starIcon"></span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <asp:TextBox ID="txtEmail" runat="server"
                                                                            autocomplete="off" CssClass="customInput"
                                                                            placeholder="Email ID">
                                                                        </asp:TextBox>

                                                                        <div class="errorMessage">
                                                                        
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
                                                        </div>--%>
                                                     
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Phone No.<span
                                                                            class="starIcon"></span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <asp:TextBox ID="txtMobileNo" runat="server"
                                                                    autocomplete="off" CssClass="customInput" MaxLength="10"
                                                                    placeholder="Mobile number"></asp:TextBox>
                                                                <div class="errorMessage">
                                                                     <asp:RequiredFieldValidator ID="RequiredFieldValidator3"
                                                                        runat="server" ControlToValidate="txtMobileNo"
                                                                        ErrorMessage="Please enter mobile number"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        Display="Dynamic" SetFocusOnError="true">
                                                                    </asp:RequiredFieldValidator>
                                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator4"
                                                                        Display="Dynamic" SetFocusOnError="true" runat="server"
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
                                                                    <div class="f-18 mediumFont">School Code<span
                                                                            class="starIcon"></span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <asp:TextBox ID="txtSchoolCode"  runat="server"
                                                                autocomplete="off" OnTextChanged="txtSchoolCode_TextChanged" AutoPostBack="true" CssClass="customInput" 
                                                                placeholder="School Code" MaxLength="10"></asp:TextBox>
                                                                <div class="errorMessage">
                                                                 <asp:RequiredFieldValidator ID="RequiredFieldValidator4"
                                                                        runat="server" ControlToValidate="txtSchoolCode"
                                                                        ErrorMessage="Please enter SchoolCode"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        Display="Dynamic" SetFocusOnError="true">
                                                                    </asp:RequiredFieldValidator>
                                                                    <%--<asp:RegularExpressionValidator ID="RegularExpressionValidator3"
                                                                        Display="Dynamic" SetFocusOnError="true" runat="server"
                                                                        ValidationGroup="valLogin" ForeColor="Red"
                                                                        ControlToValidate="txtSchoolCode"
                                                                        ErrorMessage="Please enter a valid SchoolCode"
                                                                        ValidationExpression="[0-9]{10,10}">
                                                                    </asp:RegularExpressionValidator>--%>
                                                                   

                                                                </div>
                                                            </div>
                                                        </div>



                                                        <%--<div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">
                                                                        Date of Birth<span
                                                                            class="starIcon">*</span>
                                                                    </div>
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
                                                        </div>--%>
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">School Name<span class="starIcon">*</span></div>
                                                                   
                                                                </div>
                                                            
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <div>
                                                              
                                                                    <asp:TextBox ID="txtSchoolName" runat="server"
                                                                    autocomplete="off" CssClass="customInput" placeholder="School name" ReadOnly="True"></asp:TextBox>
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
                                                      
                                                        <%--<div class="row mx-0 pt-4">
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
                                                        </div>--%>

                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">District<span
                                                                            class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <div>
                                                                    <asp:TextBox ID="txtDistrict" runat="server"
                                                                        autocomplete="off" CssClass="customInput" placeholder="District" ReadOnly="True"></asp:TextBox>

                                                                </div>
                                                                <div class="errorMessage">
                                                                    <asp:RequiredFieldValidator
                                                                        ID="RequiredFieldValidator5"
                                                                        runat="server"
                                                                        ControlToValidate="txtDistrict"
                                                                        ErrorMessage="Please enter your District"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        Display="Dynamic"
                                                                        SetFocusOnError="true">
                                                                    </asp:RequiredFieldValidator>

                                                                </div>


                                                            </div>
                                                            
                                                        </div>
                                                        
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
                                                                CssClass="customInput" ReadOnly="True"></asp:TextBox>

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
                                                          <div class="row mx-0 pt-4">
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
                                                                            <asp:ListItem>10</asp:ListItem>
                                                                            <asp:ListItem>11</asp:ListItem>
                                                                            <asp:ListItem>12</asp:ListItem>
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
                                                                                InitialValue="Select standard you are studying in"
                                                                                ErrorMessage="Please select standard"
                                                                                ValidationGroup="UserValidationGroup"
                                                                                Display="Dynamic"
                                                                                SetFocusOnError="true">
                                                                            </asp:RequiredFieldValidator>
                                                                    <!-- <span style="display:none;">Please select standard</span> -->
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="row mx-0 pt-4">
                                                            <div class="col-lg-4">
                                                                <div>
                                                                    <div class="f-18 mediumFont">Gender<span
                                                                            class="starIcon">*</span></div>
                                                                </div>
                                                            </div>
                                                            <div class="col-lg-5">
                                                                <div>
                                                                    <asp:TextBox ID="txtGender" runat="server"
                                                                        autocomplete="off" CssClass="customInput" placeholder="Gender">
                                                                    </asp:TextBox>

                                                                </div>
                                                                <div class="errorMessage">
                                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2"
                                                                        runat="server" ControlToValidate="txtGender"
                                                                        ErrorMessage="Please enter gender"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        Display="Dynamic" SetFocusOnError="true">
                                                                    </asp:RequiredFieldValidator>
                                                                    <%--<asp:RegularExpressionValidator
                                                                        ID="RegularExpressionValidator3"
                                                                        Display="Dynamic" SetFocusOnError="true"
                                                                        runat="server"
                                                                        ValidationGroup="UserValidationGroup"
                                                                        ControlToValidate="txtGender"
                                                                        ErrorMessage="Please enter a valid name"
                                                                        ValidationExpression="^[a-zA-Z\s.]+$">
                                                                    </asp:RegularExpressionValidator>--%>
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
                                                                            <asp:ListItem>Albania</asp:ListItem>
                                                                            <asp:ListItem>Algeria</asp:ListItem>
                                                                            <asp:ListItem>American Samoa</asp:ListItem>
                                                                            <asp:ListItem>Andorra</asp:ListItem>
                                                                            <asp:ListItem>Angola</asp:ListItem>
                                                                            <asp:ListItem>Anguilla</asp:ListItem>
                                                                            <asp:ListItem>Antigua and Barbuda
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Argentina</asp:ListItem>
                                                                            <asp:ListItem>Armenia</asp:ListItem>
                                                                            <asp:ListItem>Aruba</asp:ListItem>
                                                                            <asp:ListItem>Australia</asp:ListItem>
                                                                            <asp:ListItem>Austria</asp:ListItem>
                                                                            <asp:ListItem>Azerbaijan</asp:ListItem>
                                                                            <asp:ListItem>Bahamas</asp:ListItem>
                                                                            <asp:ListItem>Bahrain</asp:ListItem>
                                                                            <asp:ListItem>Bangladesh</asp:ListItem>
                                                                            <asp:ListItem>Barbados</asp:ListItem>
                                                                            <asp:ListItem>Belarus</asp:ListItem>
                                                                            <asp:ListItem>Belgium</asp:ListItem>
                                                                            <asp:ListItem>Belize</asp:ListItem>
                                                                            <asp:ListItem>Benin</asp:ListItem>
                                                                            <asp:ListItem>Bermuda</asp:ListItem>
                                                                            <asp:ListItem>Bhutan</asp:ListItem>
                                                                            <asp:ListItem>Bolivia</asp:ListItem>
                                                                            <asp:ListItem>Bosnia-Herzegovina
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Botswana</asp:ListItem>
                                                                            <asp:ListItem>Bouvet Island</asp:ListItem>
                                                                            <asp:ListItem>Brazil</asp:ListItem>
                                                                            <asp:ListItem>Brunei</asp:ListItem>
                                                                            <asp:ListItem>Bulgaria</asp:ListItem>
                                                                            <asp:ListItem>Burkina Faso</asp:ListItem>
                                                                            <asp:ListItem>Burundi</asp:ListItem>
                                                                            <asp:ListItem>Cambodia</asp:ListItem>
                                                                            <asp:ListItem>Cameroon</asp:ListItem>
                                                                            <asp:ListItem>Canada</asp:ListItem>
                                                                            <asp:ListItem>Cape Verde</asp:ListItem>
                                                                            <asp:ListItem>Cayman Islands</asp:ListItem>
                                                                            <asp:ListItem>Central African Republic
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Chad</asp:ListItem>
                                                                            <asp:ListItem>Chile</asp:ListItem>
                                                                            <asp:ListItem>China</asp:ListItem>
                                                                            <asp:ListItem>Christmas Island
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Cocos (Keeling) Islands
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Colombia</asp:ListItem>
                                                                            <asp:ListItem>Comoros</asp:ListItem>
                                                                            <asp:ListItem>Congo, Democratic Republic of
                                                                                the (Zaire)</asp:ListItem>
                                                                            <asp:ListItem>Congo, Republic of
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Cook Islands</asp:ListItem>
                                                                            <asp:ListItem>Costa Rica</asp:ListItem>
                                                                            <asp:ListItem>Croatia</asp:ListItem>
                                                                            <asp:ListItem>Cuba</asp:ListItem>
                                                                            <asp:ListItem>Cyprus</asp:ListItem>
                                                                            <asp:ListItem>Czech Republic</asp:ListItem>
                                                                            <asp:ListItem>Denmark</asp:ListItem>
                                                                            <asp:ListItem>Djibouti</asp:ListItem>
                                                                            <asp:ListItem>Dominica</asp:ListItem>
                                                                            <asp:ListItem>Dominican Republic
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Ecuador</asp:ListItem>
                                                                            <asp:ListItem>Egypt</asp:ListItem>
                                                                            <asp:ListItem>El Salvador</asp:ListItem>
                                                                            <asp:ListItem>Equatorial Guinea
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Eritrea</asp:ListItem>
                                                                            <asp:ListItem>Estonia</asp:ListItem>
                                                                            <asp:ListItem>Ethiopia</asp:ListItem>
                                                                            <asp:ListItem>Falkland Islands
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Faroe Islands</asp:ListItem>
                                                                            <asp:ListItem>Fiji</asp:ListItem>
                                                                            <asp:ListItem>Finland</asp:ListItem>
                                                                            <asp:ListItem>France</asp:ListItem>
                                                                            <asp:ListItem>French Guiana</asp:ListItem>
                                                                            <asp:ListItem>Gabon</asp:ListItem>
                                                                            <asp:ListItem>Gambia</asp:ListItem>
                                                                            <asp:ListItem>Georgia</asp:ListItem>
                                                                            <asp:ListItem>Germany</asp:ListItem>
                                                                            <asp:ListItem>Ghana</asp:ListItem>
                                                                            <asp:ListItem>Gibraltar</asp:ListItem>
                                                                            <asp:ListItem>Greece</asp:ListItem>
                                                                            <asp:ListItem>Greenland</asp:ListItem>
                                                                            <asp:ListItem>Grenada</asp:ListItem>
                                                                            <asp:ListItem>Guadeloupe (French)
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Guam (USA)</asp:ListItem>
                                                                            <asp:ListItem>Guatemala</asp:ListItem>
                                                                            <asp:ListItem>Guinea</asp:ListItem>
                                                                            <asp:ListItem>Guinea Bissau</asp:ListItem>
                                                                            <asp:ListItem>Guyana</asp:ListItem>
                                                                            <asp:ListItem>Haiti</asp:ListItem>
                                                                            <asp:ListItem>Holy See</asp:ListItem>
                                                                            <asp:ListItem>Honduras</asp:ListItem>
                                                                            <asp:ListItem>Hong Kong</asp:ListItem>
                                                                            <asp:ListItem>Hungary</asp:ListItem>
                                                                            <asp:ListItem>Iceland</asp:ListItem>
                                                                            <asp:ListItem>India</asp:ListItem>
                                                                            <asp:ListItem>Indonesia</asp:ListItem>
                                                                            <asp:ListItem>Iran</asp:ListItem>
                                                                            <asp:ListItem>Iraq</asp:ListItem>
                                                                            <asp:ListItem>Ireland</asp:ListItem>
                                                                            <asp:ListItem>Israel</asp:ListItem>
                                                                            <asp:ListItem>Italy</asp:ListItem>
                                                                            <asp:ListItem>Ivory Coast (Cote D`Ivoire)
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Jamaica</asp:ListItem>
                                                                            <asp:ListItem>Japan</asp:ListItem>
                                                                            <asp:ListItem>Jordan</asp:ListItem>
                                                                            <asp:ListItem>Kazakhstan</asp:ListItem>
                                                                            <asp:ListItem>Kenya</asp:ListItem>
                                                                            <asp:ListItem>Kiribati</asp:ListItem>
                                                                            <asp:ListItem>Kuwait</asp:ListItem>
                                                                            <asp:ListItem>Kyrgyzstan</asp:ListItem>
                                                                            <asp:ListItem>Laos</asp:ListItem>
                                                                            <asp:ListItem>Latvia</asp:ListItem>
                                                                            <asp:ListItem>Lebanon</asp:ListItem>
                                                                            <asp:ListItem>Lesotho</asp:ListItem>
                                                                            <asp:ListItem>Liberia</asp:ListItem>
                                                                            <asp:ListItem>Libya</asp:ListItem>
                                                                            <asp:ListItem>Liechtenstein</asp:ListItem>
                                                                            <asp:ListItem>Lithuania</asp:ListItem>
                                                                            <asp:ListItem>Luxembourg</asp:ListItem>
                                                                            <asp:ListItem>Macau</asp:ListItem>
                                                                            <asp:ListItem>Macedonia</asp:ListItem>
                                                                            <asp:ListItem>Madagascar</asp:ListItem>
                                                                            <asp:ListItem>Malawi</asp:ListItem>
                                                                            <asp:ListItem>Malaysia</asp:ListItem>
                                                                            <asp:ListItem>Maldives</asp:ListItem>
                                                                            <asp:ListItem>Mali</asp:ListItem>
                                                                            <asp:ListItem>Malta</asp:ListItem>
                                                                            <asp:ListItem>Marshall Islands
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Martinique (French)
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Mauritania</asp:ListItem>
                                                                            <asp:ListItem>Mauritius</asp:ListItem>
                                                                            <asp:ListItem>Mayotte</asp:ListItem>
                                                                            <asp:ListItem>Mexico</asp:ListItem>
                                                                            <asp:ListItem>Micronesia</asp:ListItem>
                                                                            <asp:ListItem>Moldova</asp:ListItem>
                                                                            <asp:ListItem>Monaco</asp:ListItem>
                                                                            <asp:ListItem>Mongolia</asp:ListItem>
                                                                            <asp:ListItem>Montenegro</asp:ListItem>
                                                                            <asp:ListItem>Montserrat</asp:ListItem>
                                                                            <asp:ListItem>Morocco</asp:ListItem>
                                                                            <asp:ListItem>Mozambique</asp:ListItem>
                                                                            <asp:ListItem>Myanmar</asp:ListItem>
                                                                            <asp:ListItem>Namibia</asp:ListItem>
                                                                            <asp:ListItem>Nauru</asp:ListItem>
                                                                            <asp:ListItem>Nepal</asp:ListItem>
                                                                            <asp:ListItem>Netherlands</asp:ListItem>
                                                                            <asp:ListItem>Netherlands Antilles
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>New Caledonia (French)
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>New Zealand</asp:ListItem>
                                                                            <asp:ListItem>Nicaragua</asp:ListItem>
                                                                            <asp:ListItem>Niger</asp:ListItem>
                                                                            <asp:ListItem>Nigeria</asp:ListItem>
                                                                            <asp:ListItem>Niue</asp:ListItem>
                                                                            <asp:ListItem>Norfolk Island</asp:ListItem>
                                                                            <asp:ListItem>North Korea</asp:ListItem>
                                                                            <asp:ListItem>Northern Mariana Islands
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Norway</asp:ListItem>
                                                                            <asp:ListItem>Oman</asp:ListItem>
                                                                            <asp:ListItem>Pakistan</asp:ListItem>
                                                                            <asp:ListItem>Palau</asp:ListItem>
                                                                            <asp:ListItem>Panama</asp:ListItem>
                                                                            <asp:ListItem>Papua New Guinea
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Paraguay</asp:ListItem>
                                                                            <asp:ListItem>Peru</asp:ListItem>
                                                                            <asp:ListItem>Philippines</asp:ListItem>
                                                                            <asp:ListItem>Pitcairn Island</asp:ListItem>
                                                                            <asp:ListItem>Poland</asp:ListItem>
                                                                            <asp:ListItem>Polynesia (French)
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Portugal</asp:ListItem>
                                                                            <asp:ListItem>Puerto Rico</asp:ListItem>
                                                                            <asp:ListItem>Qatar</asp:ListItem>
                                                                            <asp:ListItem>Reunion</asp:ListItem>
                                                                            <asp:ListItem>Romania</asp:ListItem>
                                                                            <asp:ListItem>Russia</asp:ListItem>
                                                                            <asp:ListItem>Rwanda</asp:ListItem>
                                                                            <asp:ListItem>Saint Helena</asp:ListItem>
                                                                            <asp:ListItem>Saint Kitts and Nevis
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Saint Lucia</asp:ListItem>
                                                                            <asp:ListItem>Saint Pierre and Miquelon
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Saint Vincent and Grenadines
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Samoa</asp:ListItem>
                                                                            <asp:ListItem>San Marino</asp:ListItem>
                                                                            <asp:ListItem>Sao Tome and Principe
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Saudi Arabia</asp:ListItem>
                                                                            <asp:ListItem>Senegal</asp:ListItem>
                                                                            <asp:ListItem>Serbia</asp:ListItem>
                                                                            <asp:ListItem>Seychelles</asp:ListItem>
                                                                            <asp:ListItem>Sierra Leone</asp:ListItem>
                                                                            <asp:ListItem>Singapore</asp:ListItem>
                                                                            <asp:ListItem>Slovakia</asp:ListItem>
                                                                            <asp:ListItem>Solomon Islands</asp:ListItem>
                                                                            <asp:ListItem>Somalia</asp:ListItem>
                                                                            <asp:ListItem>South Africa</asp:ListItem>
                                                                            <asp:ListItem>South Georgia and South
                                                                                Sandwich Islands</asp:ListItem>
                                                                            <asp:ListItem>South Korea</asp:ListItem>
                                                                            <asp:ListItem>South Sudan</asp:ListItem>
                                                                            <asp:ListItem>Spain</asp:ListItem>
                                                                            <asp:ListItem>Sri Lanka</asp:ListItem>
                                                                            <asp:ListItem>Sudan</asp:ListItem>
                                                                            <asp:ListItem>Suriname</asp:ListItem>
                                                                            <asp:ListItem>Svalbard and Jan Mayen Islands
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Swaziland</asp:ListItem>
                                                                            <asp:ListItem>Sweden</asp:ListItem>
                                                                            <asp:ListItem>Switzerland</asp:ListItem>
                                                                            <asp:ListItem>Syria</asp:ListItem>
                                                                            <asp:ListItem>Taiwan</asp:ListItem>
                                                                            <asp:ListItem>Tajikistan</asp:ListItem>
                                                                            <asp:ListItem>Tanzania</asp:ListItem>
                                                                            <asp:ListItem>Thailand</asp:ListItem>
                                                                            <asp:ListItem>Timor-Leste (East Timor)
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Togo</asp:ListItem>
                                                                            <asp:ListItem>Tokelau</asp:ListItem>
                                                                            <asp:ListItem>Tonga</asp:ListItem>
                                                                            <asp:ListItem>Trinidad and Tobago
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Tunisia</asp:ListItem>
                                                                            <asp:ListItem>Turkey</asp:ListItem>
                                                                            <asp:ListItem>Turkmenistan</asp:ListItem>
                                                                            <asp:ListItem>Turks and Caicos Islands
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Tuvalu</asp:ListItem>
                                                                            <asp:ListItem>Uganda</asp:ListItem>
                                                                            <asp:ListItem>Ukraine</asp:ListItem>
                                                                            <asp:ListItem>United Arab Emirates
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>United Kingdom</asp:ListItem>
                                                                            <asp:ListItem>United States</asp:ListItem>
                                                                            <asp:ListItem>Uruguay</asp:ListItem>
                                                                            <asp:ListItem>Uzbekistan</asp:ListItem>
                                                                            <asp:ListItem>Vanuatu</asp:ListItem>
                                                                            <asp:ListItem>Venezuela</asp:ListItem>
                                                                            <asp:ListItem>Vietnam</asp:ListItem>
                                                                            <asp:ListItem>Virgin Islands</asp:ListItem>
                                                                            <asp:ListItem>Wallis and Futuna Islands
                                                                            </asp:ListItem>
                                                                            <asp:ListItem>Yemen</asp:ListItem>
                                                                            <asp:ListItem>Zambia</asp:ListItem>
                                                                            <asp:ListItem>Zimbabwe</asp:ListItem>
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
                                                                        ValidationGroup="UserValidationGroup" OnClick="btnSubmit_Click"
                                                                        />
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
            <%--<uc2:footer id="footer" runat="server" />--%>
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

             
              if (key < 48 || key > 57) {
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
                $('[id^=txtSchoolCode]').keypress(validateNumber);
                $('[id^=txtZipcode]').keypress(validateNumber);
                $('[id^=txtFirstName]').keypress(validateName);
                $('[id^=txtGender]').keypress(validateName);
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
