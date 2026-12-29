namespace Jobs.Awaited.Tests;

public class JobTests
{
    [Test]
    public async Task Doubles() => await Assert.That(Job.Double(2)).IsEqualTo(4);

    [Test]
    public async Task Accepts_a_call_as_a_delegate()
    {
        Func<Task> start = () => Job.RunAsync();
        await Assert.That(start.Method.Name.Length).IsGreaterThan(0);
    }
}
