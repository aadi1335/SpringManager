<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SpringManager</title>
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="../css/LoginPage.css" />
    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
    />
  </head>
  <body>
    <div class="login-container">
      <div class="login-card">
        <!-- Brand -->
        <a href="#" class="login-brand">
          <div class="brand-icon"><i class="fas fa-leaf"></i></div>
          <h1>Spring<span>Manager</span></h1>
        </a>

        <p class="login-subtitle">
          Welcome back! Log in to manage your products.
        </p>

        <!-- Login Form -->
        <form class="login-form" action="#" method="post">
          <div class="form-group">
            <label for="email">Email or Username</label>
            <div class="input-group">
              <i class="fas fa-user"></i>
              <input
                type="text"
                id="email"
                placeholder="you@company.com"
                required
              />
            </div>
          </div>

          <div class="form-group">
            <label for="password">Password</label>
            <div class="input-group">
              <i class="fas fa-lock"></i>
              <input
                type="password"
                id="password"
                placeholder="password"
                required
              />
            </div>
          </div>

          <div class="form-options">
            <label class="remember">
              <input type="checkbox" checked /> Remember me
            </label>
            <a href="#">Forgot password?</a>
          </div>

          <button type="submit" class="btn-login">
            <i class="fas fa-sign-in-alt"></i> Log In
          </button>
        </form>

        <div class="signup-link">
          Don't have an account? <a href="#">Sign up</a>
        </div>

        <!-- Optional demo credentials hint (just for show) -->
        <div class="demo-hint">
          <i class="fas fa-info-circle"></i> Demo: admin@spring.io / password
        </div>
      </div>
    </div>

    <script>
      document.addEventListener("DOMContentLoaded", () => {
        const loginForm = document.querySelector(".login-form");
        const emailInput = document.getElementById("email");
        const passwordInput = document.getElementById("password");
        const loginButton = document.querySelector(".btn-login");

        loginForm.addEventListener("submit", async (event) => {
          // Prevent normal form submission
          event.preventDefault();

          const email = emailInput.value.trim();
          const password = passwordInput.value;

          // Client-side validation
          if (!email || !password) {
            alert("Please enter your email and password.");
            return;
          }

          // Disable button while request is running
          loginButton.disabled = true;
          loginButton.innerHTML =
            '<i class="fas fa-spinner fa-spin"></i> Logging in...';

          try {
            const response = await fetch("/api/auth/login", {
              method: "POST",

              headers: {
                "Content-Type": "application/json",
              },

              body: JSON.stringify({
                email: email,
                password: password,
              }),
            });

            const data = await response.json();

            // Login successful
            if (response.ok && data.success) {
              // Store logged-in user information
              sessionStorage.setItem("user", JSON.stringify(data.user));

              // Store authentication state
              sessionStorage.setItem("authenticated", "true");

              // Redirect after successful login
              
              if(data.user.role == "admin") {
                window.location.href = "/home";
              } else {
                window.location.href = "/user/buy-item";
              }
              return;
            }

            // Login failed
            alert(data.message || "Invalid email or password.");
          } catch (error) {
            console.error("Login error:", error);

            alert("Unable to connect to the server. Please try again.");
          } finally {
            // Re-enable button
            loginButton.disabled = false;

            loginButton.innerHTML = '<i class="fas fa-sign-in-alt"></i> Log In';
          }
        });
      });
    </script>
  </body>
</html>
