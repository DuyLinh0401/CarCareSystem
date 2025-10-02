<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - CarCare</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body>
<section class="min-vh-100 d-flex align-items-center justify-content-center" style="background-color: #9A616D;">
  <div class="container">
    <div class="row justify-content-center">
      <div class="col-lg-8">
        <div class="card shadow" style="border-radius: 1rem; max-width: 900px; margin: auto; overflow: hidden;">
          <div class="row g-0">

            <!-- Bên trái: hình ảnh -->
            <div class="col-md-5 d-none d-md-block">
              <img src="https://mdbcdn.b-cdn.net/img/Photos/new-templates/bootstrap-login-form/img1.webp"
                   alt="register form"
                   class="img-fluid"
                   style="height: 100%; width: 100%; object-fit: cover; border-radius: 1rem 0 0 1rem;">
            </div>

            <!-- Bên phải: form -->
            <div class="col-md-7 d-flex align-items-center">
              <div class="card-body p-4 text-black">

                <form action="/CarCareSystem/RegisterController" method="post">

                  <div class="text-center mb-4">
                    <h3 class="fw-bold">Đăng ký</h3>
                    <p class="text-muted">Tạo tài khoản mới</p>
                  </div>

                  <!-- Full Name -->
                  <div class="form-floating mb-3">
                    <input type="text" class="form-control" id="fullName" name="fullName" placeholder="Full Name" required>
                    <label for="fullName">Full Name</label>
                  </div>

                  <!-- Username -->
                  <div class="form-floating mb-3">
                    <input type="text" class="form-control" id="username" name="username" placeholder="Username" required>
                    <label for="username">Username</label>
                  </div>

                  <!-- Password -->
                  <div class="form-floating mb-3">
                    <input type="password" class="form-control" id="password" name="password" placeholder="Password" required>
                    <label for="password">Password</label>
                  </div>

                  <!-- Confirm Password -->
                  <div class="form-floating mb-3">
                    <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" placeholder="Confirm Password" required>
                    <label for="confirmPassword">Confirm Password</label>
                  </div>

                  <!-- Email -->
                  <div class="form-floating mb-3">
                    <input type="email" class="form-control" id="email" name="email" placeholder="Email" required>
                    <label for="email">Email</label>
                  </div>

                  <!-- Phone + DOB (2 cột gọn hơn) -->
                  <div class="row">
                    <div class="col-md-6 mb-3">
                      <div class="form-floating">
                        <input type="text" class="form-control" id="phone" name="phone" placeholder="Phone" required>
                        <label for="phone">Phone</label>
                      </div>
                    </div>
                    <div class="col-md-6 mb-3">
                      <div class="form-floating">
                        <input type="date" class="form-control" id="dob" name="dob" placeholder="Date of Birth">
                        <label for="dob">Date of Birth</label>
                      </div>
                    </div>
                  </div>

                  <!-- Gender -->
                  <div class="form-floating mb-3">
                    <select class="form-select" id="male" name="male">
                      <option value="true">Male</option>
                      <option value="false">Female</option>
                    </select>
                    <label for="male">Gender</label>
                  </div>

                  <!-- Button -->
                  <div class="d-grid mb-4">
                    <button class="btn btn-dark btn-lg" type="submit">Register</button>
                  </div>

                  <p class="text-center mb-3">
                    Đã có tài khoản? <a href="login.jsp" style="color: #393f81;">Đăng nhập</a>
                  </p>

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
