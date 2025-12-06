using Microsoft.AspNetCore.Mvc;

namespace WebFamilyFrontend2.Controllers
{
    public class HomeController : Controller
    {
        public IActionResult Index()
        {
            // A Home já será a tela de cadastro
            return View();
        }
    }
}
