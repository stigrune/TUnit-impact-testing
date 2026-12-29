using TUnit.Core.Interfaces;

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

public sealed class CountFixture : IAsyncInitializer
{
    public Task InitializeAsync() => Task.CompletedTask;
}
