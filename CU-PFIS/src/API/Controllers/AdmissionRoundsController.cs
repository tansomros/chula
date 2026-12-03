using Chula.Application.Features.ReferenceData.AdmissionRounds.Commands.CreateAdmissionRound;
using Chula.Application.Features.ReferenceData.AdmissionRounds.Commands.DeleteAdmissionRound;
using Chula.Application.Features.ReferenceData.AdmissionRounds.Commands.UpdateAdmissionRound;
using Chula.Application.Features.ReferenceData.AdmissionRounds.Queries.GetAdmissionRounds;
using Chula.Domain.Enums.ReferenceData;
using Microsoft.AspNetCore.Mvc;

namespace Chula.API.Controllers;

public sealed class AdmissionRoundsController : BaseController
{
    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<AdmissionRoundDto>>> GetAdmissionRounds(
        [FromQuery] bool activeOnly = true,
        CancellationToken cancellationToken = default)
    {
        return Ok(await Mediator.Send(new GetAdmissionRoundsQuery(activeOnly), cancellationToken));
    }

    [HttpPost]
    public async Task<ActionResult<Guid>> CreateAdmissionRound(
        [FromBody] CreateAdmissionRoundCommand command,
        CancellationToken cancellationToken = default)
    {
        var externalId = await Mediator.Send(command, cancellationToken);
        return CreatedAtAction(nameof(GetAdmissionRounds), new { externalId }, externalId);
    }

    [HttpPut("{externalId:guid}")]
    public async Task<ActionResult<Guid>> UpdateAdmissionRound(
        Guid externalId,
        [FromBody] UpdateAdmissionRoundRequest request,
        CancellationToken cancellationToken = default)
    {
        var id = await Mediator.Send(
            new UpdateAdmissionRoundCommand(
                externalId,
                request.Code,
                request.NameTh,
                request.NameEn,
                request.Tier,
                request.ParentExternalId,
                request.SortOrder,
                request.IsActive),
            cancellationToken);
        return Ok(id);
    }

    [HttpDelete("{externalId:guid}")]
    public async Task<IActionResult> DeleteAdmissionRound(
        Guid externalId,
        CancellationToken cancellationToken = default)
    {
        await Mediator.Send(new DeleteAdmissionRoundCommand(externalId), cancellationToken);
        return NoContent();
    }
}

public sealed record UpdateAdmissionRoundRequest(
    string Code,
    string NameTh,
    string NameEn,
    AdmissionRoundTier Tier,
    Guid? ParentExternalId,
    int SortOrder,
    bool IsActive);
