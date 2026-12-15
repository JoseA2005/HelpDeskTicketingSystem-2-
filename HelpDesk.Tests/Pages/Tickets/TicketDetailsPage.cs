
using HelpDesk.Tests.Base;
using Microsoft.Playwright;

namespace HelpDesk.Tests.Pages.Tickets;

public class TicketDetailsPage : BasePage
{
    public TicketDetailsPage(IPage page) : base(page)
    {
    }

    // AJAX Ticket Updates
    public ILocator AjaxStatusSelect => Page.Locator("select#ajaxStatus");
    public ILocator AjaxNoteInput => Page.Locator("#ajaxNote");
    public ILocator AjaxUpdateButton => Page.Locator("#btnAjaxUpdate");

    // Update Feedback
    public ILocator AjaxFeedback => Page.Locator("#ajaxFeedback");
    public ILocator StatusBadge => Page.Locator("#statusBadge");
    public ILocator UpdatesTimeline => Page.Locator("#updatesTimeline");
}
