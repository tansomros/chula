using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using Chula.Application.Common.Interfaces;
using Microsoft.Extensions.Options;

namespace Chula.Infrastructure.Security;

public sealed class JwtOptions
{
    public const string SectionName = "Jwt";

    public string Issuer { get; set; } = "CU-PFIS";

    public string Audience { get; set; } = "CU-PFIS-WebUI";

    public string SigningKey { get; set; } = "CU-PFIS-Dev-Only-Change-In-Production-Signing-Key-2026!!";

    public int ExpirationMinutes { get; set; } = 480;
}

/// <summary>
/// Standards-compliant RFC 7519 HS256 JWT token generator and validator using built-in .NET cryptography.
/// </summary>
public sealed class HmacJwtTokenService : IJwtTokenService
{
    private static readonly JsonSerializerOptions JsonOptions = new()
    {
        PropertyNamingPolicy = JsonNamingPolicy.CamelCase
    };

    private readonly JwtOptions _options;
    private readonly TimeProvider _timeProvider;

    public HmacJwtTokenService(IOptions<JwtOptions> options, TimeProvider timeProvider)
    {
        _options = options.Value;
        _timeProvider = timeProvider;
    }

    public JwtTokenResult GenerateToken(JwtTokenUserPayload user)
    {
        var now = _timeProvider.GetUtcNow();
        var expirationMinutes = Math.Clamp(_options.ExpirationMinutes, 15, 43_200);
        var expiresAt = now.AddMinutes(expirationMinutes);

        var header = Base64UrlEncode(Encoding.UTF8.GetBytes("""{"alg":"HS256","typ":"JWT"}"""));

        var payloadObj = new JwtPayloadModel
        {
            Iss = _options.Issuer,
            Aud = _options.Audience,
            Sub = user.UserId,
            UniqueName = user.LoginName,
            Role = user.RoleName,
            Permissions = user.Permissions.Distinct(StringComparer.OrdinalIgnoreCase).ToArray(),
            DepartmentExternalId = user.DepartmentExternalId?.ToString(),
            FacultyMemberExternalId = user.FacultyMemberExternalId?.ToString(),
            Iat = now.ToUnixTimeSeconds(),
            Exp = expiresAt.ToUnixTimeSeconds()
        };

        var payloadJson = JsonSerializer.Serialize(payloadObj, JsonOptions);
        var payload = Base64UrlEncode(Encoding.UTF8.GetBytes(payloadJson));

        var signingInput = $"{header}.{payload}";
        var signature = ComputeHmacSha256(signingInput);

        return new JwtTokenResult($"{signingInput}.{signature}", expiresAt);
    }

    public JwtValidatedPrincipal? ValidateToken(string token)
    {
        if (string.IsNullOrWhiteSpace(token))
        {
            return null;
        }

        var segments = token.Split('.');
        if (segments.Length != 3)
        {
            return null;
        }

        var signingInput = $"{segments[0]}.{segments[1]}";
        var expectedSignature = ComputeHmacSha256(signingInput);
        var providedBytes = Encoding.ASCII.GetBytes(segments[2]);
        var expectedBytes = Encoding.ASCII.GetBytes(expectedSignature);

        if (providedBytes.Length != expectedBytes.Length ||
            !CryptographicOperations.FixedTimeEquals(providedBytes, expectedBytes))
        {
            return null;
        }

        try
        {
            var payloadJson = Encoding.UTF8.GetString(Base64UrlDecode(segments[1]));
            var payload = JsonSerializer.Deserialize<JwtPayloadModel>(payloadJson, JsonOptions);
            if (payload is null ||
                string.IsNullOrWhiteSpace(payload.Sub) ||
                string.IsNullOrWhiteSpace(payload.UniqueName) ||
                string.IsNullOrWhiteSpace(payload.Role))
            {
                return null;
            }

            if (!string.Equals(payload.Iss, _options.Issuer, StringComparison.Ordinal) ||
                !string.Equals(payload.Aud, _options.Audience, StringComparison.Ordinal))
            {
                return null;
            }

            var nowUnix = _timeProvider.GetUtcNow().ToUnixTimeSeconds();
            if (payload.Exp <= nowUnix)
            {
                return null;
            }

            Guid? deptId = Guid.TryParse(payload.DepartmentExternalId, out var parsedDept) ? parsedDept : null;
            Guid? facultyId = Guid.TryParse(payload.FacultyMemberExternalId, out var parsedFac) ? parsedFac : null;

            return new JwtValidatedPrincipal(
                payload.Sub,
                payload.UniqueName,
                payload.Role,
                payload.Permissions ?? Array.Empty<string>(),
                deptId,
                facultyId);
        }
        catch
        {
            return null;
        }
    }

    private string ComputeHmacSha256(string signingInput)
    {
        var keyBytes = Encoding.UTF8.GetBytes(_options.SigningKey);
        var inputBytes = Encoding.UTF8.GetBytes(signingInput);
        var hash = HMACSHA256.HashData(keyBytes, inputBytes);
        return Base64UrlEncode(hash);
    }

    private static string Base64UrlEncode(byte[] input)
    {
        return Convert.ToBase64String(input)
            .TrimEnd('=')
            .Replace('+', '-')
            .Replace('/', '_');
    }

    private static byte[] Base64UrlDecode(string input)
    {
        var padded = input.Replace('-', '+').Replace('_', '/');
        switch (padded.Length % 4)
        {
            case 2: padded += "=="; break;
            case 3: padded += "="; break;
        }
        return Convert.FromBase64String(padded);
    }

    private sealed class JwtPayloadModel
    {
        public string Iss { get; set; } = string.Empty;
        public string Aud { get; set; } = string.Empty;
        public string Sub { get; set; } = string.Empty;
        public string UniqueName { get; set; } = string.Empty;
        public string Role { get; set; } = string.Empty;
        public string[]? Permissions { get; set; }
        public string? DepartmentExternalId { get; set; }
        public string? FacultyMemberExternalId { get; set; }
        public long Iat { get; set; }
        public long Exp { get; set; }
    }
}
