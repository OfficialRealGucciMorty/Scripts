// Copyright (c) 2026 @KAVRU. All rights reserved. Unauthorized use or distribution is strictly prohibited.

using System;
using System.IO;

class deleter
{
    static void Main()
    {
        string[] targets =
        {
            Environment.GetEnvironmentVariable("TEMP") ?? Path.GetTempPath(),
            Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.Windows), "Temp"),
            Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.Windows), "Prefetch")
        };

        foreach (string dir in targets)
        {
            if (!Directory.Exists(dir)) continue;
            wipe(dir);
        }
    }

    static void wipe(string root)
    {
        foreach (string f in files(root))
            rmFile(f);

        foreach (string d in dirs(root))
        {
            wipe(d);
            rmDir(d);
        }
    }

    static string[] files(string p)
    {
        try { return Directory.GetFiles(p); }
        catch { return Array.Empty<string>(); }
    }

    static string[] dirs(string p)
    {
        try { return Directory.GetDirectories(p); }
        catch { return Array.Empty<string>(); }
    }

    static void rmFile(string p)
    {
        try
        {
            File.SetAttributes(p, FileAttributes.Normal);
            File.Delete(p);
        }
        catch {}
    }

    static void rmDir(string p)
    {
        try
        {
            DirectoryInfo di = new DirectoryInfo(p) { Attributes = FileAttributes.Normal };
            di.Delete(recursive: true);
        }
        catch {}
    }
}
