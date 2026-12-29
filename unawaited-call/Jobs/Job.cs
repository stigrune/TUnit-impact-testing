namespace Jobs;

public static class Job
{
    public static int Double(int value)
    {
        return value + value;
    }

    public static async Task RunAsync() => await Task.Yield();
}
