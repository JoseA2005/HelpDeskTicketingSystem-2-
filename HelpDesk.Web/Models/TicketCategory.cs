
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace HelpDesk.Web.Models;

[Table("ticket_categories")]
public class TicketCategory
{
    [Key]
    [Column("category_id")]
    public int CategoryId { get; set; }

    [Required, StringLength(100)]
    [Column("category_name")]
    [Display(Name = "Category")]
    public string CategoryName { get; set; } = string.Empty;

    [Column("description", TypeName = "text")]
    public string? Description { get; set; }
}
