using System.Text.RegularExpressions;
using Microsoft.Playwright;
using NUnit.Framework;

namespace HelpDesk.Tests.Tests.Tickets;

[TestFixture]
public class TicketCasesTests : TicketsTestBase
{
    // =========================================================
    // F-01: TICKET CREATION & FORM VALIDATION (TC01-TC05)
    // =========================================================

    [Test, Order(1)]
    public async Task TC01_CreateTicketForm_DisplaysReadonlyTicketCode()
    {
        await OpenTicketsHomeAsync();

        await TicketsPage.NewTicketButton.ClickAsync();

        await Expect(CreateTicketPage.TicketCodeInput).ToBeVisibleAsync();
        await Expect(CreateTicketPage.TicketCodeInput).ToHaveAttributeAsync("readonly", "");
    }

    [Test, Order(2)]
    public async Task TC02_CreateTicket_WithValidFields_AppearsInTicketsTable()
    {
        var subject = $"VPN Timeout {Guid.NewGuid().ToString()[..6]}";

        await CreateTicketAsync(
            subject,
            "High",
            "Cannot stay connected to company VPN."
        );

        await Expect(TicketsPage.TicketsTable).ToContainTextAsync(subject);
    }

    [Test, Order(3)]
    public async Task TC03_CreateTicket_WithMissingSubject_ShowsValidationMessage()
    {
        await OpenTicketsHomeAsync();

        await TicketsPage.NewTicketButton.ClickAsync();
        await CreateTicketPage.DescriptionInput.FillAsync("Missing subject test.");
        await CreateTicketPage.SubmitTicketButton.ClickAsync();

        await Expect(CreateTicketPage.SubjectValidationError).Not.ToBeEmptyAsync();
    }

    [Test, Order(4)]
    public async Task TC04_CreateTicket_WithWhitespaceSubject_ShowsValidationMessage()
    {
        await OpenTicketsHomeAsync();

        await TicketsPage.NewTicketButton.ClickAsync();
        await CreateTicketPage.SubjectInput.FillAsync("   ");
        await CreateTicketPage.DescriptionInput.FillAsync("Whitespace subject test.");
        await CreateTicketPage.SubmitTicketButton.ClickAsync();

        await Expect(CreateTicketPage.SubjectValidationError).Not.ToBeEmptyAsync();
    }

    [Test, Order(5)]
    public async Task TC05_CreateTicket_WithLowPriority_SavesAndDisplaysInTable()
    {
        var subject = $"Monitor Tilt {Guid.NewGuid().ToString()[..6]}";

        await CreateTicketAsync(
            subject,
            "Low",
            "Secondary monitor needs desk stand adjustment."
        );

        await Expect(TicketsPage.RowByText(subject)).ToBeVisibleAsync();
    }

    // =========================================================
    // F-02: TICKET LIST, SEARCH & STATUS FILTERING (TC06-TC10)
    // =========================================================

    [Test, Order(6)]
    public async Task TC06_TicketsList_DisplaysTicketsTable()
    {
        await OpenTicketsHomeAsync();

        await Expect(TicketsPage.TicketsTable).ToBeVisibleAsync();
    }

    [Test, Order(7)]
    public async Task TC07_SearchTickets_WithMatchingSubject_ReturnsMatchingRow()
    {
        var subject = $"Email Sync {Guid.NewGuid().ToString()[..6]}";

        await CreateTicketAsync(
            subject,
            "Medium",
            "Outlook calendar delayed by 15 minutes."
        );

        await TicketsPage.SearchInput.FillAsync(subject);
        await TicketsPage.FilterSubmitButton.ClickAsync();

        await Expect(TicketsPage.TicketsTable).ToContainTextAsync(subject);
    }

    [Test, Order(8)]
    public async Task TC08_SearchTickets_WithNonMatchingKeyword_ShowsEmptyStateMessage()
    {
        await OpenTicketsHomeAsync();

        await TicketsPage.SearchInput.FillAsync("ZZZ-NO-MATCH-99999");
        await TicketsPage.FilterSubmitButton.ClickAsync();

        await Expect(TicketsPage.EmptyStateHeading).ToHaveTextAsync("No tickets match your filters");
    }

    [Test, Order(9)]
    public async Task TC09_FilterTickets_ByOpenStatus_UpdatesUrlQueryString()
    {
        await OpenTicketsHomeAsync();

        await TicketsPage.StatusFilterSelect.SelectOptionAsync("Open");
        await TicketsPage.FilterSubmitButton.ClickAsync();

        await Expect(Page).ToHaveURLAsync(new Regex(@"status=Open", RegexOptions.IgnoreCase));
        await Expect(TicketsPage.TicketsTable).ToBeVisibleAsync();
    }

    [Test, Order(10)]
    public async Task TC10_FilterTickets_CombinedSearchAndStatus_KeepsTableVisible()
    {
        var subject = $"Docking Station {Guid.NewGuid().ToString()[..6]}";

        await CreateTicketAsync(
            subject,
            "High",
            "USB-C dock not charging laptop."
        );

        await TicketsPage.SearchInput.FillAsync(subject);
        await TicketsPage.StatusFilterSelect.SelectOptionAsync("Open");
        await TicketsPage.FilterSubmitButton.ClickAsync();

        await Expect(TicketsPage.TicketsTable).ToBeVisibleAsync();
    }

    // =========================================================
    // F-03: TICKET DETAILS & AJAX UPDATES (TC11-TC15)
    // =========================================================

    [Test, Order(11)]
    public async Task TC11_OpenTicketDetails_FromTicketRow_DisplaysDetailsView()
    {
        var subject = $"Printer Jam {Guid.NewGuid().ToString()[..6]}";

        await CreateTicketAsync(
            subject,
            "Medium",
            "Floor 2 printer paper jam."
        );

        await TicketsPage.RowByText(subject)
            .Locator("a", new() { HasTextString = "Details" })
            .ClickAsync();

        await Expect(TicketDetailsPage.AjaxStatusSelect).ToBeVisibleAsync();
        await Expect(TicketDetailsPage.AjaxNoteInput).ToBeVisibleAsync();
    }

    [Test, Order(12)]
    public async Task TC12_TicketDetailsAjaxPost_UpdatesStatusBadge()
    {
        var subject = $"Status Badge {Guid.NewGuid().ToString()[..6]}";

        await CreateTicketAsync(
            subject,
            "Medium",
            "Testing status badge update via AJAX."
        );

        await TicketsPage.RowByText(subject)
            .Locator("a", new() { HasTextString = "Details" })
            .ClickAsync();

        await TicketDetailsPage.AjaxStatusSelect.SelectOptionAsync("In Progress");
        await TicketDetailsPage.AjaxNoteInput.FillAsync("Started investigation.");
        await TicketDetailsPage.AjaxUpdateButton.ClickAsync();

        await Expect(TicketDetailsPage.StatusBadge).ToHaveTextAsync("In Progress");
    }

    [Test, Order(13)]
    public async Task TC13_TicketDetailsAjaxPost_ShowsConfirmationFeedback()
    {
        var subject = $"Ajax Feedback {Guid.NewGuid().ToString()[..6]}";

        await CreateTicketAsync(
            subject,
            "Medium",
            "Testing AJAX feedback banner."
        );

        await TicketsPage.RowByText(subject)
            .Locator("a", new() { HasTextString = "Details" })
            .ClickAsync();

        await TicketDetailsPage.AjaxStatusSelect.SelectOptionAsync("In Progress");
        await TicketDetailsPage.AjaxNoteInput.FillAsync("Cleared paper tray via AJAX.");
        await TicketDetailsPage.AjaxUpdateButton.ClickAsync();

        await Expect(TicketDetailsPage.AjaxFeedback).ToHaveTextAsync("Ticket updated asynchronously!");
    }

    [Test, Order(14)]
    public async Task TC14_TicketDetailsAjaxPost_AppendsNoteToUpdatesTimeline()
    {
        var noteText = $"Replaced toner cartridge {Guid.NewGuid().ToString()[..5]}";
        var subject = $"Timeline Note {Guid.NewGuid().ToString()[..6]}";

        await CreateTicketAsync(
            subject,
            "Medium",
            "Printer toner low."
        );

        await TicketsPage.RowByText(subject)
            .Locator("a", new() { HasTextString = "Details" })
            .ClickAsync();

        await TicketDetailsPage.AjaxStatusSelect.SelectOptionAsync("In Progress");
        await TicketDetailsPage.AjaxNoteInput.FillAsync(noteText);
        await TicketDetailsPage.AjaxUpdateButton.ClickAsync();

        await Expect(TicketDetailsPage.UpdatesTimeline).ToContainTextAsync(noteText);
    }

    [Test, Order(15)]
    public async Task TC15_TicketDetails_AfterReload_RetainsUpdatedStatusBadge()
    {
        var subject = $"Reload Status {Guid.NewGuid().ToString()[..6]}";

        await CreateTicketAsync(
            subject,
            "High",
            "Verifying status persists after reload."
        );

        await TicketsPage.RowByText(subject)
            .Locator("a", new() { HasTextString = "Details" })
            .ClickAsync();

        await TicketDetailsPage.AjaxStatusSelect.SelectOptionAsync("In Progress");
        await TicketDetailsPage.AjaxNoteInput.FillAsync("Persisting status check.");
        await TicketDetailsPage.AjaxUpdateButton.ClickAsync();

        await Expect(TicketDetailsPage.StatusBadge).ToHaveTextAsync("In Progress");

        await Page.ReloadAsync();

        await Expect(TicketDetailsPage.StatusBadge).ToHaveTextAsync("In Progress");
    }

    // =========================================================
    // F-04/F-05: UI LAYOUT & END-TO-END WORKFLOW (TC16-TC25)
    // =========================================================

    [Test, Order(16)]
    public async Task TC16_TicketsPage_RendersAppShellAndSidebar()
    {
        await OpenTicketsHomeAsync();

        await Expect(DashboardPage.AppShell).ToBeVisibleAsync();
        await Expect(DashboardPage.Sidebar).ToBeVisibleAsync();
    }

    [Test, Order(17)]
    public async Task TC17_TicketsPage_RendersModernCards()
    {
        await OpenTicketsHomeAsync();

        await Expect(DashboardPage.ModernCards.First).ToBeVisibleAsync();
    }

    [Test, Order(18)]
    public async Task TC18_TicketsPage_LoadsAppStylesheet()
    {
        await OpenTicketsHomeAsync();

        var hasAppCss = await Page.EvaluateAsync<bool>(
            "Array.from(document.styleSheets).some(s => s.href && s.href.includes('/css/app.css'))"
        );

        Assert.That(hasAppCss, Is.True, "Expected /css/app.css to be loaded.");
    }

    [Test, Order(19)]
    public async Task TC19_TicketsPage_LoadsSiteStylesheet()
    {
        await OpenTicketsHomeAsync();

        var hasSiteCss = await Page.EvaluateAsync<bool>(
            "Array.from(document.styleSheets).some(s => s.href && s.href.includes('/css/site.css'))"
        );

        Assert.That(hasSiteCss, Is.True, "Expected /css/site.css to be loaded.");
    }

    [Test, Order(20)]
    public async Task TC20_CreateTicketButton_OpensTicketCreationForm()
    {
        await OpenTicketsHomeAsync();

        await TicketsPage.NewTicketButton.ClickAsync();

        await Expect(CreateTicketPage.SubjectInput).ToBeVisibleAsync();
        await Expect(CreateTicketPage.SubmitTicketButton).ToBeVisibleAsync();
    }

    [Test, Order(21)]
    public async Task TC21_CreateTicket_WithDetailedDescription_StoresFullSubject()
    {
        var subject = $"Wi-Fi Drop {Guid.NewGuid().ToString()[..6]}";
        var description = "Laptop disconnects from 5GHz Wi-Fi every 10 minutes in Room 3B.";

        await CreateTicketAsync(subject, "High", description);

        await TicketsPage.RowByText(subject)
            .Locator("a", new() { HasTextString = "Details" })
            .ClickAsync();

        await Expect(TicketDetailsPage.UpdatesTimeline).Not.ToBeEmptyAsync();
    }

    [Test, Order(22)]
    public async Task TC22_MultipleTicketsCreated_AllAppearInTicketsList()
    {
        var firstSubject = $"Batch One {Guid.NewGuid().ToString()[..6]}";
        var secondSubject = $"Batch Two {Guid.NewGuid().ToString()[..6]}";

        await CreateTicketAsync(firstSubject, "Low", "First batch ticket.");
        await CreateTicketAsync(secondSubject, "Medium", "Second batch ticket.");

        await Expect(TicketsPage.TicketsTable).ToContainTextAsync(firstSubject);
        await Expect(TicketsPage.TicketsTable).ToContainTextAsync(secondSubject);
    }

    [Test, Order(23)]
    public async Task TC23_SearchInput_CanBeClearedToShowTicketsAgain()
    {
        await OpenTicketsHomeAsync();

        await TicketsPage.SearchInput.FillAsync("ZZZ-NO-MATCH-99999");
        await TicketsPage.FilterSubmitButton.ClickAsync();
        await Expect(TicketsPage.EmptyStateHeading).ToHaveTextAsync("No tickets match your filters");

        await TicketsPage.SearchInput.FillAsync("");
        await TicketsPage.FilterSubmitButton.ClickAsync();

        await Expect(TicketsPage.TicketsTable).ToBeVisibleAsync();
    }

    [Test, Order(24)]
    public async Task TC24_AjaxUpdate_CanBeSubmittedTwiceWithSequentialNotes()
    {
        var subject = $"Multi Note {Guid.NewGuid().ToString()[..6]}";

        await CreateTicketAsync(subject, "Medium", "Initial issue reported.");

        await TicketsPage.RowByText(subject)
            .Locator("a", new() { HasTextString = "Details" })
            .ClickAsync();

        await TicketDetailsPage.AjaxStatusSelect.SelectOptionAsync("In Progress");
        await TicketDetailsPage.AjaxNoteInput.FillAsync("First diagnostic step completed.");
        await TicketDetailsPage.AjaxUpdateButton.ClickAsync();
        await Expect(TicketDetailsPage.UpdatesTimeline).ToContainTextAsync("First diagnostic step completed.");

        await TicketDetailsPage.AjaxNoteInput.FillAsync("Second diagnostic step completed.");
        await TicketDetailsPage.AjaxUpdateButton.ClickAsync();
        await Expect(TicketDetailsPage.UpdatesTimeline).ToContainTextAsync("Second diagnostic step completed.");
    }

    [Test, Order(25)]
    public async Task TC25_CreateTicket_WithSpecialCharactersInSubject_RendersSafely()
    {
        var subject = $"Auth/VPN #404 [Urgent] {Guid.NewGuid().ToString()[..5]}";

        await CreateTicketAsync(subject, "High", "Testing special characters in ticket subject.");

        await Expect(TicketsPage.TicketsTable).ToContainTextAsync(subject);
    }
}
