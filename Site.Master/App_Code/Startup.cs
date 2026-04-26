using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(Site.Master.Startup))]
namespace Site.Master
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}
