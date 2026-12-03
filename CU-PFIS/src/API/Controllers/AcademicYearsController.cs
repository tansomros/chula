using Chula.Application.Features.ReferenceData.AcademicYears.Commands.CreateAcademicYear;
using Chula.Application.Features.ReferenceData.AcademicYears.Commands.DeleteAcademicYear;
using Chula.Application.Features.ReferenceData.AcademicYears.Commands.UpdateAcademicYear;
using Chula.Application.Features.ReferenceData.AcademicYears.Queries.GetAcademicYears;
using Microsoft.AspNetCore.Mvc;

namespace Chula.API.Controllers;

public sealed class AcademicYearsController : BaseController
{
    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<AcademicYearDto>>> GetAcademicYears(
        [FromQuery] bool activeOnly = true,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(new GetAcademicYearsQuery(activeOnly), cancellationToken);
        return Ok(result);
    }

    [HttpPost]
    public async Task<ActionResult<Guid>> CreateAcademicYear(
        [FromBody] CreateAcademicYearCommand command,
        CancellationToken cancellationToken = default)
    {
        var externalId = await Mediator.Send(command, cancellationToken);
        return CreatedAtAction(nameof(GetAcademicYears), new { externalId }, externalId);
    }

    [HttpPut("{externalId:guid}")]
    public async Task<ActionResult<Guid>> UpdateAcademicYear(
        Guid externalId,
        [FromBody] UpdateAcademicYearRequest request,
        CancellationToken cancellationToken = default)
    {
        var id = await Mediator.Send(
            new UpdateAcademicYearCommand(
                externalId,
                request.YearBe,
                request.StartDate,
                request.EndDate,
                request.IsCurrent,
                request.IsActive),
            cancellationToken);
        return Ok(id);
    }

    [HttpDelete("{externalId:guid}")]
    public async Task<IActionResult> DeleteAcademicYear(
        Guid externalId,
        CancellationToken cancellationToken = default)
    {
        await Mediator.Send(new DeleteAcademicYearCommand(externalId), cancellationToken);
        return NoContent();
    }
}

public sealed record UpdateAcademicYearRequest(
    int YearBe,
    DateOnly StartDate,
    DateOnly EndDate,
    bool IsCurrent,
    bool IsActive);
