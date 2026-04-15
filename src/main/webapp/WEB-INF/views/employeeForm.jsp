<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Registration</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .error-message { color: red; font-size: 12px; display: none; }
        .input-error { border-color: red; }
    </style>
</head>

<body>
<div class="card">
    <h1>Employee Registration</h1>

    <form id="registrationForm">

        <label>Name</label>
        <input type="text" id="name">

        <label>Email</label>
        <input type="email" id="email">

        <label>Contact Number</label>
        <input type="text" id="contactNumber">

        <label>Position</label>
        <input type="text" id="position">

        <button type="submit">Submit</button>
    </form>
</div>

<script>
document.getElementById("registrationForm").addEventListener("submit", function(e){
    e.preventDefault();

    const data = {
        name: document.getElementById("name").value,
        email: document.getElementById("email").value,
        contactNumber: document.getElementById("contactNumber").value,
        position: document.getElementById("position").value
    };

    fetch("${pageContext.request.contextPath}/api/employees", {
        method: "POST",
        headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${sessionScope.jwtToken}"
        },
        body: JSON.stringify(data)
    })
    .then(res => res.json())
    .then(result => {
        if(result.status === "success"){
            window.location.href = "${pageContext.request.contextPath}/register/summary?name=" + encodeURIComponent(data.name) + "&email=" + encodeURIComponent(data.email) + "&contactNumber=" + encodeURIComponent(data.contactNumber) + "&position=" + encodeURIComponent(data.position);
        } else {
            alert("Error! " + (result.message || ""));
        }
    })
    .catch(err => {
        console.error("Fetch error: ", err);
        alert("Network Error!");
    });
});
</script>

</body>
</html>