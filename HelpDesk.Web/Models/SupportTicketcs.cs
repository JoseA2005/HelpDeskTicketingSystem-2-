
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace HelpDesk.Web.Models;

[Table("support_tickets")]
public class SupportTicket
{
    [Key]
    [Column("ticket_id")]
    public int TicketId { get; set; }

    [StringLength(30)]
    [Column("ticket_code")]
    public string TicketCode { get; set; } = string.Empty;

    [Required(ErrorMessage = "Subject is required.")]
    [StringLength(150)]
    [Column("subject")]
    public string Subject { get; set; } = string.Empty;

    [Required(ErrorMessage = "Please describe the technical issue.")]
    [Column("description", TypeName = "text")]
    public string Description { get; set; } = string.Empty;

    [Required, StringLength(20)]
    [Column("priority")]
    public string Priority { get; set; } = "Medium";

    [Required, StringLength(25)]
    [Column("status")]
    public string Status { get; set; } = "Open";

    [Column("user_id")]
    [Display(Name = "Submitted By")]
    public int UserId { get; set; }

    [Column("category_id")]
    [Display(Name = "Category")]
    public int CategoryId { get; set; }

    [Column("technician_id")]
    [Display(Name = "Assigned Technician")]
    public int? TechnicianId { get; set; }

    [Column("created_at")]
    public DateTime CreatedAt { get; set; }

    [Column("updated_at")]
    public DateTime UpdatedAt { get; set; }

    [ForeignKey(nameof(UserId))]
    public User? User { get; set; }

    [ForeignKey(nameof(CategoryId))]
    public TicketCategory? Category { get; set; }

    [ForeignKey(nameof(TechnicianId))]
    public ItPersonnel? Technician { get; set; }

    public List<TicketUpdate> Updates { get; set; } = new();
}
