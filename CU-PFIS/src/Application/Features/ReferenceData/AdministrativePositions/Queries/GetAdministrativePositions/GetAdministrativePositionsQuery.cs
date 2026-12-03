using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AdministrativePositions.Queries.GetAdministrativePositions;

[RequirePermission(PermissionConstants.ReferenceData.View)]
public sealed record GetAdministrativePositionsQuery(bool ActiveOnly = true)
    : IRequest<IReadOnlyList<AdministrativePositionDto>>;

public sealed record AdministrativePositionDto(
    Guid ExternalId,
    string Code,
    string NameTh,
    string NameEn,
    int SortOrder,
    bool IsActive);

public sealed class GetAdministrativePositionsQueryHandler
    : IRequestHandler<GetAdministrativePositionsQuery, IReadOnlyList<AdministrativePositionDto>>
{
    private readonly IChulaDbContext _context;

    public GetAdministrativePositionsQueryHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<IReadOnlyList<AdministrativePositionDto>> Handle(
        GetAdministrativePositionsQuery request,
        CancellationToken cancellationToken)
    {
        var query = _context.AdministrativePositions.AsNoTracking();
        if (request.ActiveOnly)
        {
            query = query.Where(x => x.IsActive);
        }

        return await query
            .OrderBy(x => x.SortOrder)
            .ThenBy(x => x.Code)
            .Select(x => new AdministrativePositionDto(
                x.ExternalId,
                x.Code,
                x.NameTh,
                x.NameEn,
                x.SortOrder,
                x.IsActive))
            .ToListAsync(cancellationToken);
    }
}
