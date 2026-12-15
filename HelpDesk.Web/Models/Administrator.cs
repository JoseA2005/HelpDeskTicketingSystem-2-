using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace HelpDesk.Web.Models;

[Table("administrators")]
public class Administrator
{
    [Key]
    [Column("admin_id")]
    public int AdminId { get; set; }

    [Column("user_id")]
    public int UserId { get; set; }

    [Column("admin_name")]
    public string? AdminName { get; set; }

    [Column("email")]
    public string? Email { get; set; }

    [Column("department")]
    public string? Department { get; set; }

    [ForeignKey(nameof(UserId))]
    public User User { get; set; } = null!;
}