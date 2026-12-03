using Chula.Domain.Entities.ReferenceData;
using NUnit.Framework;
using Shouldly;

namespace Chula.Domain.UnitTests.Entities.ReferenceData;

[TestFixture]
public class PrefixTests
{
    [Test]
    public void Constructor_WithValidFields_ShouldNormalizeCodeAndInitialize()
    {
        var prefix = new Prefix(" dr_pharm ", "ดร.ภก.", "Dr. Pharm.", isStudent: false, isTeacher: true, isPreceptor: true, sortOrder: 5);

        prefix.ExternalId.ShouldNotBe(Guid.Empty);
        prefix.Code.ShouldBe("DR_PHARM");
        prefix.NameTh.ShouldBe("ดร.ภก.");
        prefix.NameEn.ShouldBe("Dr. Pharm.");
        prefix.IsStudent.ShouldBeFalse();
        prefix.IsTeacher.ShouldBeTrue();
        prefix.IsPreceptor.ShouldBeTrue();
        prefix.SortOrder.ShouldBe(5);
        prefix.IsActive.ShouldBeTrue();
        prefix.CuppepRecordId.ShouldBeNull();
    }

    [TestCase("")]
    [TestCase("   ")]
    public void Constructor_WhenCodeIsInvalid_ShouldThrowArgumentException(string invalidCode)
    {
        Should.Throw<ArgumentException>(() =>
            new Prefix(invalidCode, "นาย", "Mr."));
    }

    [Test]
    public void Constructor_WhenSortOrderNegative_ShouldThrowArgumentException()
    {
        Should.Throw<ArgumentException>(() =>
            new Prefix("MR", "นาย", "Mr.", sortOrder: -1));
    }

    [Test]
    public void MarkSyncedToCuppep_WithValidId_ShouldStoreCuppepRecordIdAndTimestamp()
    {
        var prefix = new Prefix("MR", "นาย", "Mr.");
        var syncedAt = new DateTimeOffset(2026, 12, 1, 10, 0, 0, TimeSpan.Zero);

        prefix.MarkSyncedToCuppep(42, syncedAt);

        prefix.CuppepRecordId.ShouldBe(42);
        prefix.LastSyncedToCuppepAt.ShouldBe(syncedAt);
    }

    [Test]
    public void MarkSyncedToCuppep_WithNonPositiveId_ShouldThrowArgumentException()
    {
        var prefix = new Prefix("MR", "นาย", "Mr.");

        Should.Throw<ArgumentException>(() =>
            prefix.MarkSyncedToCuppep(0, DateTimeOffset.UtcNow));
    }
}
