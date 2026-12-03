using Chula.Application.Common.Interfaces;
using Chula.Application.Features.ReferenceData.Departments.Commands.CreateDepartment;
using Chula.Application.Features.ReferenceData.Departments.Commands.DeleteDepartment;
using Chula.Application.Features.ReferenceData.Departments.Commands.UpdateDepartment;
using Chula.Application.Features.ReferenceData.Departments.Queries.GetDepartments;
using Microsoft.AspNetCore.Mvc;

namespace Chula.API.Controllers;

public sealed class DepartmentsController : BaseController
{
    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<DepartmentDto>>> GetDepartments(
        [FromQuery] bool activeOnly = true,
        CancellationToken cancellationToken = default)
    {
        return Ok(await Mediator.Send(new GetDepartmentsQuery(activeOnly), cancellationToken));
    }

    [HttpPost]
    public async Task<ActionResult<ReferenceDataMutationResult>> CreateDepartment(
        [FromBody] CreateDepartmentCommand command,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(command, cancellationToken);
        return CreatedAtAction(nameof(GetDepartments), new { externalId = result.ExternalId }, result);
    }

    [HttpPut("{externalId:guid}")]
    public async Task<ActionResult<ReferenceDataMutationResult>> UpdateDepartment(
        Guid externalId,
        [FromBody] UpdateDepartmentRequest request,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(
            new UpdateDepartmentCommand(
                externalId,
                request.Code,
                request.NameTh,
                request.NameEn,
                request.IsActive),
            cancellationToken);
        return Ok(result);
    }

    [HttpDelete("{externalId:guid}")]
    public async Task<ActionResult<ReferenceDataMutationResult>> DeleteDepartment(
        Guid externalId,
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(new DeleteDepartmentCommand(externalId), cancellationToken);
        return Ok(result);
    }
}

public sealed record UpdateDepartmentRequest(
    string Code,
    string NameTh,
    string NameEn,
    bool IsActive);
