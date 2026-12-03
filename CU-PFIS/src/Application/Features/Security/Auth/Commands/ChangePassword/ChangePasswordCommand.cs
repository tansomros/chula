using Chula.Application.Common.Interfaces;
using Chula.Domain.Common;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Auth.Commands.ChangePassword;

public sealed record ChangePasswordCommand(
    string CurrentPassword,
    string NewPassword) : IRequest;

public sealed class ChangePasswordCommandHandler : IRequestHandler<ChangePasswordCommand>
{
    private readonly IChulaDbContext _context;
    private readonly ICurrentUserService _currentUser;
    private readonly IPasswordHasher _passwordHasher;

    public ChangePasswordCommandHandler(
        IChulaDbContext context,
        ICurrentUserService currentUser,
        IPasswordHasher passwordHasher)
    {
        _context = context;
        _currentUser = currentUser;
        _passwordHasher = passwordHasher;
    }

    public async Task Handle(ChangePasswordCommand request, CancellationToken cancellationToken)
    {
        if (string.IsNullOrWhiteSpace(_currentUser.UserId))
        {
            throw new UnauthorizedAccessException();
        }

        Domain.Entities.Security.UserAccount? user = null;
        if (Guid.TryParse(_currentUser.UserId, out var externalId))
        {
            user = await _context.UserAccounts.FirstOrDefaultAsync(x => x.ExternalId == externalId, cancellationToken);
        }

        if (user is null && !string.IsNullOrWhiteSpace(_currentUser.LoginName))
        {
            var login = _currentUser.LoginName.Trim().ToLowerInvariant();
            user = await _context.UserAccounts.FirstOrDefaultAsync(x => x.LoginName == login, cancellationToken);
        }

        if (user is null || !user.IsActive)
        {
            throw new UnauthorizedAccessException();
        }

        if (!_passwordHasher.VerifyPassword(request.CurrentPassword, user.PasswordHash))
        {
            throw new DomainException("รหัสผ่านปัจจุบันไม่ถูกต้อง (Current password is incorrect).");
        }

        user.SetPasswordHash(_passwordHasher.HashPassword(request.NewPassword), mustChangePassword: false);
        await _context.SaveChangesAsync(cancellationToken);
    }
}
