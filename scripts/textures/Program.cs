using GtfDdsSharp;
int errors = 0;
foreach (string file in Directory.EnumerateFiles(args[0], "*.gtf", SearchOption.AllDirectories)) {
    string output = Path.Combine(args[1], Path.ChangeExtension(Path.GetRelativePath(args[0], file), ".dds"));
    try {
        Directory.CreateDirectory(Path.GetDirectoryName(output)!);
        GtfImage.ConvertToDds(file, output);
    } catch (Exception error) {
        Console.Error.WriteLine($"{file}\t{error.Message}");
        errors++;
    }
}
return errors == 0 ? 0 : 1;
