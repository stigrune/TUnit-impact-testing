using Microsoft.EntityFrameworkCore;

namespace Billing.Tests;

public class ModelTests
{
    [Test]
    public async Task Builds_the_model()
    {
        using var context = new BillingDbContext(new DbContextOptionsBuilder<BillingDbContext>().UseInMemoryDatabase("Billing").Options);
        await Assert.That(context.Items.Count()).IsEqualTo(0);
    }

    [Test]
    public async Task Has_nothing_to_do_with_the_model()
    {
        var one = 1;
        await Assert.That(one).IsEqualTo(1);
    }
}
