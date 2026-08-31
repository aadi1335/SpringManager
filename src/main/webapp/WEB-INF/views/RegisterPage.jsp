<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SpringManager</title>
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="../css/RegisterPage.css" />
    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
    />
  </head>
  <body>
    <div class="register-container">
      <div class="register-card">
        <!-- Brand -->
        <a href="#" class="register-brand">
          <div class="brand-icon"><i class="fas fa-leaf"></i></div>
          <h1>Spring<span>Manager</span></h1>
        </a>

        <p class="register-subtitle">
          Create your account and start managing products like a pro.
        </p>

        <!-- Registration Form -->
        <form class="register-form" action="#" method="post">
          <div class="form-group">
            <label for="fullname">Full Name</label>
            <div class="input-group">
              <i class="fas fa-user"></i>
              <input
                type="text"
                id="fullname"
                placeholder="John Doe"
                required
              />
            </div>
          </div>

          <div class="form-group">
            <label for="email">Email</label>
            <div class="input-group">
              <i class="fas fa-envelope"></i>
              <input
                type="email"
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
                placeholder="Min 8 characters"
                required
              />
            </div>
          </div>

          <div class="form-group">
            <label for="confirm-password">Confirm Password</label>
            <div class="input-group">
              <i class="fas fa-check-circle"></i>
              <input
                type="password"
                id="confirm-password"
                placeholder="Re-enter password"
                required
              />
            </div>
          </div>

          <div class="form-terms">
            <input type="checkbox" id="terms" required />
            <label for="terms">
              I agree to the <a href="#">Terms of Service</a> and
              <a href="#">Privacy Policy</a>.
            </label>
          </div>

          <button type="submit" class="btn-register">
            <i class="fas fa-user-plus"></i> Create Account
          </button>
        </form>

        <div class="login-link">
          Already have an account? <a href="/login">Log in</a>
        </div>
      </div>
    </div>

    <script>
      document.addEventListener("DOMContentLoaded", () => {
        const registerForm = document.querySelector(".register-form");

        const nameInput = document.getElementById("fullname");
        const emailInput = document.getElementById("email");
        const passwordInput = document.getElementById("password");
        const confirmPasswordInput =
          document.getElementById("confirm-password");

        const termsInput = document.getElementById("terms");
        const registerButton = document.querySelector(".btn-register");

        registerForm.addEventListener("submit", async (event) => {
          event.preventDefault();

          const name = nameInput.value.trim();
          const email = emailInput.value.trim();
          const password = passwordInput.value;
          const confirmPassword = confirmPasswordInput.value;

          // Validate password length
          if (password.length < 8) {
            alert("Password must be at least 8 characters long.");
            return;
          }

          // Check password confirmation
          if (password !== confirmPassword) {
            alert("Passwords do not match.");
            return;
          }

          // Check terms
          if (!termsInput.checked) {
            alert("Please accept the Terms of Service and Privacy Policy.");
            return;
          }

          // Disable button while registering
          registerButton.disabled = true;

          registerButton.innerHTML =
            '<i class="fas fa-spinner fa-spin"></i> Creating Account...';

          try {
            const response = await fetch("/api/auth/register", {
              method: "POST",

              headers: {
                "Content-Type": "application/json",
              },

              body: JSON.stringify({
                name: name,
                email: email,
                password: password,
              }),
            });

            const data = await response.json();

            // Registration successful
            if (response.ok && data.success) {
              alert("Registration successful! Please log in.");

              // Redirect to login page
              window.location.href = "/login";

              return;
            }

            // Registration failed
            alert(data.message || "Registration failed. Please try again.");
          } catch (error) {
            console.error("Registration error:", error);

            alert("Unable to connect to the server. Please try again.");
          } finally {
            // Enable button again
            registerButton.disabled = false;

            registerButton.innerHTML =
              '<i class="fas fa-user-plus"></i> Create Account';
          }
        });
      });
    </script>
  </body>
</html>
