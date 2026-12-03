using Chula.Application.Common.Interfaces;
using Chula.Application.Features.ReferenceData.Majors.Commands.CreateMajor;
using Chula.Application.Features.ReferenceData.Majors.Commands.DeleteMajor;
using Chula.Application.Features.ReferenceData.Majors.Commands.UpdateMajor;
using Chula.Application.Features.ReferenceData.Majors.Queries.GetMajors;
using Microsoft.AspNetCore.Mvc;

namespace Chula.API.Controllers;

public sealed class MajorsController : BaseController
{
    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<MajorDto>>> GetMajors(
        [FromQuery] bool activeOnly = true,
        CancellationToken cancellationToken = default)
    {
        return Ok(await Mediator.Send(new GetMajorsQuery(activeOnly), cancellationToken));
    }

    [HttpPost]
    public async Task<ActionResult<ReferenceDataMutationResult>> CreateMajor(
        [FromBody] CreateMajorCommand command,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(command, cancellationToken);
        return CreatedAtAction(nameof(GetMajors), new { externalId = result.ExternalId }, result);
    }

    [HttpPut("{externalId:guid}")]
    public async Task<ActionResult<ReferenceDataMutationResult>> UpdateMajor(
        Guid externalId,
        [FromBody] UpdateMajorRequest request,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(
            new UpdateMajorCommand(
                externalId,
                request.Code,
                request.NameTh,
                request.NameEn,
                request.IsActive),
            cancellationToken);
        return Ok(result);
    }

    [HttpDelete("{externalId:guid}")]
    public async Task<ActionResult<ReferenceDataMutationResult>> DeleteMajor(
        Guid externalId,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(new DeleteMajorCommand(externalId), cancellationToken);
        return Ok(result);
    }
}

public sealed record UpdateMajorRequest(
    string Code,
    string NameTh,
    string NameEn,
    bool IsActive);
