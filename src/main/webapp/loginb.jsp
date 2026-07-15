<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>로그인</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<!-- jQuery -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<!-- Cookie -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-cookie/1.4.1/jquery.cookie.min.js"></script>

<style>
body{
    background: linear-gradient(135deg,#667eea,#764ba2,#6dd5ed);
    background-size:400% 400%;
    animation:bgMove 12s ease infinite;
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family:'Segoe UI',sans-serif;
}

@keyframes bgMove{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

.login-box{
    width:100%;
    max-width:430px;
}

.card{
    border:none;
    border-radius:25px;
    background:rgba(255,255,255,.9);
    backdrop-filter:blur(10px);
    box-shadow:0 20px 45px rgba(0,0,0,.25);
    transition:.35s;
}

.card:hover{
    transform:translateY(-8px);
    box-shadow:0 30px 60px rgba(0,0,0,.3);
}

.logo{
    font-size:70px;
    color:#4f46e5;
    transition:.3s;
}

.logo:hover{
    transform:rotate(10deg) scale(1.1);
}

h2{
    font-weight:700;
}

.form-label{
    font-weight:600;
    color:#555;
}

.form-control{
    height:50px;
    border-radius:12px;
    border:2px solid #e5e7eb;
    transition:.3s;
}

.form-control:focus{
    border-color:#4f46e5;
    box-shadow:0 0 0 .2rem rgba(79,70,229,.2);
}

.form-check-input{
    cursor:pointer;
}

.form-check-label{
    cursor:pointer;
    font-weight:500;
}

.btn-primary{
    height:50px;
    border:none;
    border-radius:12px;
    font-size:18px;
    font-weight:600;
    background:linear-gradient(90deg,#4f46e5,#6366f1);
    transition:.3s;
}

.btn-primary:hover{
    transform:translateY(-3px);
    box-shadow:0 10px 25px rgba(79,70,229,.4);
}

.btn-outline-success{
    border-radius:12px;
    transition:.3s;
}

.btn-outline-success:hover{
    transform:translateY(-2px);
}

.footer{
    font-size:14px;
    color:#666;
}

hr{
    opacity:.15;
}
</style>

</head>
<body>

<div class="container">

    <div class="login-box">

        <div class="card">

            <div class="card-body p-5">

                <div class="text-center mb-4">

                    <div class="logo">
                        <i class="bi bi-person-circle text-primary"></i>
                    </div>

                    <h2 class="fw-bold text-primary">
                        로그인
                    </h2>

                    <p class="text-secondary">
                        아이디와 비밀번호를 입력하세요.
                    </p>

                </div>

                <form action="./member" method="post">
                <input type="hidden" name="param" value="loginAf"/>

                    <div class="mb-3">
                        <label class="form-label">
                            아이디
                        </label>

                        <input
                            type="text"
                            class="form-control"
                            id="id"
                            name="id"
                            placeholder="아이디 입력">
                    </div>

                    <div class="mb-3">

                        <label class="form-label">
                            비밀번호
                        </label>

                        <input
                            type="password"
                            class="form-control"
                            name="pw"
                            value="1234"
                            placeholder="비밀번호 입력">

                    </div>

                    <div class="form-check mb-4">

                        <input
                            class="form-check-input"
                            type="checkbox"
                            id="chk_save_id">

                        <label
                            class="form-check-label"
                            for="chk_save_id">

                            아이디 저장

                        </label>

                    </div>

                    <div class="d-grid">

                        <button
                            class="btn btn-primary"
                            type="submit">

                            <i class="bi bi-box-arrow-in-right"></i>
                            로그인

                        </button>

                    </div>

                </form>

                <hr>

                <div class="text-center footer">

                    아직 회원이 아니신가요?

                    <br><br>

                    <a href="member?param=regi"
                       class="btn btn-outline-success">

                        회원가입

                    </a>

                </div>

            </div>

        </div>

    </div>

</div>

<script>

// 쿠키에서 저장된 아이디 가져오기
let user_id = $.cookie("user_id");

if(user_id != null){

    $("#id").val(user_id);

    $("#chk_save_id").prop("checked",true);

}

// 체크박스 클릭
$("#chk_save_id").click(function(){

    if($(this).is(":checked")){

        if($("#id").val().trim()==""){

            alert("아이디를 입력하세요.");

            $(this).prop("checked",false);

            return;
        }

        $.cookie(
            "user_id",
            $("#id").val().trim(),
            {
                expires:7,
                path:"/"
            }
        );

    }else{

        $.removeCookie(
            "user_id",
            {
                path:"/"
            }
        );

    }

});

</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>