<%
sendUrl="http://schemas.microsoft.com/cdo/configuration/sendusing"
smtpUrl="http://schemas.microsoft.com/cdo/configuration/smtpserver"

str="<table cellspacing='0' cellpadding='25' style='font-family: Arial, sans-serif; text-align: center; background-color: #0A66C2; color: #fff; border-radius: 10px; box-shadow: 2px 2px 10px #000000;'><tr><td colspan='2'><h1>Query From Client</h1></td></tr><tr><td> Client Name: </td><td>"&  request.Form("Name") & "</td></tr>"

str= str & "<tr><td align=left> Mobile:</td><td align=left>"  & request.Form("Mobile")  & " </td></tr>"

str= str & "<tr><td align=left> Email: </td><td align=left>"  & request.Form("email")  & " </td></tr>"

str= str & "<tr><td align=left> Subject: </td><td align=left>"  & request.Form("Subject")  & " </td></tr>"

str= str & "<tr><td align=left> Message: </td><td align=left>"  & request.Form("message")  & " </td></tr></table>"





' Set the mail server configuration
Set objConfig=CreateObject("CDO.Configuration")
objConfig.Fields.Item(sendUrl)=2 ' cdoSendUsingPort
objConfig.Fields.Item(smtpUrl)="relay-hosting.secureserver.net"
objConfig.Fields.Update
Set objMail=CreateObject("CDO.Message")
Set objMail.Configuration=objConfig
objMail.From="query@portfolio.com"
objMail.To="gokultrs2020@gmail.com"
objMail.Bcc="gokulgokul26732@gmail.com"
objMail.Subject="Query from Client"
objMail.HTMLBODY=str
objMail.Send

response.Redirect("index.html?msg=Query Sent Successfully")
%>