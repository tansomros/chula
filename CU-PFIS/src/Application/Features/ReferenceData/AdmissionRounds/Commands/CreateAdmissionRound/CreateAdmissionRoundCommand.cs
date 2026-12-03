using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Common;
using Chula.Domain.Entities.ReferenceData;
using Chula.Domain.Enums.ReferenceData;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AdmissionRounds.Commands.CreateAdmissionRound;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record CreateAdmissionRoundCommand(
    string Code,
    string NameTh,
    string NameEn,
    AdmissionRoundTier Tier,
    Guid? ParentExternalId = null,
    int SortOrder = 0) : IRequest<Guid>;

public sealed class CreateAdmissionRoundCommandHandler
    : IRequestHandler<CreateAdmissionRoundCommand, Guid>
{
    private readonly IChulaDbContext _context;

    public CreateAdmissionRoundCommandHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<Guid> Handle(
        CreateAdmissionRoundCommand request,
        CancellationToken cancellationToken)
    {
        int? parentId = null;
        if (request.ParentExternalId.HasValue)
        {
            var parent = await _context.AdmissionRounds
                .FirstOrDefaultAsync(x => x.ExternalId == request.ParentExternalId.Value, cancellationToken)
                ?? throw new NotFoundException(nameof(AdmissionRound), request.ParentExternalId.Value);

            if (parent.Tier != AdmissionRoundTier.Tier1Category)
            {
                throw new DomainException("รอบรับเข้าย่อยต้องสังกัดหมวดรอบหลัก (Tier 1) เท่านั้น (Tier 2 sub-rounds must reference a Tier 1 category).");
            }

            parentId = parent.Id;
        }

        var entity = new AdmissionRound(
            request.Code,
            request.NameTh,
            request.NameEn,
            request.Tier,
            parentId,
            request.SortOrder);

        _context.AdmissionRounds.Add(entity);
        await _context.SaveChangesAsync(cancellationToken);

        return entity.ExternalId;
    }
}
