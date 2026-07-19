using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Fluxtrap.UI.ViewModels.Settings;

namespace Fluxtrap.UI.Elements.Settings.Pages
{
    /// <summary>
    /// Interaction logic for FluxtrapPage.xaml
    /// </summary>
    public partial class FluxtrapPage
    {
        public FluxtrapPage()
        {
            DataContext = new FluxtrapViewModel();
            InitializeComponent();
        }
    }
}

