
using HelpDesk.Tests.Base;
using HelpDesk.Tests.Utils;
using Microsoft.Playwright;

namespace HelpDesk.Tests.Pages.Account;

public class RegisterPage : BasePage
{
    public RegisterPage(IPage page) : base(page)
    {
    }

    public ILocator FullNameInput => Page.Locator("input[name='FullName']");
    public ILocator EmailInput => Page.Locator("input[name='Email']");
    public ILocator DepartmentInput => Page.Locator("input[name='Department']");
    public ILocator RoleSelect => Page.Locator("select[name='Role']");
    public ILocator SpecializationSelect => Page.Locator("select[name='Specialization']");
    public ILocator AdminRegistrationCodeInput => Page.Locator("input[name='AdminRegistrationCode']");
    public ILocator PasswordInput => Page.Locator("input[name='Password']");
    public ILocator ConfirmPasswordInput => Page.Locator("input[name='ConfirmPassword']");
    public ILocator RegisterButton => Page.Locator("#btnRegister");

    public async Task RegisterAndSignInAsync(
        string fullName,
        string email,
        string role,
        string department = "IT",
        string password = "Password123!")
    {
        await NavigateAsync($"{TestConfig.BaseUrl}/Account/Register");

        await FullNameInput.WaitForAsync(new LocatorWaitForOptions
        {
            State = WaitForSelectorState.Visible,
            Timeout = 30000
        });

        await FullNameInput.FillAsync(fullName);
        await EmailInput.FillAsync(email);
        await DepartmentInput.FillAsync(department);
        await RoleSelect.SelectOptionAsync(role);

        if (role == "IT Technician")
        {
            await SpecializationSelect.SelectOptionAsync("Hardware");
        }

        if (role == "IT Administrator")
        {
            await AdminRegistrationCodeInput.FillAsync("Admin2026");
        }

        await PasswordInput.FillAsync(password);
        await ConfirmPasswordInput.FillAsync(password);

        await RegisterButton.ClickAsync();
    }
}
 