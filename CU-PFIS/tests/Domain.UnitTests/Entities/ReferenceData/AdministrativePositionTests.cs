using Chula.Domain.Entities.ReferenceData;
using NUnit.Framework;
using Shouldly;

namespace Chula.Domain.UnitTests.Entities.ReferenceData;

[TestFixture]
public class AdministrativePositionTests
{
    [Test]
    public void Constructor_WithValidFields_ShouldNormalizeCodeAndInitialize()
    {
        var pos = new AdministrativePosition(" assoc_dean ", "รองคณบดีฝ่ายวิชาการ", "Associate Dean for Academic Affairs", sortOrder: 2);

        pos.ExternalId.ShouldNotBe(Guid.Empty);
        pos.Code.ShouldBe("ASSOC_DEAN");
        pos.NameTh.ShouldBe("รองคณบดีฝ่ายวิชาการ");
        pos.NameEn.ShouldBe("Associate Dean for Academic Affairs");
        pos.SortOrder.ShouldBe(2);
        pos.IsActive.ShouldBeTrue();
    }

    [TestCase("")]
    [TestCase("   ")]
    public void Constructor_WhenCodeIsInvalid_ShouldThrowArgumentException(string invalidCode)
    {
        Should.Throw<ArgumentException>(() =>
            new AdministrativePosition(invalidCode, "คณบดี", "Dean"));
    }

    [Test]
    public void DeactivateAndActivate_ShouldToggleIsActive()
    {
        var pos = new AdministrativePosition("DEAN", "คณบดี", "Dean");

        pos.Deactivate();
        pos.IsActive.ShouldBeFalse();

        pos.Activate();
        pos.IsActive.ShouldBeTrue();
    }
}
