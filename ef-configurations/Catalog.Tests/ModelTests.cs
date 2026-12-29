using Microsoft.EntityFrameworkCore;

namespace Catalog.Tests;

public class ModelTests
{
    [Test]
    public async Task Builds_the_model()
    {
        using var context = new CatalogDbContext(new DbContextOptionsBuilder<CatalogDbContext>().UseInMemoryDatabase("Catalog").Options);
        await Assert.That(context.Items.Count()).IsEqualTo(0);
    }

    [Test]
    public async Task Has_nothing_to_do_with_the_model()
    {
        var one = 1;
        await Assert.That(one).IsEqualTo(1);
    }
}
