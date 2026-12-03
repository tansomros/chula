using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Common;
using Chula.Domain.Entities.Security;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Users.Commands.DeleteUser;

[RequirePermission(PermissionConstants.Security.UsersManage)]
public sealed record DeleteUserCommand(Guid ExternalId) : IRequest;

public sealed class DeleteUserCommandHandler : IRequestHandler<DeleteUserCommand>
{
    private readonly IChulaDbContext _context;
    private readonly ICurrentUserService _currentUser;

    public DeleteUserCommandHandler(IChulaDbContext context, ICurrentUserService currentUser)
    {
        _context = context;
        _currentUser = currentUser;
    }

    public async Task Handle(DeleteUserCommand request, CancellationToken cancellationToken)
    {
        var entity = await _context.UserAccounts
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(UserAccount), request.ExternalId);

        if (string.Equals(_currentUser.UserId, entity.ExternalId.ToString(), StringComparison.OrdinalIgnoreCase) ||
            string.Equals(_currentUser.LoginName, entity.LoginName, StringComparison.OrdinalIgnoreCase))
        {
            throw new DomainException("ไม่สามารถลบบัญชีผู้ใช้งานที่กำลังเข้าสู่ระบบอยู่ได้ (Cannot delete your own currently logged-in account).");
        }

        if (string.Equals(entity.RoleName, RoleConstants.Admin, StringComparison.OrdinalIgnoreCase))
        {
            var otherActiveAdmins = await _context.UserAccounts.CountAsync(
                x => x.RoleName == RoleConstants.Admin && x.IsActive && x.Id != entity.Id,
                cancellationToken);
            if (otherActiveAdmins == 0)
            {
                throw new DomainException("ไม่สามารถลบผู้ดูแลระบบ (Admin) คนสุดท้ายในระบบได้ (Cannot delete the last active Admin account).");
            }
        }

        entity.Deactivate();
        _context.UserAccounts.Remove(entity);
        await _context.SaveChangesAsync(cancellationToken);
    }
}
