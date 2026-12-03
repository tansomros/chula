using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.Prefixes.Queries.GetPrefixes;

[RequirePermission(PermissionConstants.ReferenceData.View)]
public sealed record GetPrefixesQuery(bool ActiveOnly = true)
    : IRequest<IReadOnlyList<PrefixDto>>;

public sealed record PrefixDto(
    Guid ExternalId,
    string Code,
    string NameTh,
    string NameEn,
    bool IsStudent,
    bool IsTeacher,
    bool IsPreceptor,
    int SortOrder,
    bool IsActive,
    int? CuppepRecordId,
    DateTimeOffset? LastSyncedToCuppepAt);

public sealed class GetPrefixesQueryHandler
    : IRequestHandler<GetPrefixesQuery, IReadOnlyList<PrefixDto>>
{
    private readonly IChulaDbContext _context;

    public GetPrefixesQueryHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<IReadOnlyList<PrefixDto>> Handle(
        GetPrefixesQuery request,
        CancellationToken cancellationToken)
    {
        var query = _context.Prefixes.AsNoTracking();
        if (request.ActiveOnly)
        {
            query = query.Where(x => x.IsActive);
        }

        return await query
            .OrderBy(x => x.SortOrder)
            .ThenBy(x => x.Code)
            .Select(x => new PrefixDto(
                x.ExternalId,
                x.Code,
                x.NameTh,
                x.NameEn,
                x.IsStudent,
                x.IsTeacher,
                x.IsPreceptor,
                x.SortOrder,
                x.IsActive,
                x.CuppepRecordId,
                x.LastSyncedToCuppepAt))
            .ToListAsync(cancellationToken);
    }
}
