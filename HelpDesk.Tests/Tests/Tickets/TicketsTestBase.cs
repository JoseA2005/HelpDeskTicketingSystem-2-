using HelpDesk.Tests.Base;
using HelpDesk.Tests.Pages.Account;
using HelpDesk.Tests.Pages.Dashboard;
using HelpDesk.Tests.Pages.Tickets;
using HelpDesk.Tests.Utils;
using Microsoft.Playwright;
using NUnit.Framework;

namespace HelpDesk.Tests.Tests.Tickets;

public abstract class TicketsTestBase : BaseTest
{
    protected RegisterPage RegisterPage = null!;
    protected DashboardPage DashboardPage = null!;
    protected TicketsPage TicketsPage = null!;
    protected CreateTicketPage CreateTicketPage = null!;
    protected TicketDetailsPage TicketDetailsPage = null!;

    [SetUp]
    public async Task SetupAsync()
    {
        RegisterPage = new RegisterPage(Page);
        DashboardPage = new DashboardPage(Page);
        TicketsPage = new TicketsPage(Page);
        CreateTicketPage = new CreateTicketPage(Page);
        TicketDetailsPage = new TicketDetailsPage(Page);

        var email = $"tester.{Guid.NewGuid():N}@test.local";

        await RegisterPage.RegisterAndSignInAsync(
            "Alex Tester",
            email,
            "IT Administrator"
        );
    }

    protected async Task OpenTicketsHomeAsync()
    {
        await Page.GotoAsync(
            $"{TestConfig.BaseUrl}/Tickets/Index",
            new PageGotoOptions
            {
                WaitUntil = WaitUntilState.DOMContentLoaded,
                Timeout = 60000
            }
        );

        await Expect(DashboardPage.AppShell).ToBeVisibleAsync();
    }

    protected async Task<string> CreateTicketAsync(
        string subject,
        string priority = "Medium",
        string description = "Standard helpdesk support request.")
    {
        await OpenTicketsHomeAsync();

        await TicketsPage.NewTicketButton.ClickAsync();

        await CreateTicketPage.SubjectInput.FillAsync(subject);
        await CreateTicketPage.PrioritySelect.SelectOptionAsync(priority);
        await CreateTicketPage.DescriptionInput.FillAsync(description);
        await CreateTicketPage.SubmitTicketButton.ClickAsync();

        await Expect(TicketsPage.TicketsTable)
            .ToContainTextAsync(subject);

        return subject;
    }
}
 