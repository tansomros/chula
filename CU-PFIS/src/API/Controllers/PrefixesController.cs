using Chula.Application.Common.Interfaces;
using Chula.Application.Features.ReferenceData.Prefixes.Commands.CreatePrefix;
using Chula.Application.Features.ReferenceData.Prefixes.Commands.DeletePrefix;
using Chula.Application.Features.ReferenceData.Prefixes.Commands.UpdatePrefix;
using Chula.Application.Features.ReferenceData.Prefixes.Queries.GetPrefixes;
using Microsoft.AspNetCore.Mvc;

namespace Chula.API.Controllers;

public sealed class PrefixesController : BaseController
{
    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<PrefixDto>>> GetPrefixes(
        [FromQuery] bool activeOnly = true,
        CancellationToken cancellationToken = default)
    {
        return Ok(await Mediator.Send(new GetPrefixesQuery(activeOnly), cancellationToken));
    }

    [HttpPost]
    public async Task<ActionResult<ReferenceDataMutationResult>> CreatePrefix(
        [FromBody] CreatePrefixCommand command,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(command, cancellationToken);
        return CreatedAtAction(nameof(GetPrefixes), new { externalId = result.ExternalId }, result);
    }

    [HttpPut("{externalId:guid}")]
    public async Task<ActionResult<ReferenceDataMutationResult>> UpdatePrefix(
        Guid externalId,
        [FromBody] UpdatePrefixRequest request,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(
            new UpdatePrefixCommand(
                externalId,
                request.Code,
                request.NameTh,
                request.NameEn,
                request.IsStudent,
                request.IsTeacher,
                request.IsPreceptor,
                request.SortOrder,
                request.IsActive),
            cancellationToken);
        return Ok(result);
    }

    [HttpDelete("{externalId:guid}")]
    public async Task<ActionResult<ReferenceDataMutationResult>> DeletePrefix(
        Guid externalId,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(new DeletePrefixCommand(externalId), cancellationToken);
        return Ok(result);
    }
}

public sealed record UpdatePrefixRequest(
    string Code,
    string NameTh,
    string NameEn,
    bool IsStudent,
    bool IsTeacher,
    bool IsPreceptor,
    int SortOrder,
    bool IsActive);
