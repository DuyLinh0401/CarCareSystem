<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body>
<section class="vh-100" style="background-color: #9A616D;">
  <div class="container py-5 h-100">
    <div class="row d-flex justify-content-center align-items-center h-100">
      <div class="col col-xl-10">
        <div class="card" style="border-radius: 1rem;">
          <div class="row g-0">
            <div class="col-md-6 col-lg-5 d-none d-md-block">
              <img src="https://mdbcdn.b-cdn.net/img/Photos/new-templates/bootstrap-login-form/img1.webp"
                   alt="login form" class="img-fluid" style="border-radius: 1rem 0 0 1rem;" />
            </div>
            <div class="col-md-6 col-lg-7 d-flex align-items-center">
              <div class="card-body p-4 p-lg-5 text-black">

                <!-- Form gửi về loginController -->
                <form action="${pageContext.request.contextPath}/loginController" method="post">

                  <div class="d-flex align-items-center mb-3 pb-1">
                    <span class="h1 fw-bold mb-0">Hệ thống</span>
                  </div>

                  <h5 class="fw-normal mb-3 pb-3">Đăng nhập vào tài khoản</h5>
                  
                  <!-- Username -->
                  <div class="form-outline mb-4">
                    <input type="text" name="username" id="username" class="form-control form-control-lg" required />
                    <label class="form-label" for="username">Username</label>
                  </div>

                  <!-- Password -->
                  <div class="form-outline mb-4">
                    <input type="password" name="password" id="password" class="form-control form-control-lg" required />
                    <label class="form-label" for="password">Password</label>
                  </div>

                  <!-- Thông báo lỗi -->
                  <c:if test="${not empty error}">
                    <div class="alert alert-danger">${error}</div>
                  </c:if>

                  <!-- Button -->
                  <div class="pt-1 mb-4">
                    <button class="btn btn-dark btn-lg btn-block" type="submit">Login</button>
                  </div>

                  <a class="small text-muted" href="forgotPassword.jsp">Quên mật khẩu?</a>
                  <p class="mb-5 pb-lg-2" style="color: #393f81;">
                      Chưa có tài khoản? 
                      <a href="register.jsp" style="color: #393f81;">Đăng ký</a>
                  </p>
                  <a href="#!" class="small text-muted">Điều khoản sử dụng</a>
                  <a href="#!" class="small text-muted">Chính sách bảo mật</a>
                </form>

              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>
</body>
</html>
