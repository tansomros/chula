using Chula.Application.Features.ReferenceData.AdministrativePositions.Commands.CreateAdministrativePosition;
using Chula.Application.Features.ReferenceData.AdministrativePositions.Commands.DeleteAdministrativePosition;
using Chula.Application.Features.ReferenceData.AdministrativePositions.Commands.UpdateAdministrativePosition;
using Chula.Application.Features.ReferenceData.AdministrativePositions.Queries.GetAdministrativePositions;
using Microsoft.AspNetCore.Mvc;

namespace Chula.API.Controllers;

public sealed class AdministrativePositionsController : BaseController
{
    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<AdministrativePositionDto>>> GetAdministrativePositions(
        [FromQuery] bool activeOnly = true,
        CancellationToken cancellationToken = default)
    {
        return Ok(await Mediator.Send(new GetAdministrativePositionsQuery(activeOnly), cancellationToken));
    }

    [HttpPost]
    public async Task<ActionResult<Guid>> CreateAdministrativePosition(
        [FromBody] CreateAdministrativePositionCommand command,
        CancellationToken cancellationToken = default)
    {
        var externalId = await Mediator.Send(command, cancellationToken);
        return CreatedAtAction(nameof(GetAdministrativePositions), new { externalId }, externalId);
    }

    [HttpPut("{externalId:guid}")]
    public async Task<ActionResult<Guid>> UpdateAdministrativePosition(
        Guid externalId,
        [FromBody] UpdateAdministrativePositionRequest request,
        CancellationToken cancellationToken = default)
    {
        var id = await Mediator.Send(
            new UpdateAdministrativePositionCommand(
                externalId,
                request.Code,
                request.NameTh,
                request.NameEn,
                request.SortOrder,
                request.IsActive),
            cancellationToken);
        return Ok(id);
    }

    [HttpDelete("{externalId:guid}")]
    public async Task<IActionResult> DeleteAdministrativePosition(
        Guid externalId,
        CancellationToken cancellationToken = default)
    {
        await Mediator.Send(new DeleteAdministrativePositionCommand(externalId), cancellationToken);
        return NoContent();
    }
}

public sealed record UpdateAdministrativePositionRequest(
    string Code,
    string NameTh,
    string NameEn,
    int SortOrder,
    bool IsActive);
