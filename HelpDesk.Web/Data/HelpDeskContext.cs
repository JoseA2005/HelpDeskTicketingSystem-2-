
using Microsoft.EntityFrameworkCore;
using HelpDesk.Web.Models;

namespace HelpDesk.Web.Data
{
    public class HelpDeskContext : DbContext
    {
        public HelpDeskContext(DbContextOptions<HelpDeskContext> options)
            : base(options)
        {
        }

        public DbSet<User> Users { get; set; }

        public DbSet<Employee> Employees { get; set; }

        public DbSet<Administrator> Administrators { get; set; }

        public DbSet<ItPersonnel> ItPersonnel { get; set; }

        public DbSet<SupportTicket> SupportTickets { get; set; }

        public DbSet<TicketCategory> TicketCategories { get; set; }

        public DbSet<TicketUpdate> TicketUpdates { get; set; }
    }
}
