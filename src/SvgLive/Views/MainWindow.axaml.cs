using Avalonia.Controls;
using AvaloniaEdit;
using AvaloniaEdit.TextMate;
using TextMateSharp.Grammars;

namespace SvgLive.Views;

public partial class MainWindow : Window
{
    public MainWindow()
    {
        InitializeComponent();

        var opts = new RegistryOptions(ThemeName.VisualStudioLight);
        Editor.InstallTextMate(opts)
            .SetGrammar(opts.GetScopeByLanguageId(opts.GetLanguageByExtension(".svg").Id));

        Editor.TextChanged += (sender, args) =>
        {
            SvgPreview.Source = Editor.Text;
        };
    }
}