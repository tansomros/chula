using Chula.Domain.Common;
using Chula.Domain.Entities.Security;
using NUnit.Framework;
using Shouldly;

namespace Chula.Domain.UnitTests.Entities.Security;

[TestFixture]
public class UserAccountTests
{
    [Test]
    public void Constructor_WithValidFields_ShouldNormalizeLoginNameAndEmail()
    {
        var user = new UserAccount(
            " admin ",
            " Admin@Pharm.Chula.AC.TH ",
            "ผู้ดูแลระบบ",
            "System Admin",
            "hashed-password",
            "Admin");

        user.ExternalId.ShouldNotBe(Guid.Empty);
        user.LoginName.ShouldBe("admin");
        user.Email.ShouldBe("admin@pharm.chula.ac.th");
        user.RoleName.ShouldBe("Admin");
        user.IsActive.ShouldBeTrue();
    }

    [Test]
    public void Constructor_WithShortLoginName_ShouldThrowDomainException()
    {
        Should.Throw<DomainException>(() =>
            new UserAccount("ab", "a@pharm.chula.ac.th", "ชื่อ", "Name", "hash", "Staff"));
    }

    [Test]
    public void Constructor_WithInvalidEmail_ShouldThrowDomainException()
    {
        Should.Throw<DomainException>(() =>
            new UserAccount("staff01", "not-an-email", "ชื่อ", "Name", "hash", "Staff"));
    }

    [Test]
    public void RecordLoginAndDeactivate_ShouldUpdateState()
    {
        var user = new UserAccount("staff01", "staff01@pharm.chula.ac.th", "จนท.", "Staff", "hash", "Staff");
        var now = new DateTimeOffset(2026, 12, 2, 11, 0, 0, TimeSpan.Zero);

        user.RecordLogin(now);
        user.LastLoginAt.ShouldBe(now);

        user.Deactivate();
        user.IsActive.ShouldBeFalse();

        user.Activate();
        user.IsActive.ShouldBeTrue();
    }
}
