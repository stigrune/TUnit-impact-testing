namespace Pricing.NoHook.Tests;

public class DiscountTests
{
    [Test]
    public async Task Takes_one_off() => await Assert.That(Discount.Apply(10)).IsEqualTo(9);

    [Test]
    public async Task Has_nothing_to_do_with_discounts()
    {
        var one = 1;
        await Assert.That(one).IsEqualTo(1);
    }
}
