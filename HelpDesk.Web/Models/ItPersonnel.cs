using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace HelpDesk.Web.Models;

[Table("it_personnel")]
public class ItPersonnel
{
    [Key]
    [Column("personnel_id")]
    public int TechnicianId { get; set; }

    [Column("user_id")]
    public int UserId { get; set; }

    [Column("technician_name")]
    public string? TechnicianName { get; set; }

    [Column("email")]
    public string? Email { get; set; }

    [Column("department")]
    public string? Department { get; set; }

    [Column("specialization")]
    public string Specialization { get; set; } = string.Empty;

    [Column("availability")]
    public string Availability { get; set; } = "Available";

    [ForeignKey(nameof(UserId))]
    public User User { get; set; } = null!;
}