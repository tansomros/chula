using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Common;
using Chula.Domain.Entities.ReferenceData;
using Chula.Domain.Enums.ReferenceData;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AdmissionRounds.Commands.UpdateAdmissionRound;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record UpdateAdmissionRoundCommand(
    Guid ExternalId,
    string Code,
    string NameTh,
    string NameEn,
    AdmissionRoundTier Tier,
    Guid? ParentExternalId,
    int SortOrder,
    bool IsActive) : IRequest<Guid>;

public sealed class UpdateAdmissionRoundCommandHandler
    : IRequestHandler<UpdateAdmissionRoundCommand, Guid>
{
    private readonly IChulaDbContext _context;

    public UpdateAdmissionRoundCommandHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<Guid> Handle(
        UpdateAdmissionRoundCommand request,
        CancellationToken cancellationToken)
    {
        var entity = await _context.AdmissionRounds
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(AdmissionRound), request.ExternalId);

        int? parentId = null;
        if (request.ParentExternalId.HasValue)
        {
            if (request.ParentExternalId.Value == entity.ExternalId)
            {
                throw new DomainException("ไม่สามารถกำหนดหมวดรอบรับเข้าเป็นหมวดแม่ของตนเองได้ (An admission round cannot be its own parent).");
            }

            var parent = await _context.AdmissionRounds
                .FirstOrDefaultAsync(x => x.ExternalId == request.ParentExternalId.Value, cancellationToken)
                ?? throw new NotFoundException(nameof(AdmissionRound), request.ParentExternalId.Value);

            if (parent.Tier != AdmissionRoundTier.Tier1Category)
            {
                throw new DomainException("รอบรับเข้าย่อยต้องสังกัดหมวดรอบหลัก (Tier 1) เท่านั้น (Tier 2 sub-rounds must reference a Tier 1 category).");
            }

            parentId = parent.Id;
        }

        entity.Update(request.Code, request.NameTh, request.NameEn, request.Tier, parentId, request.SortOrder);
        if (request.IsActive) entity.Activate();
        else entity.Deactivate();

        await _context.SaveChangesAsync(cancellationToken);
        return entity.ExternalId;
    }
}
