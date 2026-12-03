import { AbilityBuilder, createMongoAbility } from '@casl/ability'

export const ability = createMongoAbility([])

export function updateAbilityForPermissions(permissions = []) {
  const { can, rules } = new AbilityBuilder(createMongoAbility)

  for (const permission of permissions) {
    const dotIndex = permission.indexOf('.')
    if (dotIndex > 0 && dotIndex < permission.length - 1) {
      const subject = permission.slice(0, dotIndex)
      const action = permission.slice(dotIndex + 1)
      can(action, subject)
    }
  }

  ability.update(rules)
}
