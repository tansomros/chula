using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Entities.Faculty;
using Chula.Domain.Entities.ReferenceData;
using Chula.Domain.Entities.Security;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Users.Commands.CreateUser;

[RequirePermission(PermissionConstants.Security.UsersManage)]
public sealed record CreateUserCommand(
    string LoginName,
    string Email,
    string DisplayNameTh,
    string DisplayNameEn,
    string Password,
    string RoleName,
    Guid? DepartmentExternalId = null,
    Guid? FacultyMemberExternalId = null,
    bool MustChangePassword = false) : IRequest<Guid>;

public sealed class CreateUserCommandHandler : IRequestHandler<CreateUserCommand, Guid>
{
    private readonly IChulaDbContext _context;
    private readonly IPasswordHasher _passwordHasher;

    public CreateUserCommandHandler(IChulaDbContext context, IPasswordHasher passwordHasher)
    {
        _context = context;
        _passwordHasher = passwordHasher;
    }

    public async Task<Guid> Handle(CreateUserCommand request, CancellationToken cancellationToken)
    {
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

        var entity = new UserAccount(
            request.LoginName,
            request.Email,
            request.DisplayNameTh,
            request.DisplayNameEn,
            _passwordHasher.HashPassword(request.Password),
            request.RoleName,
            departmentId,
            facultyMemberId,
            request.MustChangePassword);

        _context.UserAccounts.Add(entity);
        await _context.SaveChangesAsync(cancellationToken);

        return entity.ExternalId;
    }
}
