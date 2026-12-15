
using HelpDesk.Tests.Base;
using Microsoft.Playwright;

namespace HelpDesk.Tests.Pages.Dashboard;

public class DashboardPage : BasePage
{
    public DashboardPage(IPage page) : base(page)
    {
    }

    // Dashboard Layout
    public ILocator AppShell => Page.Locator(".hd-app");
    public ILocator Sidebar => Page.Locator("#hdSidebar");
    public ILocator PageHeading => Page.Locator(".hd-page-head h2");
    public ILocator DashboardNewTicketButton => Page.Locator("#btnDashboardNewTicket");
    public ILocator ModernCards => Page.Locator(".card-modern");

    // Sidebar Navigation
    public ILocator SidebarLink(string text) =>
        Page.Locator("#hdSidebar .hd-side-nav a",
            new() { HasTextString = text });
}
 