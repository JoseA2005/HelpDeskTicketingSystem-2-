
using Microsoft.Playwright;
using Microsoft.Playwright.NUnit;

namespace HelpDesk.Tests.Base;

public class BaseTest : PageTest
{
    public override BrowserNewContextOptions ContextOptions()
    {
        return new BrowserNewContextOptions
        {
            IgnoreHTTPSErrors = true
        };
    }
}
