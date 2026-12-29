namespace Stock.Tests;

public class CountTests
{
    [Test]
    public async Task Counts()
    {
        var two = 2;
        await Assert.That(two).IsEqualTo(2);
    }
}
