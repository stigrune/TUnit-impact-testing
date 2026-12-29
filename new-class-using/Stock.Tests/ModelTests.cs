using Microsoft.EntityFrameworkCore;

namespace Stock.Tests;

public class ModelTests
{
    [Test]
    public async Task Builds_the_model()
    {
        using var context = new StockDbContext(new DbContextOptionsBuilder<StockDbContext>().UseInMemoryDatabase("Stock").Options);
        await Assert.That(context.Items.Count()).IsEqualTo(0);
    }

    [Test]
    public async Task Has_nothing_to_do_with_the_model()
    {
        var one = 1;
        await Assert.That(one).IsEqualTo(1);
    }
}
