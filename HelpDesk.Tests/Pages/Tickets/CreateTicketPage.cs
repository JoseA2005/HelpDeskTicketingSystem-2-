
using HelpDesk.Tests.Base;
using Microsoft.Playwright;

namespace HelpDesk.Tests.Pages.Tickets;

public class CreateTicketPage : BasePage
{
    public CreateTicketPage(IPage page) : base(page)
    {
    }

    // Ticket Creation Form
    public ILocator TicketCodeInput => Page.Locator("input[name='TicketCode']");
    public ILocator SubjectInput => Page.Locator("#Subject");
    public ILocator PrioritySelect => Page.Locator("select[name='Priority']");
    public ILocator DescriptionInput => Page.Locator("#Description");
    public ILocator SubmitTicketButton => Page.Locator("#btnSubmitTicket");

    // Form Validation
    public ILocator SubjectValidationError =>
        Page.Locator("span[data-valmsg-for='Subject']");
}
 