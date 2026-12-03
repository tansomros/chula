using FluentValidation;

namespace Chula.Application.Features.Security.Auth.Commands.Login;

public sealed class LoginValidator : AbstractValidator<LoginCommand>
{
    public LoginValidator()
    {
        RuleFor(x => x.LoginNameOrEmail)
            .NotEmpty()
            .WithMessage("กรุณากรอกชื่อผู้ใช้งานหรืออีเมล (Username or email is required).");

        RuleFor(x => x.Password)
            .NotEmpty()
            .WithMessage("กรุณากรอกรหัสผ่าน (Password is required).");
    }
}
