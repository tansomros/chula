using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Security;
using Chula.Application.Features.Security.Auth.Commands.ChangePassword;
using Chula.Application.Features.Security.Auth.Commands.Login;
using Chula.Application.Features.Security.Auth.Queries.GetCurrentUser;
using Chula.Application.Features.Security.Roles.Commands.UpdateRolePermissions;
using Chula.Application.Features.Security.Roles.Queries.GetPermissions;
using Chula.Application.Features.Security.Roles.Queries.GetRoles;
using Chula.Application.Features.Security.Users.Commands.CreateUser;
using Chula.Application.Features.Security.Users.Commands.DeleteUser;
using Chula.Application.Features.Security.Users.Commands.UpdateUser;
using Chula.Application.Features.Security.Users.Queries.GetUsers;
using Chula.Domain.Common;
using Microsoft.EntityFrameworkCore;
using NUnit.Framework;
using Shouldly;

namespace Chula.Application.FunctionalTests.Features.Security;

[TestFixture]
public sealed class SecurityAuthAndRbacTests : FunctionalTestBase
{
    [Test]
    public async Task Login_WithSeededAdminAndInvalidPassword_ShouldIssueJwtOrReject()
    {
        var session = await SendAsync(new LoginCommand("admin", "Admin@1234"));

        session.AccessToken.ShouldNotBeNullOrWhiteSpace();
        session.AccessToken.Split('.').Length.ShouldBe(3);
        session.User.LoginName.ShouldBe("admin");
        session.User.RoleName.ShouldBe(RoleConstants.Admin);
        session.User.Permissions.ShouldContain(PermissionConstants.Security.UsersManage);
        session.User.Permissions.ShouldContain(PermissionConstants.Security.RolesManage);

        await Should.ThrowAsync<DomainException>(async () =>
            await SendAsync(new LoginCommand("admin", "WrongPassword!")));
    }

    [Test]
    public async Task UserCrud_ChangePassword_And_DeactivatedLoginProtection_ShouldWork()
    {
        var suffix = Guid.NewGuid().ToString("N")[..8];
        var login = $"staff.{suffix}";
        var email = $"{login}@pharm.chula.ac.th";

        var deptPp = await WithDbContextAsync(db => db.Departments.FirstAsync(d => d.Code == "PP"));

        var userId = await SendAsync(new CreateUserCommand(
            login,
            email,
            "เจ้าหน้าที่ทดสอบ",
            "Test Staff",
            "InitPass@123",
            RoleConstants.Staff,
            DepartmentExternalId: deptPp.ExternalId));

        // Login with new user
        var loginRes = await SendAsync(new LoginCommand(login, "InitPass@123"));
        loginRes.User.DepartmentExternalId.ShouldBe(deptPp.ExternalId);
        loginRes.User.Permissions.ShouldContain(PermissionConstants.Students.View);
        loginRes.User.Permissions.ShouldNotContain(PermissionConstants.Security.UsersManage);

        // GetCurrentUser & ChangePassword as that user
        CurrentUser.RunAs(
            userId.ToString(),
            login,
            RoleConstants.Staff,
            loginRes.User.Permissions.ToArray(),
            departmentExternalId: deptPp.ExternalId);

        var me = await SendAsync(new GetCurrentUserQuery());
        me.User.LoginName.ShouldBe(login);

        await SendAsync(new ChangePasswordCommand("InitPass@123", "UpdatedPass@456"));

        // Verify new password works
        var relogin = await SendAsync(new LoginCommand(login, "UpdatedPass@456"));
        relogin.AccessToken.ShouldNotBeNullOrWhiteSpace();

        // Non-admin cannot manage users or roles
        await Should.ThrowAsync<ForbiddenAccessException>(async () =>
            await SendAsync(new GetUsersQuery()));
        await Should.ThrowAsync<ForbiddenAccessException>(async () =>
            await SendAsync(new GetRolesQuery()));

        // Admin deactivates user -> login rejected
        CurrentUser.RunAsAdmin();
        await SendAsync(new UpdateUserCommand(
            userId,
            email,
            "เจ้าหน้าที่ทดสอบ (ปิด)",
            "Test Staff (Inactive)",
            RoleConstants.Staff,
            deptPp.ExternalId,
            null,
            IsActive: false));

        await Should.ThrowAsync<DomainException>(async () =>
            await SendAsync(new LoginCommand(login, "UpdatedPass@456")));

        // Delete user cleanly
        await SendAsync(new DeleteUserCommand(userId));
    }

    [Test]
    public async Task RolesAndPermissions_UpdateCustomRoleAndProtectAdminLockout_ShouldWork()
    {
        var catalog = await SendAsync(new GetPermissionsQuery());
        catalog.Count.ShouldBeGreaterThanOrEqualTo(20);

        var roles = await SendAsync(new GetRolesQuery());
        roles.ShouldContain(r => r.RoleName == RoleConstants.Admin);
        roles.ShouldContain(r => r.RoleName == RoleConstants.Staff);
        roles.ShouldContain(r => r.RoleName == RoleConstants.Faculty);

        // Protect Admin from locking itself out
        await Should.ThrowAsync<DomainException>(async () =>
            await SendAsync(new UpdateRolePermissionsCommand(
                RoleConstants.Admin,
                new[] { PermissionConstants.ReferenceData.View })));

        // Create/update custom role
        var customRole = $"Reviewer_{Guid.NewGuid():N}"[..16];
        var updated = await SendAsync(new UpdateRolePermissionsCommand(
            customRole,
            new[]
            {
                PermissionConstants.ReferenceData.View,
                PermissionConstants.Students.View
            }));

        updated.Count.ShouldBe(2);
        updated.ShouldContain(PermissionConstants.Students.View);
    }
}
