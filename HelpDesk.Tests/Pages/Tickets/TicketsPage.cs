
using HelpDesk.Tests.Base;
using Microsoft.Playwright;

namespace HelpDesk.Tests.Pages.Tickets;

public class TicketsPage : BasePage
{
    public TicketsPage(IPage page) : base(page)
    {
    }

    // Ticket List
    public ILocator NewTicketButton => Page.Locator("#btnNewTicket");
    public ILocator TicketsTable => Page.Locator("#ticketsTable");
    public ILocator TicketRows => Page.Locator("#ticketsTable tbody tr:not(.hd-skel-row)");

    // Search and Filters
    public ILocator SearchInput => Page.Locator("input[name='search']");
    public ILocator StatusFilterSelect => Page.Locator("select[name='status']");
    public ILocator FilterSubmitButton => Page.Locator(".hd-toolbar button[type='submit']");
    public ILocator EmptyStateHeading => Page.Locator(".hd-wait-box h6");

    // Ticket Row
    public ILocator RowByText(string text) =>
        Page.Locator("#ticketsTable tbody tr",
            new() { HasTextString = text });
}
