function LerpPrecise(value1, value2, amount)
{
    return ((1 - amount) * value1) + (value2 * amount);
}