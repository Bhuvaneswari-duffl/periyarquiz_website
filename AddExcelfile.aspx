<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AddExcelfile.aspx.cs" Inherits="AddExcelfile" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <script type="text/javascript" src="http://code.jquery.com/jquery-1.8.2.js"></script>
     
</head>
<body>
    <form id="form1" runat="server">
    <asp:Label ID="lblSave" runat="server"></asp:Label>
     <asp:Label ID="LabelError" runat="server"></asp:Label>
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="errormsg" Display="None" ValidationGroup="val"/>	
    <div>
   
   <%-- <asp:RequiredFieldValidator ID="rvBankValidation" runat="server" ErrorMessage="Please select Bank" InitialValue="Select" Display="None" ControlToValidate="ddlBank"  ValidationGroup="val"></asp:RequiredFieldValidator>--%>
        </div>
        <div>
        File Upload: <asp:FileUpload ID="fuExcel" ClientIDMode="Static" runat="server" />
        <%-- <asp:RequiredFieldValidator ID="rvExcelValidation" runat="server" ErrorMessage="Please upload file"  Display="None" ControlToValidate="fuExcel"  ValidationGroup="val"></asp:RequiredFieldValidator>
          <asp:RegularExpressionValidator id="regexcel" text="*" errormessage="please upload only Excel files" ControlToValidate="fuExcel" ValidationExpression="^.*\.(xls|xlsx)$" runat="server" />--%>
        </div>
        <div>
        
          <asp:Button ID="btnSave" Text="Save" OnClientClick="this.disabled = true; this.value = 'Submit in progress...';" onclick="btnSave_Click" UseSubmitBehavior="false"   ClientIDMode="Static"  runat="server" />
      <%--  <asp:Button ID="btnSave" Text="Save"  ClientIDMode="Static" runat="server" onclick="btnSave_Click" />--%>
        <asp:Button ID="btnClear" Text="Clear" runat="server" onclick="btnClear_Click" />
        </div>
    </form>
</body>
</html>
