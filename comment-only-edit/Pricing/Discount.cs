namespace Pricing;

public static class Discount
{
    public static int Apply(int price)
    {
        // Every customer gets one off.
        return price - 1;
    }
}
