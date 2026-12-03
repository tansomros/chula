using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Entities.Faculty;
using Chula.Domain.Entities.ReferenceData;
using Chula.Domain.Entities.Security;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Users.Commands.UpdateUser;

[RequirePermission(PermissionConstants.Security.UsersManage)]
public sealed record UpdateUserCommand(
    Guid ExternalId,
    string Email,
    string DisplayNameTh,
    string DisplayNameEn,
    string RoleName,
    Guid? DepartmentExternalId,
    Guid? FacultyMemberExternalId,
    bool IsActive,
    string? NewPassword = null,
    bool MustChangePassword = false) : IRequest<Guid>;

public sealed class UpdateUserCommandHandler : IRequestHandler<UpdateUserCommand, Guid>
{
    private readonly IChulaDbContext _context;
    private readonly IPasswordHasher _passwordHasher;

    public UpdateUserCommandHandler(IChulaDbContext context, IPasswordHasher passwordHasher)
    {
        _context = context;
        _passwordHasher = passwordHasher;
    }

    public async Task<Guid> Handle(UpdateUserCommand request, CancellationToken cancellationToken)
    {
        var entity = await _context.UserAccounts
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(UserAccount), request.ExternalId);

        int? departmentId = null;
        if (request.DepartmentExternalId.HasValue)
        {
            var dept = await _context.Departments
                .FirstOrDefaultAsync(x => x.ExternalId == request.DepartmentExternalId.Value, cancellationToken)
                ?? throw new NotFoundException(nameof(Department), request.DepartmentExternalId.Value);
            departmentId = dept.Id;
        }

        int? facultyMemberId = null;
        if (request.FacultyMemberExternalId.HasValue)
        {
            var fac = await _context.FacultyMembers
                .FirstOrDefaultAsync(x => x.ExternalId == request.FacultyMemberExternalId.Value, cancellationToken)
                ?? throw new NotFoundException(nameof(FacultyMember), request.FacultyMemberExternalId.Value);
            facultyMemberId = fac.Id;
        }

        entity.UpdateProfile(
            request.Email,
            request.DisplayNameTh,
            request.DisplayNameEn,
            request.RoleName,
            departmentId,
            facultyMemberId);

        if (!string.IsNullOrWhiteSpace(request.NewPassword))
        {
            entity.SetPasswordHash(_passwordHasher.HashPassword(request.NewPassword), request.MustChangePassword);
        }

        if (request.IsActive) entity.Activate();
        else entity.Deactivate();

        await _context.SaveChangesAsync(cancellationToken);
        return entity.ExternalId;
    }
}
