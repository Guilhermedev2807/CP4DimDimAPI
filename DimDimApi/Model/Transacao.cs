using System.ComponentModel.DataAnnotations.Schema;

namespace DimDimApi.Model
{
    [Table("transacoes")]
    public class Transacao
    {
        [Column("id")]
        public int Id { get; set; }

        [Column("descricao")]
        public string Descricao { get; set; } = string.Empty;

        [Column("valor")]
        public decimal Valor { get; set; }

        [Column("data")]
        public DateTime Data { get; set; } = DateTime.UtcNow;
    }
}