<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Error Occurred</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f8d7da; color: #721c24; padding: 50px; }
        .container { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0px 4px 6px rgba(0,0,0,0.1); }
        h1 { color: #dc3545; }
        pre { background: #eee; padding: 10px; border-radius: 5px; overflow-x: auto; }
    </style>
</head>
<body>
    <div class="container">
        <h1>An Error Occurred</h1>
        <p>We are sorry, but something went wrong while processing your request.</p>
        <p><strong>Message:</strong> ${errorMessage != null ? errorMessage : requestScope['jakarta.servlet.error.message']}</p>
        <h3>Exception Details:</h3>
        <pre><% 
            Exception e = (Exception) request.getAttribute("jakarta.servlet.error.exception");
            if (e != null) {
                e.printStackTrace(new java.io.PrintWriter(out));
            } else {
                out.print("No stack trace available. (Are you manually returning 'error' from a controller?)");
            }
        %></pre>
        <a href="${pageContext.request.contextPath}/">Go Back to Home</a>
    </div>
</body>
</html>
