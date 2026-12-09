using System;
using System.Collections.Generic;
using System.Linq;

namespace throneandlibertynotes2026;

public static class BuildInfo
{
    public const string Version = "fzer-60e97e";
    private static readonly string[] TOPICS = { "core", "utils", "misc" };

public static IReadOnlyList<string> Head()
        => TOPICS.Take(2).ToArray();
}
// wzac-372a
