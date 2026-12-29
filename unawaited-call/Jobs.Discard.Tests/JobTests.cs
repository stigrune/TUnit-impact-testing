namespace Jobs.Discard.Tests;

public class JobTests
{
    [Test]
    public async Task Doubles() => await Assert.That(Job.Double(2)).IsEqualTo(4);

    [Test]
    public async Task Runs_on_a_timer()
    {
        using var timer = new Timer(_ => _ = Job.RunAsync(), null, Timeout.Infinite, Timeout.Infinite);
        await Assert.That(timer.Change(0, Timeout.Infinite)).IsTrue();
    }
}
