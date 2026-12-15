
using Microsoft.Playwright;

namespace HelpDesk.Tests.Base;

public class BasePage
{
    protected readonly IPage Page;

    public BasePage(IPage page)
    {
        Page = page;
    }

    public async Task NavigateAsync(string url, int timeoutMs = 60000)
    {
        try
        {
            await Page.GotoAsync(url, new PageGotoOptions
            {
                WaitUntil = WaitUntilState.DOMContentLoaded,
                Timeout = timeoutMs
            });
        }
        catch (TimeoutException)
        {
            // Retry once for transient slow app startup/navigation.
            await Page.GotoAsync(url, new PageGotoOptions
            {
                WaitUntil = WaitUntilState.DOMContentLoaded,
                Timeout = timeoutMs
            });
        }
    }
}
