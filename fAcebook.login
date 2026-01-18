<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Facebook Login Demo</title>

<style>
body{
    background:#f0f2f5;
    font-family:Arial, Helvetica, sans-serif;
}
.login-box{
    width:360px;
    margin:100px auto;
    background:#fff;
    padding:25px;
    border-radius:8px;
    box-shadow:0 2px 10px rgba(0,0,0,0.2);
    text-align:center;
}
h1{
    color:#1877f2;
    font-size:36px;
    margin-bottom:20px;
}
input{
    width:100%;
    padding:12px;
    margin:8px 0;
    border:1px solid #ddd;
    border-radius:6px;
    font-size:14px;
}
.pass-box{
    position:relative;
}
.show-btn{
    position:absolute;
    right:10px;
    top:18px;
    cursor:pointer;
    font-size:12px;
    color:#1877f2;
}
.login-btn{
    width:100%;
    padding:12px;
    background:#1877f2;
    border:none;
    color:#fff;
    font-size:18px;
    border-radius:6px;
    cursor:pointer;
}
hr{
    margin:20px 0;
}
.create-btn{
    background:#42b72a;
    color:#fff;
    border:none;
    padding:12px;
    width:70%;
    border-radius:6px;
    font-size:16px;
    cursor:pointer;
}
.status{
    font-size:12px;
    color:green;
    margin-top:8px;
}
</style>
</head>

<body>

<div class="login-box">
    <h1>facebook</h1>

    <input type="text" placeholder="Email or phone number">

    <div class="pass-box">
        <input 
            type="password" 
            id="password"
            placeholder="Password"
            oninput="savePassword()"
        >
        <span class="show-btn" onclick="togglePass()">Show</span>
    </div>

    <button class="login-btn" onclick="demoLogin()">Log In</button>

    <div class="status" id="status"></div>

    <hr>

    <button class="create-btn">Create New Account</button>
</div>

<script>
// Load saved password
let saved = localStorage.getItem("fb_demo_password");
if(saved){
    document.getElementById("password").value = saved;
    document.getElementById("status").innerText = "Saved password loaded ✔";
}

// Auto save password
function savePassword(){
    let pass = document.getElementById("password").value;
    localStorage.setItem("fb_demo_password", pass);
    document.getElementById("status").innerText = "Password auto saved ✔";
}

// Show / Hide password
function togglePass(){
    let passInput = document.getElementById("password");
    let btn = document.querySelector(".show-btn");

    if(passInput.type === "password"){
        passInput.type = "text";
        btn.innerText = "Hide";
    }else{
        passInput.type = "password";
        btn.innerText = "Show";
    }
}

// Demo login
function demoLogin(){
    alert("Demo Facebook Login 🙂\nData কোথাও পাঠানো হয় না");
}
</script>

</body>
</html>
