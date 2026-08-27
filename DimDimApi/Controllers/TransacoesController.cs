using DimDimApi.Data;
using DimDimApi.Model;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace DimDimApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class TransacoesController : ControllerBase
    {
        private readonly AppDbContext _context;

        public TransacoesController(AppDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public async Task<IActionResult> GetAll()
        {
            var transacoes = await _context.Transacoes.ToListAsync();
            return Ok(transacoes);
        }

        [HttpPost]
        public async Task<IActionResult> Create([FromBody] DimDimApi.Model.Transacao transacao)
        {
            _context.Transacoes.Add(transacao);
            await _context.SaveChangesAsync();
            return CreatedAtAction(nameof(GetAll), new { id = transacao.Id }, transacao);
        }

        // PUT: api/Transacoes/5
[HttpPut("{id}")]
public async Task<IActionResult> Update(int id, [FromBody] Transacao transacaoAtualizada)
{
    var transacao = await _context.Transacoes.FindAsync(id);
    if (transacao == null)
    {
        return NotFound();
    }

    transacao.Descricao = transacaoAtualizada.Descricao;
    transacao.Valor = transacaoAtualizada.Valor;

    await _context.SaveChangesAsync();
    return NoContent();
}

// DELETE: api/Transacoes/5
[HttpDelete("{id}")]
public async Task<IActionResult> Delete(int id)
{
    var transacao = await _context.Transacoes.FindAsync(id);
    if (transacao == null)
    {
        return NotFound();
    }

    _context.Transacoes.Remove(transacao);
    await _context.SaveChangesAsync();
    return NoContent();
}
    }
}