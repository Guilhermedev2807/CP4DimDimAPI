using DimDimApi.Model;
using Microsoft.EntityFrameworkCore;

namespace DimDimApi.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) { }

        public DbSet<Transacao> Transacoes { get; set; }
    }
}