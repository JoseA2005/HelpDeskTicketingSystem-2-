
using HelpDesk.Web.Models;

namespace HelpDesk.Web.Data;

public static class MockHelpDeskStore
{
    public static List<User> Users { get; } = new()
    {
        new User { UserId = 1, FullName = "Jose Carlo T Abrea", Email = "jose@company.com", PasswordHash = "123456", Department = "IT Administration", Role = "IT Administrator" },
        new User { UserId = 2, FullName = "Leisha Mae Besabella", Email = "leisha@company.com", PasswordHash = "123456", Department = "Finance", Role = "Employee" },
        new User { UserId = 3, FullName = "Irene Almonicar", Email = "irene@company.com", PasswordHash = "123456", Department = "Human Resources", Role = "Employee" },
        new User { UserId = 4, FullName = "Lyca Delos Reyes", Email = "lyca.it@company.com", PasswordHash = "123456", Department = "IT Support", Role = "IT Technician" },
        new User { UserId = 5, FullName = "Danica Dioquino", Email = "danica.it@company.com", PasswordHash = "123456", Department = "IT Support", Role = "IT Technician" }
    };

    public static List<ItPersonnel> Technicians { get; } = new()
    {
        new ItPersonnel
        {
            TechnicianId = 1,
            UserId = 4,
            User = Users[3],
            Specialization = "Network & VPN",
            Availability = "Available"
        },
        new ItPersonnel
        {
            TechnicianId = 2,
            UserId = 5,
            User = Users[4],
            Specialization = "Hardware & Software",
            Availability = "Available"
        }
    };

    public static List<TicketCategory> Categories { get; } = new()
    {
        new TicketCategory { CategoryId = 1, CategoryName = "Network", Description = "Wi-Fi, VPN, and connectivity" },
        new TicketCategory { CategoryId = 2, CategoryName = "Hardware", Description = "Laptops, monitors, and printers" },
        new TicketCategory { CategoryId = 3, CategoryName = "Software", Description = "OS and application errors" },
        new TicketCategory { CategoryId = 4, CategoryName = "Access & Accounts", Description = "Password resets and folder permissions" }
    };

    public static List<SupportTicket> Tickets { get; } = new()
    {
        new SupportTicket
        {
            TicketId = 1,
            Subject = "Corporate VPN disconnects every 10 minutes",
            Description = "When working remotely on calls, the VPN drops and asks to reconnect.",
            Priority = "High",
            Status = "In Progress",
            UserId = 2,
            CategoryId = 1,
            TechnicianId = 1,
            CreatedAt = DateTime.Now.AddHours(-5),
            Updates = new List<TicketUpdate>
            {
                new TicketUpdate
                {
                    UpdateId = 1,
                    TicketId = 1,
                    UserId = 4,
                    Comment = "Checked VPN gateway logs and adjusted MTU setting.",
                    Status = "In Progress",
                    CreatedAt = DateTime.Now.AddHours(-2)
                }
            }
        },
        new SupportTicket
        {
            TicketId = 2,
            Subject = "Docking station not detecting second monitor",
            Description = "Second screen has no display after recent system update.",
            Priority = "Medium",
            Status = "Open",
            UserId = 3,
            CategoryId = 2,
            TechnicianId = 2,
            CreatedAt = DateTime.Now.AddHours(-2)
        },
        new SupportTicket
        {
            TicketId = 3,
            Subject = "Grant access to Q4 Payroll shared folder",
            Description = "Need read access to the payroll directory before Friday.",
            Priority = "Low",
            Status = "Resolved",
            UserId = 2,
            CategoryId = 4,
            TechnicianId = 1,
            CreatedAt = DateTime.Now.AddDays(-1),
            Updates = new List<TicketUpdate>
            {
                new TicketUpdate
                {
                    UpdateId = 2,
                    TicketId = 3,
                    UserId = 4,
                    Comment = "Added user to Finance-ReadOnly access group.",
                    Status = "Resolved",
                    CreatedAt = DateTime.Now.AddHours(-3)
                }
            }
        }
    };

    public static List<SupportTicket> GetHydratedTickets()
    {
        foreach (var ticket in Tickets)
        {
            ticket.User = Users.FirstOrDefault(u => u.UserId == ticket.UserId);
            ticket.Category = Categories.FirstOrDefault(c => c.CategoryId == ticket.CategoryId);
            ticket.Technician = Technicians.FirstOrDefault(t => t.TechnicianId == ticket.TechnicianId);

            foreach (var update in ticket.Updates)
            {
                update.User = Users.FirstOrDefault(u => u.UserId == update.UserId);
            }
        }

        return Tickets;
    }
}
