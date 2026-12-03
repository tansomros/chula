using Chula.Application.Common.Interfaces;
using Chula.Application.Features.ReferenceData.AcademicPositions.Commands.CreateAcademicPosition;
using Chula.Application.Features.ReferenceData.AcademicPositions.Commands.DeleteAcademicPosition;
using Chula.Application.Features.ReferenceData.AcademicPositions.Commands.UpdateAcademicPosition;
using Chula.Application.Features.ReferenceData.AcademicPositions.Queries.GetAcademicPositions;
using Microsoft.AspNetCore.Mvc;

namespace Chula.API.Controllers;

public sealed class AcademicPositionsController : BaseController
{
    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<AcademicPositionDto>>> GetAcademicPositions(
        [FromQuery] bool activeOnly = true,
        CancellationToken cancellationToken = default)
    {
        return Ok(await Mediator.Send(new GetAcademicPositionsQuery(activeOnly), cancellationToken));
    }

    [HttpPost]
    public async Task<ActionResult<ReferenceDataMutationResult>> CreateAcademicPosition(
        [FromBody] CreateAcademicPositionCommand command,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(command, cancellationToken);
        return CreatedAtAction(nameof(GetAcademicPositions), new { externalId = result.ExternalId }, result);
    }

    [HttpPut("{externalId:guid}")]
    public async Task<ActionResult<ReferenceDataMutationResult>> UpdateAcademicPosition(
        Guid externalId,
        [FromBody] UpdateAcademicPositionRequest request,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(
            new UpdateAcademicPositionCommand(
                externalId,
                request.Code,
                request.TitleTh,
                request.TitleEn,
                request.ShortTitleTh,
                request.ShortTitleEn,
                request.SortOrder,
                request.IsActive),
            cancellationToken);
        return Ok(result);
    }

    [HttpDelete("{externalId:guid}")]
    public async Task<ActionResult<ReferenceDataMutationResult>> DeleteAcademicPosition(
        Guid externalId,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(new DeleteAcademicPositionCommand(externalId), cancellationToken);
        return Ok(result);
    }
}

public sealed record UpdateAcademicPositionRequest(
    string Code,
    string TitleTh,
    string TitleEn,
    string ShortTitleTh,
    string ShortTitleEn,
    int SortOrder,
    bool IsActive);
