using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Net;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
//using iTextSharp.text;
//using iTextSharp.text.pdf.draw;
//using iTextSharp.text.pdf;
//using iTextSharp.text.html.simpleparser;
//using iTextSharp.tool.xml;
using System.IO;
//using iTextSharp.tool.xml.pipeline.html;
//using iTextSharp.tool.xml.pipeline.css;
//using iTextSharp.tool.xml.parser;
//using iTextSharp.tool.xml.pipeline.end;
//using HiQPdf;
using iText.IO;
using iText.Kernel.Pdf;
using iText.Test;
using iText.Layout;
using iText.Layout.Element;
using iText.Layout.Properties;
using iText.Html2pdf;
using iText.Kernel.Geom;
//using IronPdf;
//using PdfSharp.Pdf;
//using TheArtOfDev.HtmlRenderer;


public partial class pdftohtmlconversion : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
       // Tesrt();

        //       Byte[] bytes;

        //// Boilerplate iTextSharp setup here
        //var cssText = File.ReadAllText(MapPath("/Certificate/css/style.css"));
        //var html = File.ReadAllText(MapPath("/Certificate/index.html"));
        //// Create a stream that we can write to, in this case a MemoryStream
        //using (var ms = new MemoryStream())
        //{
        //    // Create an iTextSharp Document which is an abstraction of a PDF but **NOT** a PDF
        //    using (var doc = new Document(new Rectangle(142f, 595f)))
        //    {

        //        doc.SetPageSize(PageSize.A4.Rotate());

        //        // Create a writer that's bound to our PDF abstraction and our stream
        //        using (var writer = PdfWriter.GetInstance(doc, ms))
        //        {

        //            // Open the document for writing
        //            doc.Open();
        //            // Read your html by database or file here and store it into finalHtml e.g. a string
        //            // XMLWorker also reads from a TextReader and not directly from a string




        //                using (var cssMemoryStream = new MemoryStream(System.Text.Encoding.UTF8.GetBytes(cssText)))
        //                {
        //                    using (var htmlMemoryStream = new MemoryStream(System.Text.Encoding.UTF8.GetBytes(html)))
        //                    {
        //                        XMLWorkerHelper.GetInstance().ParseXHtml(writer, doc, htmlMemoryStream, cssMemoryStream);
        //                    }
        //                }




        //            //using (var cssMemoryStream = new MemoryStream(System.Text.Encoding.UTF8.GetBytes(cssText)))
        //            //{
        //            //    using (var srHtml = new StringReader(finalHtml))
        //            //    {
        //            //        // Parse the HTML
        //            //        XMLWorkerHelper.GetInstance().ParseXHtml(writer, doc, srHtml);
        //            //    }
        //            //}

        //            doc.Close();
        //        }
        //    }

        //    // After all of the PDF "stuff" above is done and closed but **before** we
        //    // close the MemoryStream, grab all of the active bytes from the stream
        //    bytes = ms.ToArray();
        //}

        //// Clear the response
        //Response.Clear();
        //MemoryStream mstream = new MemoryStream(bytes);

        //// Define response content type
        //Response.ContentType = "application/pdf";

        //// Give the name of file of pdf and add in to header
        //Response.AddHeader("content-disposition", "attachment;filename=invoice.pdf");
        //Response.Buffer = true;
        //mstream.WriteTo(Response.OutputStream);
        //Response.End();
    }
    public void Tesrt()
    {
        string emailBody = PopulateEmailBody();
        ConverterProperties converterProperties = new ConverterProperties();       
        iText.Kernel.Pdf.PdfWriter pdfWriter = new iText.Kernel.Pdf.PdfWriter(Response.OutputStream);
        HtmlConverter.ConvertToPdf(emailBody, pdfWriter, converterProperties);       
        Response.ContentType = "application/pdf";
        Response.AddHeader("content-disposition", "attachment;filename=HTMLExport.pdf");
        Response.Cache.SetCacheability(HttpCacheability.NoCache);
        Response.Write(pdfWriter);
        Response.End();
    }
    public void generatePDF(String htmlFile)
    {
        try
        {
            string emailBody = PopulateEmailBody();
            //HTML String
            String htmlString = htmlFile;
            //Setting destination 
            FileStream fileOutputStream = new FileStream("G:\\PleskVhosts\\pmu.edu\\periyarquiz.pmu.edu\\HtmlToPDF29.pdf", FileMode.Open);
            //FileStream fileinputStream = new FileStream("F:\\Projects\\periyarquizsterhtml\\Certificate\\index.html", FileMode.Open);
            iText.Kernel.Pdf.PdfWriter pdfWriter = new iText.Kernel.Pdf.PdfWriter(fileOutputStream);
            ConverterProperties converterProperties = new ConverterProperties();
            iText.Kernel.Pdf.PdfDocument pdfDocument = new iText.Kernel.Pdf.PdfDocument(pdfWriter);

            //For setting the PAGE SIZE
            pdfDocument.SetDefaultPageSize(new iText.Kernel.Geom.PageSize(735, 1080));


            iText.Layout.Document document = HtmlConverter.ConvertToDocument(emailBody, pdfDocument, converterProperties);

            document.Close();

            //PdfDocument pdfDoc = new PdfDocument(new PdfWriter(fileOutputStream));
        }
        catch (Exception e)
        {

        }
    }


    //public static Byte[] PdfSharpConvert(String html)
    //{
        
    //    Byte[] res = null;
    //    using (MemoryStream ms = new MemoryStream())
    //    {
    //        var pdf =  TheArtOfDev.HtmlRenderer.PdfSharp.PdfGenerator.GeneratePdf(html, PdfSharp.PageSize.A4);

           
    //        pdf.Save(ms);
    //        res = ms.ToArray();
    //    }
    //    return res;
    //}
    protected void Download(object sender, EventArgs e)
    {
        // generatePDF("");
        Tesrt();
        //string emailBody = PopulateEmailBody();
        //Byte[] fileContent = PdfSharpConvert(emailBody);
        //string fileName = "New11.pdf";
        //string[] stringParts = fileName.Split(new char[] { '.' });
        //string strType = stringParts[1];
        //Response.Clear();
        //Response.ClearContent();
        //Response.ClearHeaders();
        //Response.AddHeader("content-disposition", "attachment; filename=" + fileName);
        ////Set the content type as file extension type
        //Response.ContentType = strType;
        ////Write the file content
        //this.Response.BinaryWrite(fileContent);
        //this.Response.End();

        // generatePDF("");
        //genrate();
        //genrate();
        //GeneratePdf("");
        // genrate();
        //using (StringWriter sw = new StringWriter())
        //{
        //    using (HtmlTextWriter hw = new HtmlTextWriter(sw))
        //    {
        //        using (StreamReader sr = new StreamReader(Server.MapPath("/Certificate/index.html")))
        //        {
        //            Document pdfDoc = new Document(PageSize.A4, 25, 25, 25, 25);
        //            HTMLWorker htmlparser = new HTMLWorker(pdfDoc);                 
        //            PdfWriter.GetInstance(pdfDoc, Response.OutputStream);
        //            pdfDoc.Open();
        //            htmlparser.Parse(sr);
        //            pdfDoc.Close();
        //            Response.ContentType = "application/pdf";
        //            Response.AddHeader("content-disposition", "attachment;filename=HTMLExport.pdf");
        //            Response.Cache.SetCacheability(HttpCacheability.NoCache);
        //            Response.Write(pdfDoc);
        //            Response.End();
        //        }
        //    }
        //}
    }
    //public void g()
    //{
    //    var Renderer = new IronPdf.HtmlToPdf();
    //    //var PDF = Renderer.RenderHtmlAsPdf(" <div style='padding: 10px 20px; background: transparent linear-gradient(268deg, #E61D1D 0%, #7B0202 100%) 0% 0% no-repeat padding-box;color: #ffff; font-size: 25px;letter - spacing: 2px; ' >Certificate of Appreciation</div> ");
    //    var uri = new Uri("http://periyarquiz.pmu.edu/Certificate/");
    //    var pdf = Renderer.RenderUrlAsPdf(uri);
    //    pdf.SaveAs(Path.Combine("F:\\Projects\\periyarquizsterhtml", "UrlToPdf.Pdf"));
    //}
    //public void GeneratePdf(String file)
    //{
    //    var html = File.ReadAllText(MapPath("/Certificate/index.html"));
    //    byte[] bytesArray = null;
    //    using (var ms = new MemoryStream())
    //    {
    //        using (var document = new Document())
    //        {
    //            using (PdfWriter writer = PdfWriter.GetInstance(document, ms))
    //            {
    //                document.Open();
    //                using (var strReader = new StringReader("<div style='background:transparent linear-gradient(268deg, #E61D1D 0%, #7B0202 100%) 0% 0% no-repeat padding-box'> Certificate of Appreciation </div>"))

    //                {
    //                    //Set factories
    //                    HtmlPipelineContext htmlContext = new HtmlPipelineContext(null);
    //                    htmlContext.SetTagFactory(iTextSharp.tool.xml.html.Tags.GetHtmlTagProcessorFactory());
    //                    //Set css
    //                    ICSSResolver cssResolver = XMLWorkerHelper.GetInstance().GetDefaultCssResolver(false);
    //                    cssResolver.AddCssFile(System.Web.HttpContext.Current.Server.MapPath("/Certificate/css/style.css"), true);
    //                    //Export
    //                    IPipeline pipeline = new CssResolverPipeline(cssResolver, new HtmlPipeline(htmlContext, new PdfWriterPipeline(document, writer)));
    //                    var worker = new XMLWorker(pipeline, true);
    //                    var xmlParse = new XMLParser(true, worker);
    //                    xmlParse.Parse(strReader);
    //                    xmlParse.Flush();
    //                }
    //                document.Close();
    //            }
    //        }
    //        bytesArray = ms.ToArray();
    //    }
    //    Response.Clear();
    //    MemoryStream mstream = new MemoryStream(bytesArray);

    //    // Define response content type
    //    Response.ContentType = "application/pdf";

    //    // Give the name of file of pdf and add in to header
    //    Response.AddHeader("content-disposition", "attachment;filename=invoicetest.pdf");
    //    Response.Buffer = true;
    //    mstream.WriteTo(Response.OutputStream);
    //    Response.End();
    //}
    public string PopulateEmailBody()
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("Certificate/index.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{name}", "Test25 ");
       
        return body;
    }

    public void genrate()
    {
        //Document pdfDoc = new Document(PageSize.A4, 25, 10, 25, 10);
        //PdfWriter pdfWriter = PdfWriter.GetInstance(pdfDoc, Response.OutputStream);
        //pdfDoc.Open();
        //Paragraph Text = new Paragraph("Hi , This is Test Content");
        //pdfDoc.Add(Text);
        //pdfWriter.CloseStream = false;
        //pdfDoc.Close();
        //Response.Buffer = true;
        //Response.ContentType = "application/pdf";
        //Response.Cache.SetCacheability(HttpCacheability.NoCache);
        //Response.End();

        // string pdfPath = Server.MapPath("~/HtmlToPDF.pdf");
        //WebClient client = new WebClient();
        // Byte[] buffer = client.DownloadData(pdfPath);
        // Response.ContentType = "application/pdf";
        // Response.AddHeader("content-length", buffer.Length.ToString());
        // Response.BinaryWrite(buffer);
        //string emailBody = PopulateEmailBody();
        // create the HTML to PDF converter
        //HtmlToPdf htmlToPdfConverter = new HtmlToPdf();
        //htmlToPdfConverter.BrowserWidth = 1200;
        //htmlToPdfConverter.Document.PageSize = HiQPdf.PdfPageSize.A4;
        //htmlToPdfConverter.Document.PageOrientation = HiQPdf.PdfPageOrientation.Landscape;
        //htmlToPdfConverter.Document.Margins = new PdfMargins(5);
        //byte[] pdfBuffer = null;
        ////string url = Server.MapPath("periyarquiz/Certificate/index.html");
        //pdfBuffer = htmlToPdfConverter.ConvertHtmlToMemory("<h1>test</h1>", "");
        //HttpContext.Current.Response.AddHeader("Content-Type", "application/pdf");
        ////HttpContext.Current.Response.AddHeader("Content-Disposition", String.Format("{0}; filename=certificate.pdf; size={1}",
        ////    true ? "inline" : "attachment", pdfBuffer.Length.ToString()));
        //// HttpContext.Current.Response.Write("<script> window.open('<Link to PDF on Server>', '_blank');</script>");
        //HttpContext.Current.Response.BinaryWrite(pdfBuffer);
        //HttpContext.Current.Response.End();
    }
}
