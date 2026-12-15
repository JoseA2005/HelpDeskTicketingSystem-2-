
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace HelpDesk.Web.Models;

[Table("ticket_updates")]
public class TicketUpdate
{
    [Key]
    [Column("update_id")]
    public int UpdateId { get; set; }

    [Column("ticket_id")]
    public int TicketId { get; set; }

    [Column("user_id")]
    public int UserId { get; set; }

    [Column("comment", TypeName = "text")]
    public string? Comment { get; set; }

    [StringLength(25)]
    [Column("status")]
    public string? Status { get; set; }

    [Column("created_at")]
    public DateTime CreatedAt { get; set; }

    [ForeignKey(nameof(TicketId))]
    public SupportTicket? Ticket { get; set; }

    [ForeignKey(nameof(UserId))]
    public User? User { get; set; }
}
