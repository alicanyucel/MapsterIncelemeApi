using Mapster;
using MapsterInceleme.Dtos;
using MapsterInceleme.Models;
using Microsoft.AspNetCore.Mvc;

namespace MapsterInceleme.Controllers;

[Route("api/[controller]/[action]")]
[ApiController]
public class ProductController : ControllerBase
{
    [HttpGet]
    public IActionResult Create(CreateProductDto reguest)
    {
        var product=reguest.Adapt<Product>();
        return Ok(new { Message = "ürün eklendi" });
    }
    [HttpPut]
    public IActionResult Update(UpdateProductDto reguest)
    {
        var product=new Product();
        reguest.Adapt(product);
        return Ok(new { Message = "ürün guncellendi" });
    }
}

