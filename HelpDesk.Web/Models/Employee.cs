using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace HelpDesk.Web.Models;

[Table("employees")]
public class Employee
{
    [Key]
    [Column("employee_id")]
    public int EmployeeId { get; set; }

    [Column("user_id")]
    public int UserId { get; set; }

    [Column("employee_name")]
    public string? EmployeeName { get; set; }

    [Column("email")]
    public string? Email { get; set; }

    [Column("department")]
    public string? Department { get; set; }

    [ForeignKey(nameof(UserId))]
    public User User { get; set; } = null!;
}