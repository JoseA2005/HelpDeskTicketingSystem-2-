
using HelpDesk.Tests.Base;
using HelpDesk.Tests.Utils;
using Microsoft.Playwright;

namespace HelpDesk.Tests.Pages.Account;

public class LoginPage : BasePage
{
    public LoginPage(IPage page) : base(page)
    {
    }

    // Login Page Elements
    public ILocator Subtitle => Page.Locator(".hd-card-subtitle");
    public ILocator EmailInput => Page.Locator("input[name='Email']");
    public ILocator PasswordInput => Page.Locator("#hdPassword");
    public ILocator RoleSelect => Page.Locator("select[name='Role']");
    public ILocator LoginButton => Page.Locator(".hd-signin-button");

    // Validation and Navigation
    public ILocator ValidationSummary => Page.Locator(".hd-validation-summary");
    public ILocator SwitchText => Page.Locator(".hd-switch");
    public ILocator SignUpLink => Page.Locator(".hd-switch a");

    // Navigate to Login Page
    public async Task GotoAsync()
    {
        await NavigateAsync($"{TestConfig.BaseUrl}/Account/Login");
    }

    // Login Interaction
    public async Task LoginAsync(string email, string password, string role)
    {
        await EmailInput.FillAsync(email);
        await PasswordInput.FillAsync(password);
        await RoleSelect.SelectOptionAsync(role);
        await LoginButton.ClickAsync();
    }
}
 