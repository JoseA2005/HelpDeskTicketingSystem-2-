
using System.Security.Claims;
using HelpDesk.Web.Data;
using HelpDesk.Web.Models;
using HelpDesk.Web.Models.ViewModels;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace HelpDesk.Web.Controllers;

public class AccountController : Controller
{
    private readonly HelpDeskContext _context;
    private readonly PasswordHasher<User> _passwordHasher;
    private readonly IConfiguration _configuration;

    public AccountController(
        HelpDeskContext context,
        IConfiguration configuration)
    {
        _context = context;
        _configuration = configuration;
        _passwordHasher = new PasswordHasher<User>();
    }

    [HttpGet]
    public async Task<IActionResult> Register()
    {
        await HttpContext.SignOutAsync(
            CookieAuthenticationDefaults.AuthenticationScheme);

        return View(new RegisterViewModel());
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Register(RegisterViewModel model)
    {
        var validRoles = new[]
        {
            "Employee",
            "IT Technician",
            "IT Administrator"
        };

        if (!validRoles.Contains(model.Role))
        {
            ModelState.AddModelError(
                nameof(model.Role),
                "Please select a valid role.");
        }

        var validSpecializations = new[]
        {
            "Hardware",
            "Software",
            "Network",
            "Database"
        };

        if (model.Role == "IT Technician")
        {
            if (string.IsNullOrWhiteSpace(model.Specialization) ||
                !validSpecializations.Contains(model.Specialization))
            {
                ModelState.AddModelError(
                    nameof(model.Specialization),
                    "Please select a valid specialization.");
            }
        }

        if (model.Role == "IT Administrator")
        {
            var correctCode = _configuration["AdminRegistration:Code"];

            if (string.IsNullOrWhiteSpace(correctCode) ||
                !string.Equals(
                    model.AdminRegistrationCode,
                    correctCode,
                    StringComparison.Ordinal))
            {
                ModelState.AddModelError(
                    nameof(model.AdminRegistrationCode),
                    "Invalid administrator registration code.");
            }
        }

        if (!ModelState.IsValid)
            return View(model);

        var email = model.Email.Trim();

        bool emailExists = await _context.Users
            .AnyAsync(u => u.Email == email);

        if (emailExists)
        {
            ModelState.AddModelError(
                nameof(model.Email),
                "An account with this email already exists.");

            return View(model);
        }

        var newUser = new User
        {
            FullName = model.FullName.Trim(),
            Email = email,
            Department = model.Department.Trim(),
            Role = model.Role,
            IsActive = true,
            CreatedAt = DateTime.Now
        };

        newUser.PasswordHash = _passwordHasher.HashPassword(
            newUser,
            model.Password);

        // Save the main account.
        _context.Users.Add(newUser);

        // Automatically create the matching role record.
        switch (model.Role)
        {
            case "Employee":
                _context.Employees.Add(new Employee
                {
                    User = newUser,
                    EmployeeName = newUser.FullName,
                    Email = newUser.Email,
                    Department = newUser.Department
                });
                break;

            case "IT Technician":
                _context.ItPersonnel.Add(new ItPersonnel
                {
                    User = newUser,
                    TechnicianName = newUser.FullName,
                    Email = newUser.Email,
                    Department = newUser.Department,
                    Specialization = model.Specialization!.Trim(),
                    Availability = "Available"
                });
                break;

            case "IT Administrator":
                _context.Administrators.Add(new Administrator
                {
                    User = newUser,
                    AdminName = newUser.FullName,
                    Email = newUser.Email,
                    Department = newUser.Department
                });
                break;
        }

        // Save the user and matching role record together.
        await _context.SaveChangesAsync();

        await SignInUserAsync(newUser, rememberMe: false);

        TempData["SuccessMessage"] =
            $"Welcome, {newUser.FullName}! Signed in as {newUser.Role}.";

        return RedirectToAction("Index", "Home");
    }

    [HttpGet]
    public async Task<IActionResult> Login()
    {
        await HttpContext.SignOutAsync(
            CookieAuthenticationDefaults.AuthenticationScheme);     

        return View(new LoginViewModel());
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Login(LoginViewModel model)
    {
        if (!ModelState.IsValid)
            return View(model);

        var email = model.Email.Trim();

        var user = await _context.Users.FirstOrDefaultAsync(u =>
            u.Email == email &&
            u.Role == model.Role &&
            u.IsActive);

        if (user == null)
        {
            ModelState.AddModelError(
                string.Empty,
                "Invalid email, password, or selected role.");

            return View(model);
        }

        var verificationResult = _passwordHasher.VerifyHashedPassword(
            user,
            user.PasswordHash,
            model.Password);

        if (verificationResult == PasswordVerificationResult.Failed)
        {
            ModelState.AddModelError(
                string.Empty,
                "Invalid email, password, or selected role.");

            return View(model);
        }

        await SignInUserAsync(user, model.RememberMe);

        TempData["SuccessMessage"] =
            $"Logged in as {user.FullName} ({user.Role}).";

        return RedirectToAction("Index", "Home");
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Logout()
    {
        await HttpContext.SignOutAsync(
            CookieAuthenticationDefaults.AuthenticationScheme);

        return RedirectToAction("Register", "Account");
    }

    private async Task SignInUserAsync(User user, bool rememberMe)
    {
        var claims = new List<Claim>
        {
            new(ClaimTypes.NameIdentifier, user.UserId.ToString()),
            new(ClaimTypes.Name, user.FullName),
            new(ClaimTypes.Email, user.Email),
            new(ClaimTypes.Role, user.Role)
        };

        var identity = new ClaimsIdentity(
            claims,
            CookieAuthenticationDefaults.AuthenticationScheme);

        await HttpContext.SignInAsync(
            CookieAuthenticationDefaults.AuthenticationScheme,
            new ClaimsPrincipal(identity),
            new AuthenticationProperties
            {
                IsPersistent = rememberMe
            });
    }
}
