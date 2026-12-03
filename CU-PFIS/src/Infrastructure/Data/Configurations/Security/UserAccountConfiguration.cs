using Chula.Domain.Entities.Security;
using Chula.Infrastructure.Data.Configurations.Common;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Chula.Infrastructure.Data.Configurations.Security;

public sealed class UserAccountConfiguration : IEntityTypeConfiguration<UserAccount>
{
    public void Configure(EntityTypeBuilder<UserAccount> builder)
    {
        builder.ConfigureEntityBase();
        builder.ConfigureSoftDelete();
        builder.ConfigureActiveFlag();

        builder.Property(x => x.LoginName)
            .IsRequired()
            .HasMaxLength(100);

        builder.HasIndex(x => x.LoginName)
            .IsUnique();

        builder.Property(x => x.Email)
            .IsRequired()
            .HasMaxLength(200);

        builder.HasIndex(x => x.Email)
            .IsUnique();

        builder.Property(x => x.DisplayNameTh)
            .IsRequired()
            .HasMaxLength(200);

        builder.Property(x => x.DisplayNameEn)
            .IsRequired()
            .HasMaxLength(200);

        builder.Property(x => x.PasswordHash)
            .IsRequired()
            .HasMaxLength(500);

        builder.Property(x => x.RoleName)
            .IsRequired()
            .HasMaxLength(80);

        builder.Property(x => x.MustChangePassword)
            .IsRequired()
            .HasDefaultValue(false);

        builder.HasOne(x => x.Department)
            .WithMany()
            .HasForeignKey(x => x.DepartmentId)
            .OnDelete(DeleteBehavior.SetNull);

        builder.HasOne(x => x.FacultyMember)
            .WithMany()
            .HasForeignKey(x => x.FacultyMemberId)
            .OnDelete(DeleteBehavior.SetNull);
    }
}
