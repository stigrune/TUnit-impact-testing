namespace Jobs;

public static class Job
{
    public static int Double(int value)
    {
        return value * 2;
    }

    public static async Task RunAsync() => await Task.Yield();
}
