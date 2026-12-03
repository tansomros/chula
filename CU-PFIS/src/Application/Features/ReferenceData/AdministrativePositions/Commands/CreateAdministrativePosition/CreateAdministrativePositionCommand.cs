using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Entities.ReferenceData;
using MediatR;

namespace Chula.Application.Features.ReferenceData.AdministrativePositions.Commands.CreateAdministrativePosition;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record CreateAdministrativePositionCommand(
    string Code,
    string NameTh,
    string NameEn,
    int SortOrder = 0) : IRequest<Guid>;

public sealed class CreateAdministrativePositionCommandHandler
    : IRequestHandler<CreateAdministrativePositionCommand, Guid>
{
    private readonly IChulaDbContext _context;

    public CreateAdministrativePositionCommandHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<Guid> Handle(
        CreateAdministrativePositionCommand request,
        CancellationToken cancellationToken)
    {
        var entity = new AdministrativePosition(
            request.Code,
            request.NameTh,
            request.NameEn,
            request.SortOrder);

        _context.AdministrativePositions.Add(entity);
        await _context.SaveChangesAsync(cancellationToken);

        return entity.ExternalId;
    }
}
