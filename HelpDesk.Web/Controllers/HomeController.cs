
using System.Security.Claims;
using HelpDesk.Web.Data;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace HelpDesk.Web.Controllers;

public class HomeController : Controller
{
    private readonly HelpDeskContext _context;

    public HomeController(HelpDeskContext context)
    {
        _context = context;
    }

    public Task<IActionResult> Index()
    {
        return BuildDashboardView();
    }

    public Task<IActionResult> Dashboard()
    {
        return BuildDashboardView();
    }

    private async Task<IActionResult> BuildDashboardView()
    {
        var role = User.FindFirstValue(ClaimTypes.Role) ?? "Guest";

        var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
        int.TryParse(userIdStr, out var userId);

        ViewBag.CurrentRole = role;

        var ticketsQuery = _context.SupportTickets
            .AsNoTracking()
            .Include(t => t.User)
            .Include(t => t.Category)
            .Include(t => t.Technician)
                .ThenInclude(p => p!.User)
            .AsQueryable();

        // Employees can only see their own tickets.
        if (role == "Employee")
        {
            ticketsQuery = ticketsQuery.Where(t => t.UserId == userId);
        }
        // Technicians can only see tickets assigned to them.
        else if (role == "IT Technician")
        {
            ticketsQuery = ticketsQuery.Where(t =>
                t.Technician != null &&
                t.Technician.UserId == userId);
        }

        ViewBag.TotalTickets = await ticketsQuery.CountAsync();

        ViewBag.OpenTickets = await ticketsQuery.CountAsync(t =>
            t.Status == "Open");

        ViewBag.InProgressTickets = await ticketsQuery.CountAsync(t =>
            t.Status == "In Progress");

        ViewBag.ResolvedTickets = await ticketsQuery.CountAsync(t =>
            t.Status == "Resolved" || t.Status == "Closed");

        var recentTickets = await ticketsQuery
            .OrderByDescending(t => t.CreatedAt)
            .Take(5)
            .ToListAsync();

        return View("~/Views/Home/Index.cshtml", recentTickets);
    }

    public IActionResult About() => View();

    public IActionResult Contact() => View();
}
