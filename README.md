# okta-api

An unofficial interface for the Okta API. Not affiliated with or endorsed by Okta.

An unofficial interface for the Okta Admin Management API. Not affiliated with Okta.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/okta-api", branch: "main")`
- `.product(name: "Okta", package: "okta-api")`
- `.product(name: "Okta HTTP Client", package: "okta-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Okta Test Support", package: "okta-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Okta` (library)
- `Okta HTTP Client` (library)
- `Okta Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Okta

- `Okta.Access` (enum)
- `Okta.Access.Token` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages.Error` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages.Error.Customized` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages.Error.Default` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages.Error.Preview` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages.SignIn` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages.SignIn.Customized` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages.SignIn.Default` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages.SignIn.Preview` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages.SignIn.WidgetVersions` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages.SignOut` (struct)
- `Okta.Path.Api.V1.BrandsStep.Pages.SignOut.Customized` (struct)
- `Okta.Path.Api.V1.BrandsStep.Templates` (struct)
- `Okta.Path.Api.V1.BrandsStep.Templates.Email` (struct)
- `Okta.Path.Api.V1.BrandsStep.Templates.EmailStep` (struct)
- `Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.Customizations` (struct)
- `Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.CustomizationsStep` (struct)
- `Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.CustomizationsStep.Preview` (struct)
- `Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.DefaultContent` (struct)
- `Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.DefaultContent.Preview` (struct)
- `Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.Settings` (struct)
- `Okta.Path.Api.V1.BrandsStep.Themes` (struct)
- `Okta.Path.Api.V1.BrandsStep.ThemesStep` (struct)
- `Okta.Path.Api.V1.BrandsStep.ThemesStep.BackgroundImage` (struct)
- `Okta.Path.Api.V1.BrandsStep.ThemesStep.Favicon` (struct)
- `Okta.Path.Api.V1.BrandsStep.ThemesStep.Logo` (struct)
- `Okta.Path.Api.V1.BrandsStep.WellKnownUris` (struct)
- `Okta.Path.Api.V1.BrandsStep.WellKnownUrisStep` (struct)
- `Okta.Path.Api.V1.BrandsStep.WellKnownUrisStep.Customized` (struct)
- `Okta.Path.Api.V1.CaptchasStep` (struct)
- `Okta.Path.Api.V1.DeviceAssurancesStep` (struct)
- `Okta.Path.Api.V1.DeviceIntegrationsStep` (struct)
- `Okta.Path.Api.V1.DeviceIntegrationsStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.DeviceIntegrationsStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.DeviceIntegrationsStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.DevicePostureChecksStep` (struct)
- `Okta.Path.Api.V1.DevicesStep` (struct)
- `Okta.Path.Api.V1.DevicesStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.DevicesStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.DevicesStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.DevicesStep.Lifecycle.Suspend` (struct)
- `Okta.Path.Api.V1.DevicesStep.Lifecycle.Unsuspend` (struct)
- `Okta.Path.Api.V1.DevicesStep.OsAccounts` (struct)
- `Okta.Path.Api.V1.DevicesStep.OsAccountsStep` (struct)
- `Okta.Path.Api.V1.DevicesStep.Users` (struct)
- `Okta.Path.Api.V1.DirectoriesStep` (struct)
- `Okta.Path.Api.V1.DirectoriesStep.Groups` (struct)
- `Okta.Path.Api.V1.DirectoriesStep.Groups.Modify` (struct)
- `Okta.Path.Api.V1.DirectoriesStep.GroupsStep` (struct)
- `Okta.Path.Api.V1.DirectoriesStep.GroupsStep.Query` (struct)
- `Okta.Path.Api.V1.DirectoriesStep.GroupsStep.QueryStep` (struct)
- `Okta.Path.Api.V1.DomainsStep` (struct)
- `Okta.Path.Api.V1.DomainsStep.Certificate` (struct)
- `Okta.Path.Api.V1.EmailDomainsStep` (struct)
- `Okta.Path.Api.V1.EmailServersStep` (struct)
- `Okta.Path.Api.V1.EventHooksStep` (struct)
- `Okta.Path.Api.V1.EventHooksStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.EventHooksStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.EventHooksStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.EventHooksStep.Lifecycle.Verify` (struct)
- `Okta.Path.Api.V1.FeatureLifecycle` (struct)
- `Okta.Path.Api.V1.FeaturesStep` (struct)
- `Okta.Path.Api.V1.FeaturesStep.Dependencies` (struct)
- `Okta.Path.Api.V1.FeaturesStep.Dependents` (struct)
- `Okta.Path.Api.V1.FirstPartyAppSettingsStep` (struct)
- `Okta.Path.Api.V1.GroupsStep` (struct)
- `Okta.Path.Api.V1.GroupsStep.Apps` (struct)
- `Okta.Path.Api.V1.GroupsStep.Owners` (struct)
- `Okta.Path.Api.V1.GroupsStep.OwnersStep` (struct)
- `Okta.Path.Api.V1.GroupsStep.Roles` (struct)
- `Okta.Path.Api.V1.GroupsStep.RolesStep` (struct)
- `Okta.Path.Api.V1.GroupsStep.RolesStep.Targets` (struct)
- `Okta.Path.Api.V1.GroupsStep.RolesStep.Targets.Catalog` (struct)
- `Okta.Path.Api.V1.GroupsStep.RolesStep.Targets.Catalog.App` (struct)
- `Okta.Path.Api.V1.GroupsStep.RolesStep.Targets.Catalog.AppInstance` (struct)
- `Okta.Path.Api.V1.GroupsStep.RolesStep.Targets.Catalog.Apps` (struct)
- `Okta.Path.Api.V1.GroupsStep.RolesStep.Targets.Group` (struct)
- `Okta.Path.Api.V1.GroupsStep.RolesStep.Targets.Groups` (struct)
- `Okta.Path.Api.V1.GroupsStep.Users` (struct)
- `Okta.Path.Api.V1.GroupsStep.UsersStep` (struct)
- `Okta.Path.Api.V1.HookKeysStep` (struct)
- `Okta.Path.Api.V1.IdentitySourcesStep` (struct)
- `Okta.Path.Api.V1.IdentitySourcesStep.Groups` (struct)
- `Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep` (struct)
- `Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep.Membership` (struct)
- `Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep.MembershipStep` (struct)
- `Okta.Path.Api.V1.IdentitySourcesStep.Sessions` (struct)
- `Okta.Path.Api.V1.IdentitySourcesStep.SessionsStep` (struct)
- `Okta.Path.Api.V1.IdentitySourcesStep.Users` (struct)
- `Okta.Path.Api.V1.IdentitySourcesStep.UsersStep` (struct)
- `Okta.Path.Api.V1.IdpsStep` (struct)
- `Okta.Path.Api.V1.IdpsStep.Credentials` (struct)
- `Okta.Path.Api.V1.IdpsStep.Credentials.Csrs` (struct)
- `Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep` (struct)
- `Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep.Lifecycle.Publish` (struct)
- `Okta.Path.Api.V1.IdpsStep.Credentials.Keys` (struct)
- `Okta.Path.Api.V1.IdpsStep.Credentials.Keys.Active` (struct)
- `Okta.Path.Api.V1.IdpsStep.Credentials.Keys.Generate` (struct)
- `Okta.Path.Api.V1.IdpsStep.Credentials.KeysStep` (struct)
- `Okta.Path.Api.V1.IdpsStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.IdpsStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.IdpsStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.IdpsStep.Users` (struct)
- `Okta.Path.Api.V1.IdpsStep.UsersStep` (struct)
- `Okta.Path.Api.V1.IdpsStep.UsersStep.Credentials` (struct)
- `Okta.Path.Api.V1.IdpsStep.UsersStep.Credentials.Tokens` (struct)
- `Okta.Path.Api.V1.InlineHooksStep` (struct)
- `Okta.Path.Api.V1.InlineHooksStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.InlineHooksStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.InlineHooksStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.LogStreamsStep` (struct)
- `Okta.Path.Api.V1.LogStreamsStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.LogStreamsStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.LogStreamsStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.MappingsStep` (struct)
- `Okta.Path.Api.V1.PoliciesStep` (struct)
- `Okta.Path.Api.V1.PoliciesStep.App` (struct)
- `Okta.Path.Api.V1.PoliciesStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.PoliciesStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.PoliciesStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.PoliciesStep.Mappings` (struct)
- `Okta.Path.Api.V1.PoliciesStep.MappingsStep` (struct)
- `Okta.Path.Api.V1.PoliciesStep.Rules` (struct)
- `Okta.Path.Api.V1.PoliciesStep.RulesStep` (struct)
- `Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.PrincipalRateLimitsStep` (struct)
- `Okta.Path.Api.V1.PushProvidersStep` (struct)
- `Okta.Path.Api.V1.RealmAssignmentsStep` (struct)
- `Okta.Path.Api.V1.RealmAssignmentsStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.RealmAssignmentsStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.RealmAssignmentsStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.RealmsStep` (struct)
- `Okta.Path.Api.V1.RolesStep` (struct)
- `Okta.Path.Api.V1.RolesStep.Subscriptions` (struct)
- `Okta.Path.Api.V1.RolesStep.SubscriptionsStep` (struct)
- `Okta.Path.Api.V1.SecurityEventsProvidersStep` (struct)
- `Okta.Path.Api.V1.SecurityEventsProvidersStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.SecurityEventsProvidersStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.SecurityEventsProvidersStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.SessionsStep` (struct)
- `Okta.Path.Api.V1.SessionsStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.SessionsStep.Lifecycle.Refresh` (struct)
- `Okta.Path.Api.V1.TelephonyProvidersStep` (struct)
- `Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.TelephonyProvidersStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.TrustedOriginsStep` (struct)
- `Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.TrustedOriginsStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.UsersStep` (struct)
- `Okta.Path.Api.V1.UsersStep.AppLinks` (struct)
- `Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments` (struct)
- `Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments.Phone` (struct)
- `Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments.Tac` (struct)
- `Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollmentsStep` (struct)
- `Okta.Path.Api.V1.UsersStep.Blocks` (struct)
- `Okta.Path.Api.V1.UsersStep.Classification` (struct)
- `Okta.Path.Api.V1.UsersStep.Clients` (struct)
- `Okta.Path.Api.V1.UsersStep.ClientsStep` (struct)
- `Okta.Path.Api.V1.UsersStep.ClientsStep.Grants` (struct)
- `Okta.Path.Api.V1.UsersStep.ClientsStep.Tokens` (struct)
- `Okta.Path.Api.V1.UsersStep.ClientsStep.TokensStep` (struct)
- `Okta.Path.Api.V1.UsersStep.Credentials` (struct)
- `Okta.Path.Api.V1.UsersStep.Credentials.ChangePassword` (struct)
- `Okta.Path.Api.V1.UsersStep.Credentials.ChangeRecoveryQuestion` (struct)
- `Okta.Path.Api.V1.UsersStep.Credentials.ForgotPassword` (struct)
- `Okta.Path.Api.V1.UsersStep.Credentials.ForgotPasswordRecoveryQuestion` (struct)
- `Okta.Path.Api.V1.UsersStep.Devices` (struct)
- `Okta.Path.Api.V1.UsersStep.Factors` (struct)
- `Okta.Path.Api.V1.UsersStep.Factors.Catalog` (struct)
- `Okta.Path.Api.V1.UsersStep.Factors.Questions` (struct)
- `Okta.Path.Api.V1.UsersStep.FactorsStep` (struct)
- `Okta.Path.Api.V1.UsersStep.FactorsStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.UsersStep.FactorsStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.UsersStep.FactorsStep.Transactions` (struct)
- `Okta.Path.Api.V1.UsersStep.FactorsStep.TransactionsStep` (struct)
- `Okta.Path.Api.V1.UsersStep.Grants` (struct)
- `Okta.Path.Api.V1.UsersStep.GrantsStep` (struct)
- `Okta.Path.Api.V1.UsersStep.Groups` (struct)
- `Okta.Path.Api.V1.UsersStep.Idps` (struct)
- `Okta.Path.Api.V1.UsersStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.UsersStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.UsersStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Api.V1.UsersStep.Lifecycle.ExpirePassword` (struct)
- `Okta.Path.Api.V1.UsersStep.Lifecycle.ExpirePasswordWithTempPassword` (struct)
- `Okta.Path.Api.V1.UsersStep.Lifecycle.Reactivate` (struct)
- `Okta.Path.Api.V1.UsersStep.Lifecycle.ResetFactors` (struct)
- `Okta.Path.Api.V1.UsersStep.Lifecycle.ResetPassword` (struct)
- `Okta.Path.Api.V1.UsersStep.Lifecycle.Suspend` (struct)
- `Okta.Path.Api.V1.UsersStep.Lifecycle.Unlock` (struct)
- `Okta.Path.Api.V1.UsersStep.Lifecycle.Unsuspend` (struct)
- `Okta.Path.Api.V1.UsersStep.LinkedObject` (struct)
- `Okta.Path.Api.V1.UsersStep.LinkedObjects` (struct)
- `Okta.Path.Api.V1.UsersStep.PrimaryUser` (struct)
- `Okta.Path.Api.V1.UsersStep.Risk` (struct)
- `Okta.Path.Api.V1.UsersStep.Roles` (struct)
- `Okta.Path.Api.V1.UsersStep.RolesStep` (struct)
- `Okta.Path.Api.V1.UsersStep.RolesStep.Governance` (struct)
- `Okta.Path.Api.V1.UsersStep.RolesStep.GovernanceStep` (struct)
- `Okta.Path.Api.V1.UsersStep.RolesStep.GovernanceStep.Resources` (struct)
- `Okta.Path.Api.V1.UsersStep.RolesStep.Targets` (struct)
- `Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog` (struct)
- `Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog.App` (struct)
- `Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog.AppInstance` (struct)
- `Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog.Apps` (struct)
- `Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Group` (struct)
- `Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Groups` (struct)
- `Okta.Path.Api.V1.UsersStep.Sessions` (struct)
- `Okta.Path.Api.V1.UsersStep.Subscriptions` (struct)
- `Okta.Path.Api.V1.UsersStep.SubscriptionsStep` (struct)
- `Okta.Path.Api.V1.ZonesStep` (struct)
- `Okta.Path.Api.V1.ZonesStep.Lifecycle` (struct)
- `Okta.Path.Api.V1.ZonesStep.Lifecycle.Activate` (struct)
- `Okta.Path.Api.V1.ZonesStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.AttackProtection` (struct)
- `Okta.Path.AttackProtection.Api` (struct)
- `Okta.Path.AttackProtection.Api.V1` (struct)
- `Okta.Path.AttackProtection.Api.V1.AuthenticatorSettings` (struct)
- `Okta.Path.AttackProtection.Api.V1.UserLockoutSettings` (struct)
- `Okta.Path.Integrations` (struct)
- `Okta.Path.Integrations.Api` (struct)
- `Okta.Path.Integrations.Api.V1` (struct)
- `Okta.Path.Integrations.Api.V1.ApiServices` (struct)
- `Okta.Path.Integrations.Api.V1.ApiServicesStep` (struct)
- `Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials` (struct)
- `Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.Secrets` (struct)
- `Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep` (struct)
- `Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle` (struct)
- `Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle.Activate` (struct)
- `Okta.Path.Integrations.Api.V1.ApiServicesStep.Credentials.SecretsStep.Lifecycle.Deactivate` (struct)
- `Okta.Path.Oauth2` (struct)
- `Okta.Path.Oauth2.V1` (struct)
- `Okta.Path.Oauth2.V1.Clients` (struct)
- `Okta.Path.Oauth2.V1.ClientsStep` (struct)
- `Okta.Path.Oauth2.V1.ClientsStep.Roles` (struct)
- `Okta.Path.Oauth2.V1.ClientsStep.RolesStep` (struct)
- `Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets` (struct)
- `Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog` (struct)
- `Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog.App` (struct)
- `Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog.AppInstance` (struct)
- `Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog.Apps` (struct)
- `Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Group` (struct)
- `Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Groups` (struct)
- `Okta.Path.PrivilegedAccess` (struct)
- `Okta.Path.PrivilegedAccess.Api` (struct)
- `Okta.Path.PrivilegedAccess.Api.V1` (struct)
- `Okta.Path.PrivilegedAccess.Api.V1.OktaServiceAccounts` (struct)
- `Okta.Path.PrivilegedAccess.Api.V1.OktaServiceAccountsStep` (struct)
- `Okta.Path.PrivilegedAccess.Api.V1.ServiceAccounts` (struct)
- `Okta.Path.PrivilegedAccess.Api.V1.ServiceAccountsStep` (struct)
- `Okta.Path.Security` (struct)
- `Okta.Path.Security.Api` (struct)
- `Okta.Path.Security.Api.V1` (struct)
- `Okta.Path.Security.Api.V1.SecurityEvents` (struct)
- `Okta.Path.WebauthnRegistration` (struct)
- `Okta.Path.WebauthnRegistration.Api` (struct)
- `Okta.Path.WebauthnRegistration.Api.V1` (struct)
- `Okta.Path.WebauthnRegistration.Api.V1.Activate` (struct)
- `Okta.Path.WebauthnRegistration.Api.V1.Enroll` (struct)
- `Okta.Path.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest` (struct)
- `Okta.Path.WebauthnRegistration.Api.V1.SendPin` (struct)
- `Okta.Path.WebauthnRegistration.Api.V1.Users` (struct)
- `Okta.Path.WebauthnRegistration.Api.V1.UsersStep` (struct)
- `Okta.Path.WebauthnRegistration.Api.V1.UsersStep.Enrollments` (struct)
- `Okta.Path.WebauthnRegistration.Api.V1.UsersStep.EnrollmentsStep` (struct)
- `Okta.Token` (struct)

### Okta_Calls_1

- `457` (generated declarations)

### Okta_Contracts_1

- `248` (generated declarations)

### Okta_Contracts_2

- `322` (generated declarations)

### Okta_Contracts_3

- `292` (generated declarations)

### Okta_Contracts_4

- `310` (generated declarations)

### Okta_Contracts_5

- `343` (generated declarations)

### Okta_Contracts_6

- `24` (generated declarations)

### Okta_Test_Support

- `OktaContracts.API.Laws` (enum)

### Okta_Types

- `459` (generated declarations)

### Okta_Types_1

- `784` (generated declarations)

### Okta_Types_2

- `616` (generated declarations)

## Operations

### `OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings`

- `get()`: `GET /attack-protection/api/v1/authenticator-settings`
- `replace(_:)`: `PUT /attack-protection/api/v1/authenticator-settings`

### `OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings`

- `get()`: `GET /attack-protection/api/v1/user-lockout-settings`
- `replace(_:)`: `PUT /attack-protection/api/v1/user-lockout-settings`

### `OktaContracts.API.Integrations.Api.V1.ApiServices`

- `list(_:)`: `GET /integrations/api/v1/api-services`
- `create(_:)`: `POST /integrations/api/v1/api-services`
- `get(apiServiceId:)`: `GET /integrations/api/v1/api-services/{apiServiceId}`
- `delete(apiServiceId:)`: `DELETE /integrations/api/v1/api-services/{apiServiceId}`

### `OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets`

- `list(apiServiceId:)`: `GET /integrations/api/v1/api-services/{apiServiceId}/credentials/secrets`
- `create(apiServiceId:)`: `POST /integrations/api/v1/api-services/{apiServiceId}/credentials/secrets`
- `delete(apiServiceId:secretId:)`: `DELETE /integrations/api/v1/api-services/{apiServiceId}/credentials/secrets/{secretId}`

### `OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle.Activate`

- `callAsFunction(apiServiceId:secretId:)`: `POST /integrations/api/v1/api-services/{apiServiceId}/credentials/secrets/{secretId}/lifecycle/activate`

### `OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle.Deactivate`

- `callAsFunction(apiServiceId:secretId:)`: `POST /integrations/api/v1/api-services/{apiServiceId}/credentials/secrets/{secretId}/lifecycle/deactivate`

### `OktaContracts.API.Oauth2.V1.Clients.Roles`

- `list(clientId:)`: `GET /oauth2/v1/clients/{clientId}/roles`
- `create(clientId:_:)`: `POST /oauth2/v1/clients/{clientId}/roles`
- `get(clientId:roleAssignmentId:)`: `GET /oauth2/v1/clients/{clientId}/roles/{roleAssignmentId}`
- `delete(clientId:roleAssignmentId:)`: `DELETE /oauth2/v1/clients/{clientId}/roles/{roleAssignmentId}`

### `OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps`

- `list(clientId:roleAssignmentId:_:)`: `GET /oauth2/v1/clients/{clientId}/roles/{roleAssignmentId}/targets/catalog/apps`
- `replace(clientId:roleAssignmentId:appName:)`: `PUT /oauth2/v1/clients/{clientId}/roles/{roleAssignmentId}/targets/catalog/apps/{appName}`
- `delete(clientId:roleAssignmentId:appName:)`: `DELETE /oauth2/v1/clients/{clientId}/roles/{roleAssignmentId}/targets/catalog/apps/{appName}`
- `replace(clientId:roleAssignmentId:appName:appId:)`: `PUT /oauth2/v1/clients/{clientId}/{roleAssignmentId}/targets/catalog/apps/{appName}/{appId}`
- `delete(clientId:roleAssignmentId:appName:appId:)`: `DELETE /oauth2/v1/clients/{clientId}/{roleAssignmentId}/targets/catalog/apps/{appName}/{appId}`

### `OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups`

- `list(clientId:roleAssignmentId:_:)`: `GET /oauth2/v1/clients/{clientId}/roles/{roleAssignmentId}/targets/groups`
- `replace(clientId:roleAssignmentId:groupId:)`: `PUT /oauth2/v1/clients/{clientId}/roles/{roleAssignmentId}/targets/groups/{groupId}`
- `delete(clientId:roleAssignmentId:groupId:)`: `DELETE /oauth2/v1/clients/{clientId}/roles/{roleAssignmentId}/targets/groups/{groupId}`

### `OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts`

- `list(_:)`: `GET /privileged-access/api/v1/okta-service-accounts`
- `create(_:)`: `POST /privileged-access/api/v1/okta-service-accounts`
- `get(id:)`: `GET /privileged-access/api/v1/okta-service-accounts/{id}`
- `update(id:_:)`: `PATCH /privileged-access/api/v1/okta-service-accounts/{id}`
- `delete(id:)`: `DELETE /privileged-access/api/v1/okta-service-accounts/{id}`

### `OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts`

- `list(_:)`: `GET /privileged-access/api/v1/service-accounts`
- `create(_:)`: `POST /privileged-access/api/v1/service-accounts`
- `get(id:)`: `GET /privileged-access/api/v1/service-accounts/{id}`
- `update(id:_:)`: `PATCH /privileged-access/api/v1/service-accounts/{id}`
- `delete(id:)`: `DELETE /privileged-access/api/v1/service-accounts/{id}`

### `OktaContracts.API.Security.Api.V1.SecurityEvents`

- `create(_:)`: `POST /security/api/v1/security-events`

### `OktaContracts.API.WebauthnRegistration.Api.V1.Activate`

- `callAsFunction(_:)`: `POST /webauthn-registration/api/v1/activate`

### `OktaContracts.API.WebauthnRegistration.Api.V1.Enroll`

- `callAsFunction(_:)`: `POST /webauthn-registration/api/v1/enroll`

### `OktaContracts.API.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest`

- `callAsFunction(_:)`: `POST /webauthn-registration/api/v1/initiate-fulfillment-request`

### `OktaContracts.API.WebauthnRegistration.Api.V1.SendPin`

- `callAsFunction(_:)`: `POST /webauthn-registration/api/v1/send-pin`

### `OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments`

- `list(userId:)`: `GET /webauthn-registration/api/v1/users/{userId}/enrollments`
- `delete(userId:authenticatorEnrollmentId:)`: `DELETE /webauthn-registration/api/v1/users/{userId}/enrollments/{authenticatorEnrollmentId}`
- `markError(userId:authenticatorEnrollmentId:)`: `POST /webauthn-registration/api/v1/users/{userId}/enrollments/{authenticatorEnrollmentId}/mark-error`

### `OktaContracts.API.WellKnown.AppAuthenticatorConfiguration`

- `list(_:)`: `GET /.well-known/app-authenticator-configuration`

### `OktaContracts.API.WellKnown.AppleAppSiteAssociation`

- `get()`: `GET /.well-known/apple-app-site-association`

### `OktaContracts.API.WellKnown.AssetlinksJson`

- `list()`: `GET /.well-known/assetlinks.json`

### `OktaContracts.API.WellKnown.OktaOrganization`

- `get()`: `GET /.well-known/okta-organization`

### `OktaContracts.API.WellKnown.SsfConfiguration`

- `get()`: `GET /.well-known/ssf-configuration`

### `OktaContracts.API.WellKnown.Webauthn`

- `get()`: `GET /.well-known/webauthn`

### `OktaContracts1.Api.V1.AgentPools`

- `list(_:)`: `GET /api/v1/agentPools`

### `OktaContracts1.Api.V1.AgentPools.Updates`

- `list(poolId:_:)`: `GET /api/v1/agentPools/{poolId}/updates`
- `create(poolId:_:)`: `POST /api/v1/agentPools/{poolId}/updates`
- `get(poolId:updateId:)`: `GET /api/v1/agentPools/{poolId}/updates/{updateId}`
- `update(poolId:updateId:_:)`: `POST /api/v1/agentPools/{poolId}/updates/{updateId}`
- `delete(poolId:updateId:)`: `DELETE /api/v1/agentPools/{poolId}/updates/{updateId}`
- `activate(poolId:updateId:)`: `POST /api/v1/agentPools/{poolId}/updates/{updateId}/activate`
- `deactivate(poolId:updateId:)`: `POST /api/v1/agentPools/{poolId}/updates/{updateId}/deactivate`
- `pause(poolId:updateId:)`: `POST /api/v1/agentPools/{poolId}/updates/{updateId}/pause`
- `resume(poolId:updateId:)`: `POST /api/v1/agentPools/{poolId}/updates/{updateId}/resume`
- `retry(poolId:updateId:)`: `POST /api/v1/agentPools/{poolId}/updates/{updateId}/retry`
- `stop(poolId:updateId:)`: `POST /api/v1/agentPools/{poolId}/updates/{updateId}/stop`

### `OktaContracts1.Api.V1.AgentPools.Updates.Settings`

- `get(poolId:)`: `GET /api/v1/agentPools/{poolId}/updates/settings`
- `create(poolId:_:)`: `POST /api/v1/agentPools/{poolId}/updates/settings`

### `OktaContracts1.Api.V1.ApiTokens`

- `list()`: `GET /api/v1/api-tokens`
- `get(apiTokenId:)`: `GET /api/v1/api-tokens/{apiTokenId}`
- `replace(apiTokenId:_:)`: `PUT /api/v1/api-tokens/{apiTokenId}`
- `delete(apiTokenId:)`: `DELETE /api/v1/api-tokens/{apiTokenId}`

### `OktaContracts1.Api.V1.ApiTokens.Current`

- `delete()`: `DELETE /api/v1/api-tokens/current`

### `OktaContracts1.Api.V1.Apps`

- `list(_:)`: `GET /api/v1/apps`
- `create(_:_:_:)`: `POST /api/v1/apps`
- `get(appId:_:)`: `GET /api/v1/apps/{appId}`
- `replace(appId:_:)`: `PUT /api/v1/apps/{appId}`
- `delete(appId:)`: `DELETE /api/v1/apps/{appId}`
- `logo(appId:_:)`: `POST /api/v1/apps/{appId}/logo`

### `OktaContracts1.Api.V1.Apps.Connections.Default`

- `get(appId:)`: `GET /api/v1/apps/{appId}/connections/default`
- `create(appId:_:_:)`: `POST /api/v1/apps/{appId}/connections/default`

### `OktaContracts1.Api.V1.Apps.Connections.Default.Jwks`

- `get(appId:)`: `GET /api/v1/apps/{appId}/connections/default/jwks`

### `OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle.Activate`

- `callAsFunction(appId:)`: `POST /api/v1/apps/{appId}/connections/default/lifecycle/activate`

### `OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle.Deactivate`

- `callAsFunction(appId:)`: `POST /api/v1/apps/{appId}/connections/default/lifecycle/deactivate`

### `OktaContracts1.Api.V1.Apps.Credentials.Csrs`

- `list(appId:)`: `GET /api/v1/apps/{appId}/credentials/csrs`
- `create(appId:_:)`: `POST /api/v1/apps/{appId}/credentials/csrs`
- `get(appId:csrId:)`: `GET /api/v1/apps/{appId}/credentials/csrs/{csrId}`
- `delete(appId:csrId:)`: `DELETE /api/v1/apps/{appId}/credentials/csrs/{csrId}`

### `OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish`

- `callAsFunction(appId:csrId:_:)`: `POST /api/v1/apps/{appId}/credentials/csrs/{csrId}/lifecycle/publish`
- `pkixCert(appId:csrId:_:)`: `POST /api/v1/apps/{appId}/credentials/csrs/{csrId}/lifecycle/publish`
- `pemFile(appId:csrId:_:)`: `POST /api/v1/apps/{appId}/credentials/csrs/{csrId}/lifecycle/publish`

### `OktaContracts1.Api.V1.Apps.Credentials.Jwks`

- `list(appId:)`: `GET /api/v1/apps/{appId}/credentials/jwks`
- `create(appId:_:)`: `POST /api/v1/apps/{appId}/credentials/jwks`
- `get(appId:keyId:)`: `GET /api/v1/apps/{appId}/credentials/jwks/{keyId}`
- `delete(appId:keyId:)`: `DELETE /api/v1/apps/{appId}/credentials/jwks/{keyId}`

### `OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Activate`

- `callAsFunction(appId:keyId:)`: `POST /api/v1/apps/{appId}/credentials/jwks/{keyId}/lifecycle/activate`

### `OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Deactivate`

- `callAsFunction(appId:keyId:)`: `POST /api/v1/apps/{appId}/credentials/jwks/{keyId}/lifecycle/deactivate`

### `OktaContracts1.Api.V1.Apps.Credentials.Keys`

- `list(appId:)`: `GET /api/v1/apps/{appId}/credentials/keys`
- `get(appId:keyId:)`: `GET /api/v1/apps/{appId}/credentials/keys/{keyId}`
- `clone(appId:keyId:_:)`: `POST /api/v1/apps/{appId}/credentials/keys/{keyId}/clone`

### `OktaContracts1.Api.V1.Apps.Credentials.Keys.Generate`

- `callAsFunction(appId:_:)`: `POST /api/v1/apps/{appId}/credentials/keys/generate`

### `OktaContracts1.Api.V1.Apps.Credentials.Secrets`

- `list(appId:)`: `GET /api/v1/apps/{appId}/credentials/secrets`
- `create(appId:_:)`: `POST /api/v1/apps/{appId}/credentials/secrets`
- `get(appId:secretId:)`: `GET /api/v1/apps/{appId}/credentials/secrets/{secretId}`
- `delete(appId:secretId:)`: `DELETE /api/v1/apps/{appId}/credentials/secrets/{secretId}`

### `OktaContracts1.Api.V1.Apps.Credentials.Secrets.Lifecycle.Activate`

- `callAsFunction(appId:secretId:)`: `POST /api/v1/apps/{appId}/credentials/secrets/{secretId}/lifecycle/activate`

### `OktaContracts1.Api.V1.Apps.Credentials.Secrets.Lifecycle.Deactivate`

- `callAsFunction(appId:secretId:)`: `POST /api/v1/apps/{appId}/credentials/secrets/{secretId}/lifecycle/deactivate`

### `OktaContracts1.Api.V1.Apps.Features`

- `list(appId:)`: `GET /api/v1/apps/{appId}/features`
- `get(appId:featureName:)`: `GET /api/v1/apps/{appId}/features/{featureName}`
- `replace(appId:featureName:_:)`: `PUT /api/v1/apps/{appId}/features/{featureName}`

### `OktaContracts1.Api.V1.Apps.FederatedClaims`

- `list(appId:)`: `GET /api/v1/apps/{appId}/federated-claims`
- `create(appId:_:)`: `POST /api/v1/apps/{appId}/federated-claims`
- `get(appId:claimId:)`: `GET /api/v1/apps/{appId}/federated-claims/{claimId}`
- `replace(appId:claimId:_:)`: `PUT /api/v1/apps/{appId}/federated-claims/{claimId}`
- `delete(appId:claimId:)`: `DELETE /api/v1/apps/{appId}/federated-claims/{claimId}`

### `OktaContracts1.Api.V1.Apps.Grants`

- `list(appId:_:)`: `GET /api/v1/apps/{appId}/grants`
- `create(appId:_:)`: `POST /api/v1/apps/{appId}/grants`
- `get(appId:grantId:_:)`: `GET /api/v1/apps/{appId}/grants/{grantId}`
- `delete(appId:grantId:)`: `DELETE /api/v1/apps/{appId}/grants/{grantId}`

### `OktaContracts1.Api.V1.Apps.GroupPush.Mappings`

- `list(appId:_:)`: `GET /api/v1/apps/{appId}/group-push/mappings`
- `create(appId:_:)`: `POST /api/v1/apps/{appId}/group-push/mappings`
- `get(appId:mappingId:)`: `GET /api/v1/apps/{appId}/group-push/mappings/{mappingId}`
- `update(appId:mappingId:_:)`: `PATCH /api/v1/apps/{appId}/group-push/mappings/{mappingId}`
- `delete(appId:mappingId:_:)`: `DELETE /api/v1/apps/{appId}/group-push/mappings/{mappingId}`

### `OktaContracts1.Api.V1.Apps.Groups`

- `list(appId:_:)`: `GET /api/v1/apps/{appId}/groups`
- `get(appId:groupId:_:)`: `GET /api/v1/apps/{appId}/groups/{groupId}`
- `replace(appId:groupId:_:)`: `PUT /api/v1/apps/{appId}/groups/{groupId}`
- `update(appId:groupId:_:)`: `PATCH /api/v1/apps/{appId}/groups/{groupId}`
- `delete(appId:groupId:)`: `DELETE /api/v1/apps/{appId}/groups/{groupId}`

### `OktaContracts1.Api.V1.Apps.InterclientAllowedApps`

- `list(appId:)`: `GET /api/v1/apps/{appId}/interclient-allowed-apps`
- `create(appId:_:)`: `POST /api/v1/apps/{appId}/interclient-allowed-apps`
- `delete(appId:allowedAppId:)`: `DELETE /api/v1/apps/{appId}/interclient-allowed-apps/{allowedAppId}`

### `OktaContracts1.Api.V1.Apps.InterclientTargetApps`

- `list(appId:)`: `GET /api/v1/apps/{appId}/interclient-target-apps`

### `OktaContracts1.Api.V1.Apps.Lifecycle.Activate`

- `callAsFunction(appId:)`: `POST /api/v1/apps/{appId}/lifecycle/activate`

### `OktaContracts1.Api.V1.Apps.Lifecycle.Deactivate`

- `callAsFunction(appId:)`: `POST /api/v1/apps/{appId}/lifecycle/deactivate`

### `OktaContracts1.Api.V1.Apps.Oauth2.Callback`

- `create(appName:appId:_:)`: `POST /api/v1/apps/{appName}/{appId}/oauth2/callback`

### `OktaContracts1.Api.V1.Apps.Policies`

- `replace(appId:policyId:)`: `PUT /api/v1/apps/{appId}/policies/{policyId}`

### `OktaContracts1.Api.V1.Apps.Sso.Saml.Metadata`

- `get(appId:_:)`: `GET /api/v1/apps/{appId}/sso/saml/metadata`

### `OktaContracts1.Api.V1.Apps.Tokens`

- `list(appId:_:)`: `GET /api/v1/apps/{appId}/tokens`
- `delete(appId:)`: `DELETE /api/v1/apps/{appId}/tokens`
- `get(appId:tokenId:_:)`: `GET /api/v1/apps/{appId}/tokens/{tokenId}`
- `delete(appId:tokenId:)`: `DELETE /api/v1/apps/{appId}/tokens/{tokenId}`

### `OktaContracts1.Api.V1.Apps.Users`

- `list(appId:_:)`: `GET /api/v1/apps/{appId}/users`
- `create(appId:_:)`: `POST /api/v1/apps/{appId}/users`
- `get(appId:userId:_:)`: `GET /api/v1/apps/{appId}/users/{userId}`
- `update(appId:userId:_:)`: `POST /api/v1/apps/{appId}/users/{userId}`
- `delete(appId:userId:_:)`: `DELETE /api/v1/apps/{appId}/users/{userId}`

### `OktaContracts1.Api.V1.Authenticators`

- `list()`: `GET /api/v1/authenticators`
- `create(_:_:)`: `POST /api/v1/authenticators`
- `get(authenticatorId:)`: `GET /api/v1/authenticators/{authenticatorId}`
- `replace(authenticatorId:_:)`: `PUT /api/v1/authenticators/{authenticatorId}`

### `OktaContracts1.Api.V1.Authenticators.Aaguids`

- `list(authenticatorId:)`: `GET /api/v1/authenticators/{authenticatorId}/aaguids`
- `create(authenticatorId:_:)`: `POST /api/v1/authenticators/{authenticatorId}/aaguids`
- `get(authenticatorId:aaguid:)`: `GET /api/v1/authenticators/{authenticatorId}/aaguids/{aaguid}`
- `replace(authenticatorId:aaguid:_:)`: `PUT /api/v1/authenticators/{authenticatorId}/aaguids/{aaguid}`
- `update(authenticatorId:aaguid:_:)`: `PATCH /api/v1/authenticators/{authenticatorId}/aaguids/{aaguid}`
- `delete(authenticatorId:aaguid:)`: `DELETE /api/v1/authenticators/{authenticatorId}/aaguids/{aaguid}`

### `OktaContracts1.Api.V1.Authenticators.Lifecycle.Activate`

- `callAsFunction(authenticatorId:)`: `POST /api/v1/authenticators/{authenticatorId}/lifecycle/activate`

### `OktaContracts1.Api.V1.Authenticators.Lifecycle.Deactivate`

- `callAsFunction(authenticatorId:)`: `POST /api/v1/authenticators/{authenticatorId}/lifecycle/deactivate`

### `OktaContracts1.Api.V1.Authenticators.Methods`

- `list(authenticatorId:)`: `GET /api/v1/authenticators/{authenticatorId}/methods`
- `get(authenticatorId:methodType:)`: `GET /api/v1/authenticators/{authenticatorId}/methods/{methodType}`
- `replace(authenticatorId:methodType:_:)`: `PUT /api/v1/authenticators/{authenticatorId}/methods/{methodType}`
- `verifyRpIdDomain(authenticatorId:methodType:)`: `POST /api/v1/authenticators/{authenticatorId}/methods/{methodType}/verify-rp-id-domain`

### `OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Activate`

- `callAsFunction(authenticatorId:methodType:)`: `POST /api/v1/authenticators/{authenticatorId}/methods/{methodType}/lifecycle/activate`

### `OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Deactivate`

- `callAsFunction(authenticatorId:methodType:)`: `POST /api/v1/authenticators/{authenticatorId}/methods/{methodType}/lifecycle/deactivate`

### `OktaContracts2.Api.V1.AuthorizationServers`

- `list(_:)`: `GET /api/v1/authorizationServers`
- `create(_:)`: `POST /api/v1/authorizationServers`
- `get(authServerId:)`: `GET /api/v1/authorizationServers/{authServerId}`
- `replace(authServerId:_:)`: `PUT /api/v1/authorizationServers/{authServerId}`
- `delete(authServerId:)`: `DELETE /api/v1/authorizationServers/{authServerId}`

### `OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers`

- `list(authServerId:_:)`: `GET /api/v1/authorizationServers/{authServerId}/associatedServers`
- `create(authServerId:_:)`: `POST /api/v1/authorizationServers/{authServerId}/associatedServers`
- `delete(authServerId:associatedServerId:)`: `DELETE /api/v1/authorizationServers/{authServerId}/associatedServers/{associatedServerId}`

### `OktaContracts2.Api.V1.AuthorizationServers.Claims`

- `list(authServerId:)`: `GET /api/v1/authorizationServers/{authServerId}/claims`
- `create(authServerId:_:)`: `POST /api/v1/authorizationServers/{authServerId}/claims`
- `get(authServerId:claimId:)`: `GET /api/v1/authorizationServers/{authServerId}/claims/{claimId}`
- `replace(authServerId:claimId:_:)`: `PUT /api/v1/authorizationServers/{authServerId}/claims/{claimId}`
- `delete(authServerId:claimId:)`: `DELETE /api/v1/authorizationServers/{authServerId}/claims/{claimId}`

### `OktaContracts2.Api.V1.AuthorizationServers.Clients`

- `list(authServerId:)`: `GET /api/v1/authorizationServers/{authServerId}/clients`

### `OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens`

- `list(authServerId:clientId:_:)`: `GET /api/v1/authorizationServers/{authServerId}/clients/{clientId}/tokens`
- `delete(authServerId:clientId:)`: `DELETE /api/v1/authorizationServers/{authServerId}/clients/{clientId}/tokens`
- `get(authServerId:clientId:tokenId:_:)`: `GET /api/v1/authorizationServers/{authServerId}/clients/{clientId}/tokens/{tokenId}`
- `delete(authServerId:clientId:tokenId:)`: `DELETE /api/v1/authorizationServers/{authServerId}/clients/{clientId}/tokens/{tokenId}`

### `OktaContracts2.Api.V1.AuthorizationServers.Credentials.Keys`

- `list(authServerId:)`: `GET /api/v1/authorizationServers/{authServerId}/credentials/keys`
- `get(authServerId:keyId:)`: `GET /api/v1/authorizationServers/{authServerId}/credentials/keys/{keyId}`

### `OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle.KeyRotate`

- `callAsFunction(authServerId:_:)`: `POST /api/v1/authorizationServers/{authServerId}/credentials/lifecycle/keyRotate`

### `OktaContracts2.Api.V1.AuthorizationServers.Lifecycle.Activate`

- `callAsFunction(authServerId:)`: `POST /api/v1/authorizationServers/{authServerId}/lifecycle/activate`

### `OktaContracts2.Api.V1.AuthorizationServers.Lifecycle.Deactivate`

- `callAsFunction(authServerId:)`: `POST /api/v1/authorizationServers/{authServerId}/lifecycle/deactivate`

### `OktaContracts2.Api.V1.AuthorizationServers.Policies`

- `list(authServerId:)`: `GET /api/v1/authorizationServers/{authServerId}/policies`
- `create(authServerId:_:)`: `POST /api/v1/authorizationServers/{authServerId}/policies`
- `get(authServerId:policyId:)`: `GET /api/v1/authorizationServers/{authServerId}/policies/{policyId}`
- `replace(authServerId:policyId:_:)`: `PUT /api/v1/authorizationServers/{authServerId}/policies/{policyId}`
- `delete(authServerId:policyId:)`: `DELETE /api/v1/authorizationServers/{authServerId}/policies/{policyId}`

### `OktaContracts2.Api.V1.AuthorizationServers.Policies.Lifecycle.Activate`

- `callAsFunction(authServerId:policyId:)`: `POST /api/v1/authorizationServers/{authServerId}/policies/{policyId}/lifecycle/activate`

### `OktaContracts2.Api.V1.AuthorizationServers.Policies.Lifecycle.Deactivate`

- `callAsFunction(authServerId:policyId:)`: `POST /api/v1/authorizationServers/{authServerId}/policies/{policyId}/lifecycle/deactivate`

### `OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules`

- `list(authServerId:policyId:)`: `GET /api/v1/authorizationServers/{authServerId}/policies/{policyId}/rules`
- `create(authServerId:policyId:_:)`: `POST /api/v1/authorizationServers/{authServerId}/policies/{policyId}/rules`
- `get(authServerId:policyId:ruleId:)`: `GET /api/v1/authorizationServers/{authServerId}/policies/{policyId}/rules/{ruleId}`
- `replace(authServerId:policyId:ruleId:_:)`: `PUT /api/v1/authorizationServers/{authServerId}/policies/{policyId}/rules/{ruleId}`
- `delete(authServerId:policyId:ruleId:)`: `DELETE /api/v1/authorizationServers/{authServerId}/policies/{policyId}/rules/{ruleId}`

### `OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Lifecycle.Activate`

- `callAsFunction(authServerId:policyId:ruleId:)`: `POST /api/v1/authorizationServers/{authServerId}/policies/{policyId}/rules/{ruleId}/lifecycle/activate`

### `OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Lifecycle.Deactivate`

- `callAsFunction(authServerId:policyId:ruleId:)`: `POST /api/v1/authorizationServers/{authServerId}/policies/{policyId}/rules/{ruleId}/lifecycle/deactivate`

### `OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys`

- `list(authServerId:)`: `GET /api/v1/authorizationServers/{authServerId}/resourceservercredentials/keys`
- `create(authServerId:_:)`: `POST /api/v1/authorizationServers/{authServerId}/resourceservercredentials/keys`
- `get(authServerId:keyId:)`: `GET /api/v1/authorizationServers/{authServerId}/resourceservercredentials/keys/{keyId}`
- `delete(authServerId:keyId:)`: `DELETE /api/v1/authorizationServers/{authServerId}/resourceservercredentials/keys/{keyId}`

### `OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Lifecycle.Activate`

- `callAsFunction(authServerId:keyId:)`: `POST /api/v1/authorizationServers/{authServerId}/resourceservercredentials/keys/{keyId}/lifecycle/activate`

### `OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Lifecycle.Deactivate`

- `callAsFunction(authServerId:keyId:)`: `POST /api/v1/authorizationServers/{authServerId}/resourceservercredentials/keys/{keyId}/lifecycle/deactivate`

### `OktaContracts2.Api.V1.AuthorizationServers.Scopes`

- `list(authServerId:_:)`: `GET /api/v1/authorizationServers/{authServerId}/scopes`
- `create(authServerId:_:)`: `POST /api/v1/authorizationServers/{authServerId}/scopes`
- `get(authServerId:scopeId:)`: `GET /api/v1/authorizationServers/{authServerId}/scopes/{scopeId}`
- `replace(authServerId:scopeId:_:)`: `PUT /api/v1/authorizationServers/{authServerId}/scopes/{scopeId}`
- `delete(authServerId:scopeId:)`: `DELETE /api/v1/authorizationServers/{authServerId}/scopes/{scopeId}`

### `OktaContracts2.Api.V1.Behaviors`

- `list()`: `GET /api/v1/behaviors`
- `create(_:)`: `POST /api/v1/behaviors`
- `get(behaviorId:)`: `GET /api/v1/behaviors/{behaviorId}`
- `replace(behaviorId:_:)`: `PUT /api/v1/behaviors/{behaviorId}`
- `delete(behaviorId:)`: `DELETE /api/v1/behaviors/{behaviorId}`

### `OktaContracts2.Api.V1.Behaviors.Lifecycle.Activate`

- `callAsFunction(behaviorId:)`: `POST /api/v1/behaviors/{behaviorId}/lifecycle/activate`

### `OktaContracts2.Api.V1.Behaviors.Lifecycle.Deactivate`

- `callAsFunction(behaviorId:)`: `POST /api/v1/behaviors/{behaviorId}/lifecycle/deactivate`

### `OktaContracts2.Api.V1.BotProtection.Configuration`

- `get()`: `GET /api/v1/bot-protection/configuration`
- `create(_:)`: `POST /api/v1/bot-protection/configuration`

### `OktaContracts2.Api.V1.Brands`

- `list(_:)`: `GET /api/v1/brands`
- `create(_:)`: `POST /api/v1/brands`
- `get(brandId:_:)`: `GET /api/v1/brands/{brandId}`
- `replace(brandId:_:)`: `PUT /api/v1/brands/{brandId}`
- `delete(brandId:)`: `DELETE /api/v1/brands/{brandId}`

### `OktaContracts2.Api.V1.Brands.Domains`

- `get(brandId:)`: `GET /api/v1/brands/{brandId}/domains`

### `OktaContracts2.Api.V1.Brands.Pages.Error`

- `get(brandId:_:)`: `GET /api/v1/brands/{brandId}/pages/error`

### `OktaContracts2.Api.V1.Brands.Pages.Error.Customized`

- `get(brandId:)`: `GET /api/v1/brands/{brandId}/pages/error/customized`
- `replace(brandId:_:)`: `PUT /api/v1/brands/{brandId}/pages/error/customized`
- `delete(brandId:)`: `DELETE /api/v1/brands/{brandId}/pages/error/customized`

### `OktaContracts2.Api.V1.Brands.Pages.Error.Default`

- `get(brandId:)`: `GET /api/v1/brands/{brandId}/pages/error/default`

### `OktaContracts2.Api.V1.Brands.Pages.Error.Preview`

- `get(brandId:)`: `GET /api/v1/brands/{brandId}/pages/error/preview`
- `replace(brandId:_:)`: `PUT /api/v1/brands/{brandId}/pages/error/preview`
- `delete(brandId:)`: `DELETE /api/v1/brands/{brandId}/pages/error/preview`

### `OktaContracts2.Api.V1.Brands.Pages.SignIn`

- `get(brandId:_:)`: `GET /api/v1/brands/{brandId}/pages/sign-in`

### `OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized`

- `get(brandId:)`: `GET /api/v1/brands/{brandId}/pages/sign-in/customized`
- `replace(brandId:_:)`: `PUT /api/v1/brands/{brandId}/pages/sign-in/customized`
- `delete(brandId:)`: `DELETE /api/v1/brands/{brandId}/pages/sign-in/customized`

### `OktaContracts2.Api.V1.Brands.Pages.SignIn.Default`

- `get(brandId:)`: `GET /api/v1/brands/{brandId}/pages/sign-in/default`

### `OktaContracts2.Api.V1.Brands.Pages.SignIn.Preview`

- `get(brandId:)`: `GET /api/v1/brands/{brandId}/pages/sign-in/preview`
- `replace(brandId:_:)`: `PUT /api/v1/brands/{brandId}/pages/sign-in/preview`
- `delete(brandId:)`: `DELETE /api/v1/brands/{brandId}/pages/sign-in/preview`

### `OktaContracts2.Api.V1.Brands.Pages.SignIn.WidgetVersions`

- `list(brandId:)`: `GET /api/v1/brands/{brandId}/pages/sign-in/widget-versions`

### `OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized`

- `get(brandId:)`: `GET /api/v1/brands/{brandId}/pages/sign-out/customized`
- `replace(brandId:_:)`: `PUT /api/v1/brands/{brandId}/pages/sign-out/customized`

### `OktaContracts2.Api.V1.Brands.Templates.Email`

- `list(brandId:_:)`: `GET /api/v1/brands/{brandId}/templates/email`
- `get(brandId:templateName:_:)`: `GET /api/v1/brands/{brandId}/templates/email/{templateName}`
- `test(brandId:templateName:_:)`: `POST /api/v1/brands/{brandId}/templates/email/{templateName}/test`

### `OktaContracts2.Api.V1.Brands.Templates.Email.Customizations`

- `list(brandId:templateName:_:)`: `GET /api/v1/brands/{brandId}/templates/email/{templateName}/customizations`
- `create(brandId:templateName:_:)`: `POST /api/v1/brands/{brandId}/templates/email/{templateName}/customizations`
- `delete(brandId:templateName:)`: `DELETE /api/v1/brands/{brandId}/templates/email/{templateName}/customizations`
- `get(brandId:templateName:customizationId:)`: `GET /api/v1/brands/{brandId}/templates/email/{templateName}/customizations/{customizationId}`
- `replace(brandId:templateName:customizationId:_:)`: `PUT /api/v1/brands/{brandId}/templates/email/{templateName}/customizations/{customizationId}`
- `delete(brandId:templateName:customizationId:)`: `DELETE /api/v1/brands/{brandId}/templates/email/{templateName}/customizations/{customizationId}`

### `OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Preview`

- `get(brandId:templateName:customizationId:)`: `GET /api/v1/brands/{brandId}/templates/email/{templateName}/customizations/{customizationId}/preview`

### `OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent`

- `get(brandId:templateName:_:)`: `GET /api/v1/brands/{brandId}/templates/email/{templateName}/default-content`

### `OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Preview`

- `get(brandId:templateName:_:)`: `GET /api/v1/brands/{brandId}/templates/email/{templateName}/default-content/preview`

### `OktaContracts2.Api.V1.Brands.Templates.Email.Settings`

- `get(brandId:templateName:)`: `GET /api/v1/brands/{brandId}/templates/email/{templateName}/settings`
- `replace(brandId:templateName:_:)`: `PUT /api/v1/brands/{brandId}/templates/email/{templateName}/settings`

### `OktaContracts2.Api.V1.Brands.Themes`

- `list(brandId:)`: `GET /api/v1/brands/{brandId}/themes`
- `get(brandId:themeId:)`: `GET /api/v1/brands/{brandId}/themes/{themeId}`
- `replace(brandId:themeId:_:)`: `PUT /api/v1/brands/{brandId}/themes/{themeId}`

### `OktaContracts2.Api.V1.Brands.Themes.BackgroundImage`

- `create(brandId:themeId:_:)`: `POST /api/v1/brands/{brandId}/themes/{themeId}/background-image`
- `delete(brandId:themeId:)`: `DELETE /api/v1/brands/{brandId}/themes/{themeId}/background-image`

### `OktaContracts2.Api.V1.Brands.Themes.Favicon`

- `create(brandId:themeId:_:)`: `POST /api/v1/brands/{brandId}/themes/{themeId}/favicon`
- `delete(brandId:themeId:)`: `DELETE /api/v1/brands/{brandId}/themes/{themeId}/favicon`

### `OktaContracts2.Api.V1.Brands.Themes.Logo`

- `create(brandId:themeId:_:)`: `POST /api/v1/brands/{brandId}/themes/{themeId}/logo`
- `delete(brandId:themeId:)`: `DELETE /api/v1/brands/{brandId}/themes/{themeId}/logo`

### `OktaContracts2.Api.V1.Brands.WellKnownUris`

- `get(brandId:_:)`: `GET /api/v1/brands/{brandId}/well-known-uris`
- `get(brandId:path:_:)`: `GET /api/v1/brands/{brandId}/well-known-uris/{path}`

### `OktaContracts2.Api.V1.Brands.WellKnownUris.Customized`

- `get(brandId:path:)`: `GET /api/v1/brands/{brandId}/well-known-uris/{path}/customized`
- `replace(brandId:path:_:)`: `PUT /api/v1/brands/{brandId}/well-known-uris/{path}/customized`

### `OktaContracts2.Api.V1.Captchas`

- `list()`: `GET /api/v1/captchas`
- `create(_:)`: `POST /api/v1/captchas`
- `get(captchaId:)`: `GET /api/v1/captchas/{captchaId}`
- `update(captchaId:_:)`: `POST /api/v1/captchas/{captchaId}`
- `replace(captchaId:_:)`: `PUT /api/v1/captchas/{captchaId}`
- `delete(captchaId:)`: `DELETE /api/v1/captchas/{captchaId}`

### `OktaContracts2.Api.V1.DeviceAssurances`

- `list()`: `GET /api/v1/device-assurances`
- `create(_:)`: `POST /api/v1/device-assurances`
- `get(deviceAssuranceId:)`: `GET /api/v1/device-assurances/{deviceAssuranceId}`
- `replace(deviceAssuranceId:_:)`: `PUT /api/v1/device-assurances/{deviceAssuranceId}`
- `delete(deviceAssuranceId:)`: `DELETE /api/v1/device-assurances/{deviceAssuranceId}`

### `OktaContracts2.Api.V1.DeviceIntegrations`

- `list()`: `GET /api/v1/device-integrations`
- `get(deviceIntegrationId:)`: `GET /api/v1/device-integrations/{deviceIntegrationId}`

### `OktaContracts2.Api.V1.DeviceIntegrations.Lifecycle.Activate`

- `callAsFunction(deviceIntegrationId:)`: `POST /api/v1/device-integrations/{deviceIntegrationId}/lifecycle/activate`

### `OktaContracts2.Api.V1.DeviceIntegrations.Lifecycle.Deactivate`

- `callAsFunction(deviceIntegrationId:)`: `POST /api/v1/device-integrations/{deviceIntegrationId}/lifecycle/deactivate`

### `OktaContracts2.Api.V1.DevicePostureChecks`

- `list()`: `GET /api/v1/device-posture-checks`
- `create(_:)`: `POST /api/v1/device-posture-checks`
- `get(postureCheckId:)`: `GET /api/v1/device-posture-checks/{postureCheckId}`
- `replace(postureCheckId:_:)`: `PUT /api/v1/device-posture-checks/{postureCheckId}`
- `delete(postureCheckId:)`: `DELETE /api/v1/device-posture-checks/{postureCheckId}`

### `OktaContracts2.Api.V1.DevicePostureChecks.Default`

- `list()`: `GET /api/v1/device-posture-checks/default`

### `OktaContracts3.Api.V1.Devices`

- `list(_:)`: `GET /api/v1/devices`
- `get(deviceId:)`: `GET /api/v1/devices/{deviceId}`
- `delete(deviceId:)`: `DELETE /api/v1/devices/{deviceId}`

### `OktaContracts3.Api.V1.Devices.Lifecycle.Activate`

- `callAsFunction(deviceId:)`: `POST /api/v1/devices/{deviceId}/lifecycle/activate`

### `OktaContracts3.Api.V1.Devices.Lifecycle.Deactivate`

- `callAsFunction(deviceId:)`: `POST /api/v1/devices/{deviceId}/lifecycle/deactivate`

### `OktaContracts3.Api.V1.Devices.Lifecycle.Suspend`

- `callAsFunction(deviceId:)`: `POST /api/v1/devices/{deviceId}/lifecycle/suspend`

### `OktaContracts3.Api.V1.Devices.Lifecycle.Unsuspend`

- `callAsFunction(deviceId:)`: `POST /api/v1/devices/{deviceId}/lifecycle/unsuspend`

### `OktaContracts3.Api.V1.Devices.OsAccounts`

- `list(deviceId:_:)`: `GET /api/v1/devices/{deviceId}/os-accounts`
- `get(deviceId:osAccountId:_:)`: `GET /api/v1/devices/{deviceId}/os-accounts/{osAccountId}`

### `OktaContracts3.Api.V1.Devices.Users`

- `list(deviceId:)`: `GET /api/v1/devices/{deviceId}/users`

### `OktaContracts3.Api.V1.Directories.Groups.Modify`

- `callAsFunction(appInstanceId:_:)`: `POST /api/v1/directories/{appInstanceId}/groups/modify`

### `OktaContracts3.Api.V1.Directories.Groups.Query`

- `create(appInstanceId:groupId:_:)`: `POST /api/v1/directories/{appInstanceId}/groups/{groupId}/query`
- `get(appInstanceId:groupId:resultId:)`: `GET /api/v1/directories/{appInstanceId}/groups/{groupId}/query/{resultId}`

### `OktaContracts3.Api.V1.Domains`

- `get()`: `GET /api/v1/domains`
- `create(_:)`: `POST /api/v1/domains`
- `get(domainId:)`: `GET /api/v1/domains/{domainId}`
- `replace(domainId:_:)`: `PUT /api/v1/domains/{domainId}`
- `delete(domainId:)`: `DELETE /api/v1/domains/{domainId}`
- `verify(domainId:)`: `POST /api/v1/domains/{domainId}/verify`

### `OktaContracts3.Api.V1.Domains.Certificate`

- `replace(domainId:_:)`: `PUT /api/v1/domains/{domainId}/certificate`

### `OktaContracts3.Api.V1.Dr.Failback`

- `callAsFunction(_:)`: `POST https://drapp.yourOrgSubDomain.okta.com/api/v1/dr/failback`

### `OktaContracts3.Api.V1.Dr.Failover`

- `callAsFunction(_:)`: `POST https://drapp.yourOrgSubDomain.okta.com/api/v1/dr/failover`

### `OktaContracts3.Api.V1.Dr.Status`

- `get()`: `GET https://drapp.yourOrgSubDomain.okta.com/api/v1/dr/status`
- `get(domain:)`: `GET https://drapp.yourOktaDomain.okta.com/api/v1/dr/status/{domain}`

### `OktaContracts3.Api.V1.EmailDomains`

- `list(_:)`: `GET /api/v1/email-domains`
- `create(_:_:)`: `POST /api/v1/email-domains`
- `get(emailDomainId:_:)`: `GET /api/v1/email-domains/{emailDomainId}`
- `replace(emailDomainId:_:_:)`: `PUT /api/v1/email-domains/{emailDomainId}`
- `delete(emailDomainId:_:)`: `DELETE /api/v1/email-domains/{emailDomainId}`
- `verify(emailDomainId:)`: `POST /api/v1/email-domains/{emailDomainId}/verify`

### `OktaContracts3.Api.V1.EmailServers`

- `get()`: `GET /api/v1/email-servers`
- `create(_:)`: `POST /api/v1/email-servers`
- `get(emailServerId:)`: `GET /api/v1/email-servers/{emailServerId}`
- `update(emailServerId:_:)`: `PATCH /api/v1/email-servers/{emailServerId}`
- `delete(emailServerId:)`: `DELETE /api/v1/email-servers/{emailServerId}`
- `test(emailServerId:_:)`: `POST /api/v1/email-servers/{emailServerId}/test`

### `OktaContracts3.Api.V1.EventHooks`

- `list()`: `GET /api/v1/eventHooks`
- `create(_:)`: `POST /api/v1/eventHooks`
- `get(eventHookId:)`: `GET /api/v1/eventHooks/{eventHookId}`
- `replace(eventHookId:_:)`: `PUT /api/v1/eventHooks/{eventHookId}`
- `delete(eventHookId:)`: `DELETE /api/v1/eventHooks/{eventHookId}`

### `OktaContracts3.Api.V1.EventHooks.Lifecycle.Activate`

- `callAsFunction(eventHookId:)`: `POST /api/v1/eventHooks/{eventHookId}/lifecycle/activate`

### `OktaContracts3.Api.V1.EventHooks.Lifecycle.Deactivate`

- `callAsFunction(eventHookId:)`: `POST /api/v1/eventHooks/{eventHookId}/lifecycle/deactivate`

### `OktaContracts3.Api.V1.EventHooks.Lifecycle.Verify`

- `callAsFunction(eventHookId:)`: `POST /api/v1/eventHooks/{eventHookId}/lifecycle/verify`

### `OktaContracts3.Api.V1.Features`

- `list()`: `GET /api/v1/features`
- `get(featureId:)`: `GET /api/v1/features/{featureId}`
- `update(featureId:lifecycle:_:)`: `POST /api/v1/features/{featureId}/{lifecycle}`

### `OktaContracts3.Api.V1.Features.Dependencies`

- `list(featureId:)`: `GET /api/v1/features/{featureId}/dependencies`

### `OktaContracts3.Api.V1.Features.Dependents`

- `list(featureId:)`: `GET /api/v1/features/{featureId}/dependents`

### `OktaContracts3.Api.V1.FirstPartyAppSettings`

- `get(appName:)`: `GET /api/v1/first-party-app-settings/{appName}`
- `replace(appName:_:)`: `PUT /api/v1/first-party-app-settings/{appName}`

### `OktaContracts3.Api.V1.Groups`

- `list(_:)`: `GET /api/v1/groups`
- `create(_:)`: `POST /api/v1/groups`
- `get(groupId:)`: `GET /api/v1/groups/{groupId}`
- `replace(groupId:_:)`: `PUT /api/v1/groups/{groupId}`
- `delete(groupId:)`: `DELETE /api/v1/groups/{groupId}`

### `OktaContracts3.Api.V1.Groups.Apps`

- `list(groupId:_:)`: `GET /api/v1/groups/{groupId}/apps`

### `OktaContracts3.Api.V1.Groups.Owners`

- `list(groupId:_:)`: `GET /api/v1/groups/{groupId}/owners`
- `create(groupId:_:)`: `POST /api/v1/groups/{groupId}/owners`
- `delete(groupId:ownerId:)`: `DELETE /api/v1/groups/{groupId}/owners/{ownerId}`

### `OktaContracts3.Api.V1.Groups.Roles`

- `list(groupId:_:)`: `GET /api/v1/groups/{groupId}/roles`
- `create(groupId:_:_:)`: `POST /api/v1/groups/{groupId}/roles`
- `get(groupId:roleAssignmentId:)`: `GET /api/v1/groups/{groupId}/roles/{roleAssignmentId}`
- `delete(groupId:roleAssignmentId:)`: `DELETE /api/v1/groups/{groupId}/roles/{roleAssignmentId}`

### `OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps`

- `list(groupId:roleAssignmentId:_:)`: `GET /api/v1/groups/{groupId}/roles/{roleAssignmentId}/targets/catalog/apps`
- `replace(groupId:roleAssignmentId:appName:)`: `PUT /api/v1/groups/{groupId}/roles/{roleAssignmentId}/targets/catalog/apps/{appName}`
- `delete(groupId:roleAssignmentId:appName:)`: `DELETE /api/v1/groups/{groupId}/roles/{roleAssignmentId}/targets/catalog/apps/{appName}`
- `replace(groupId:roleAssignmentId:appName:appId:)`: `PUT /api/v1/groups/{groupId}/{roleAssignmentId}/targets/catalog/apps/{appName}/{appId}`
- `delete(groupId:roleAssignmentId:appName:appId:)`: `DELETE /api/v1/groups/{groupId}/{roleAssignmentId}/targets/catalog/apps/{appName}/{appId}`

### `OktaContracts3.Api.V1.Groups.Roles.Targets.Groups`

- `list(groupId:roleAssignmentId:_:)`: `GET /api/v1/groups/{groupId}/roles/{roleAssignmentId}/targets/groups`
- `replace(groupId:roleAssignmentId:targetGroupId:)`: `PUT /api/v1/groups/{groupId}/roles/{roleAssignmentId}/targets/groups/{targetGroupId}`
- `delete(groupId:roleAssignmentId:targetGroupId:)`: `DELETE /api/v1/groups/{groupId}/roles/{roleAssignmentId}/targets/groups/{targetGroupId}`

### `OktaContracts3.Api.V1.Groups.Rules`

- `list(_:)`: `GET /api/v1/groups/rules`
- `create(_:)`: `POST /api/v1/groups/rules`
- `get(groupRuleId:_:)`: `GET /api/v1/groups/rules/{groupRuleId}`
- `replace(groupRuleId:_:)`: `PUT /api/v1/groups/rules/{groupRuleId}`
- `delete(groupRuleId:_:)`: `DELETE /api/v1/groups/rules/{groupRuleId}`

### `OktaContracts3.Api.V1.Groups.Rules.Lifecycle.Activate`

- `callAsFunction(groupRuleId:)`: `POST /api/v1/groups/rules/{groupRuleId}/lifecycle/activate`

### `OktaContracts3.Api.V1.Groups.Rules.Lifecycle.Deactivate`

- `callAsFunction(groupRuleId:)`: `POST /api/v1/groups/rules/{groupRuleId}/lifecycle/deactivate`

### `OktaContracts3.Api.V1.Groups.Users`

- `list(groupId:_:)`: `GET /api/v1/groups/{groupId}/users`
- `replace(groupId:userId:)`: `PUT /api/v1/groups/{groupId}/users/{userId}`
- `delete(groupId:userId:)`: `DELETE /api/v1/groups/{groupId}/users/{userId}`

### `OktaContracts3.Api.V1.HookKeys`

- `list()`: `GET /api/v1/hook-keys`
- `create(_:)`: `POST /api/v1/hook-keys`
- `get(id:)`: `GET /api/v1/hook-keys/{id}`
- `replace(id:_:)`: `PUT /api/v1/hook-keys/{id}`
- `delete(id:)`: `DELETE /api/v1/hook-keys/{id}`

### `OktaContracts3.Api.V1.HookKeys.Public`

- `get(keyId:)`: `GET /api/v1/hook-keys/public/{keyId}`

### `OktaContracts3.Api.V1.Iam.Assignees.Users`

- `get(_:)`: `GET /api/v1/iam/assignees/users`

### `OktaContracts3.Api.V1.Iam.Governance.Bundles`

- `get(_:)`: `GET /api/v1/iam/governance/bundles`
- `create(_:)`: `POST /api/v1/iam/governance/bundles`
- `get(bundleId:)`: `GET /api/v1/iam/governance/bundles/{bundleId}`
- `replace(bundleId:_:)`: `PUT /api/v1/iam/governance/bundles/{bundleId}`
- `delete(bundleId:)`: `DELETE /api/v1/iam/governance/bundles/{bundleId}`

### `OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements`

- `get(bundleId:_:)`: `GET /api/v1/iam/governance/bundles/{bundleId}/entitlements`

### `OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Values`

- `get(bundleId:entitlementId:_:)`: `GET /api/v1/iam/governance/bundles/{bundleId}/entitlements/{entitlementId}/values`

### `OktaContracts3.Api.V1.Iam.Governance.OptIn`

- `get()`: `GET /api/v1/iam/governance/optIn`
- `callAsFunction()`: `POST /api/v1/iam/governance/optIn`

### `OktaContracts3.Api.V1.Iam.Governance.OptOut`

- `callAsFunction()`: `POST /api/v1/iam/governance/optOut`

### `OktaContracts3.Api.V1.Iam.ResourceSets`

- `get(_:)`: `GET /api/v1/iam/resource-sets`
- `create(_:)`: `POST /api/v1/iam/resource-sets`
- `get(resourceSetIdOrLabel:)`: `GET /api/v1/iam/resource-sets/{resourceSetIdOrLabel}`
- `replace(resourceSetIdOrLabel:_:)`: `PUT /api/v1/iam/resource-sets/{resourceSetIdOrLabel}`
- `delete(resourceSetIdOrLabel:)`: `DELETE /api/v1/iam/resource-sets/{resourceSetIdOrLabel}`

### `OktaContracts3.Api.V1.Iam.ResourceSets.Bindings`

- `get(resourceSetIdOrLabel:_:)`: `GET /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/bindings`
- `create(resourceSetIdOrLabel:_:)`: `POST /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/bindings`
- `get(resourceSetIdOrLabel:roleIdOrLabel:)`: `GET /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/bindings/{roleIdOrLabel}`
- `delete(resourceSetIdOrLabel:roleIdOrLabel:)`: `DELETE /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/bindings/{roleIdOrLabel}`

### `OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members`

- `get(resourceSetIdOrLabel:roleIdOrLabel:_:)`: `GET /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/bindings/{roleIdOrLabel}/members`
- `update(resourceSetIdOrLabel:roleIdOrLabel:_:)`: `PATCH /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/bindings/{roleIdOrLabel}/members`
- `get(resourceSetIdOrLabel:roleIdOrLabel:memberId:)`: `GET /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/bindings/{roleIdOrLabel}/members/{memberId}`
- `delete(resourceSetIdOrLabel:roleIdOrLabel:memberId:)`: `DELETE /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/bindings/{roleIdOrLabel}/members/{memberId}`

### `OktaContracts3.Api.V1.Iam.ResourceSets.Resources`

- `get(resourceSetIdOrLabel:_:)`: `GET /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/resources`
- `create(resourceSetIdOrLabel:_:)`: `POST /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/resources`
- `update(resourceSetIdOrLabel:_:)`: `PATCH /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/resources`
- `get(resourceSetIdOrLabel:resourceId:)`: `GET /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/resources/{resourceId}`
- `replace(resourceSetIdOrLabel:resourceId:_:)`: `PUT /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/resources/{resourceId}`
- `delete(resourceSetIdOrLabel:resourceId:)`: `DELETE /api/v1/iam/resource-sets/{resourceSetIdOrLabel}/resources/{resourceId}`

### `OktaContracts3.Api.V1.Iam.Roles`

- `get(_:)`: `GET /api/v1/iam/roles`
- `create(_:)`: `POST /api/v1/iam/roles`
- `get(roleIdOrLabel:)`: `GET /api/v1/iam/roles/{roleIdOrLabel}`
- `replace(roleIdOrLabel:_:)`: `PUT /api/v1/iam/roles/{roleIdOrLabel}`
- `delete(roleIdOrLabel:)`: `DELETE /api/v1/iam/roles/{roleIdOrLabel}`

### `OktaContracts3.Api.V1.Iam.Roles.Permissions`

- `get(roleIdOrLabel:)`: `GET /api/v1/iam/roles/{roleIdOrLabel}/permissions`
- `get(roleIdOrLabel:permissionType:)`: `GET /api/v1/iam/roles/{roleIdOrLabel}/permissions/{permissionType}`
- `update(roleIdOrLabel:permissionType:_:)`: `POST /api/v1/iam/roles/{roleIdOrLabel}/permissions/{permissionType}`
- `replace(roleIdOrLabel:permissionType:_:)`: `PUT /api/v1/iam/roles/{roleIdOrLabel}/permissions/{permissionType}`
- `delete(roleIdOrLabel:permissionType:)`: `DELETE /api/v1/iam/roles/{roleIdOrLabel}/permissions/{permissionType}`

### `OktaContracts3.Api.V1.IdentitySources.Groups`

- `create(identitySourceId:_:)`: `POST /api/v1/identity-sources/{identitySourceId}/groups`
- `get(identitySourceId:groupOrExternalId:)`: `GET /api/v1/identity-sources/{identitySourceId}/groups/{groupOrExternalId}`
- `update(identitySourceId:groupOrExternalId:_:)`: `POST /api/v1/identity-sources/{identitySourceId}/groups/{groupOrExternalId}`
- `delete(identitySourceId:groupOrExternalId:)`: `DELETE /api/v1/identity-sources/{identitySourceId}/groups/{groupOrExternalId}`

### `OktaContracts3.Api.V1.IdentitySources.Groups.Membership`

- `get(identitySourceId:groupOrExternalId:_:)`: `GET /api/v1/identity-sources/{identitySourceId}/groups/{groupOrExternalId}/membership`
- `create(identitySourceId:groupOrExternalId:_:)`: `POST /api/v1/identity-sources/{identitySourceId}/groups/{groupOrExternalId}/membership`
- `delete(identitySourceId:groupOrExternalId:memberExternalId:)`: `DELETE /api/v1/identity-sources/{identitySourceId}/groups/{groupOrExternalId}/membership/{memberExternalId}`

### `OktaContracts3.Api.V1.IdentitySources.Sessions`

- `list(identitySourceId:)`: `GET /api/v1/identity-sources/{identitySourceId}/sessions`
- `create(identitySourceId:)`: `POST /api/v1/identity-sources/{identitySourceId}/sessions`
- `get(identitySourceId:sessionId:)`: `GET /api/v1/identity-sources/{identitySourceId}/sessions/{sessionId}`
- `delete(identitySourceId:sessionId:)`: `DELETE /api/v1/identity-sources/{identitySourceId}/sessions/{sessionId}`
- `bulkDelete(identitySourceId:sessionId:_:)`: `POST /api/v1/identity-sources/{identitySourceId}/sessions/{sessionId}/bulk-delete`
- `bulkGroupMembershipsDelete(identitySourceId:sessionId:_:)`: `POST /api/v1/identity-sources/{identitySourceId}/sessions/{sessionId}/bulk-group-memberships-delete`
- `bulkGroupMembershipsUpsert(identitySourceId:sessionId:_:)`: `POST /api/v1/identity-sources/{identitySourceId}/sessions/{sessionId}/bulk-group-memberships-upsert`
- `bulkGroupsDelete(identitySourceId:sessionId:_:)`: `POST /api/v1/identity-sources/{identitySourceId}/sessions/{sessionId}/bulk-groups-delete`
- `bulkGroupsUpsert(identitySourceId:sessionId:_:)`: `POST /api/v1/identity-sources/{identitySourceId}/sessions/{sessionId}/bulk-groups-upsert`
- `bulkUpsert(identitySourceId:sessionId:_:)`: `POST /api/v1/identity-sources/{identitySourceId}/sessions/{sessionId}/bulk-upsert`
- `startImport(identitySourceId:sessionId:)`: `POST /api/v1/identity-sources/{identitySourceId}/sessions/{sessionId}/start-import`

### `OktaContracts3.Api.V1.IdentitySources.Users`

- `create(identitySourceId:_:)`: `POST /api/v1/identity-sources/{identitySourceId}/users`
- `get(identitySourceId:externalId:)`: `GET /api/v1/identity-sources/{identitySourceId}/users/{externalId}`
- `replace(identitySourceId:externalId:_:)`: `PUT /api/v1/identity-sources/{identitySourceId}/users/{externalId}`
- `update(identitySourceId:externalId:_:)`: `PATCH /api/v1/identity-sources/{identitySourceId}/users/{externalId}`
- `delete(identitySourceId:externalId:)`: `DELETE /api/v1/identity-sources/{identitySourceId}/users/{externalId}`

### `OktaContracts4.Api.V1.Idps`

- `list(_:)`: `GET /api/v1/idps`
- `create(_:)`: `POST /api/v1/idps`
- `get(idpId:)`: `GET /api/v1/idps/{idpId}`
- `replace(idpId:_:)`: `PUT /api/v1/idps/{idpId}`
- `delete(idpId:)`: `DELETE /api/v1/idps/{idpId}`

### `OktaContracts4.Api.V1.Idps.Credentials.Csrs`

- `list(idpId:)`: `GET /api/v1/idps/{idpId}/credentials/csrs`
- `create(idpId:_:)`: `POST /api/v1/idps/{idpId}/credentials/csrs`
- `get(idpId:idpCsrId:)`: `GET /api/v1/idps/{idpId}/credentials/csrs/{idpCsrId}`
- `delete(idpId:idpCsrId:)`: `DELETE /api/v1/idps/{idpId}/credentials/csrs/{idpCsrId}`

### `OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle.Publish`

- `callAsFunction(idpId:idpCsrId:_:)`: `POST /api/v1/idps/{idpId}/credentials/csrs/{idpCsrId}/lifecycle/publish`
- `x509CaCert(idpId:idpCsrId:_:)`: `POST /api/v1/idps/{idpId}/credentials/csrs/{idpCsrId}/lifecycle/publish`
- `pemFile(idpId:idpCsrId:_:)`: `POST /api/v1/idps/{idpId}/credentials/csrs/{idpCsrId}/lifecycle/publish`

### `OktaContracts4.Api.V1.Idps.Credentials.Keys`

- `list(_:)`: `GET /api/v1/idps/credentials/keys`
- `create(_:)`: `POST /api/v1/idps/credentials/keys`
- `get(kid:)`: `GET /api/v1/idps/credentials/keys/{kid}`
- `replace(kid:_:)`: `PUT /api/v1/idps/credentials/keys/{kid}`
- `delete(kid:)`: `DELETE /api/v1/idps/credentials/keys/{kid}`
- `list(idpId:)`: `GET /api/v1/idps/{idpId}/credentials/keys`
- `get(idpId:kid:)`: `GET /api/v1/idps/{idpId}/credentials/keys/{kid}`
- `clone(idpId:kid:_:)`: `POST /api/v1/idps/{idpId}/credentials/keys/{kid}/clone`

### `OktaContracts4.Api.V1.Idps.Credentials.Keys.Active`

- `list(idpId:)`: `GET /api/v1/idps/{idpId}/credentials/keys/active`

### `OktaContracts4.Api.V1.Idps.Credentials.Keys.Generate`

- `callAsFunction(idpId:_:)`: `POST /api/v1/idps/{idpId}/credentials/keys/generate`

### `OktaContracts4.Api.V1.Idps.Lifecycle.Activate`

- `callAsFunction(idpId:)`: `POST /api/v1/idps/{idpId}/lifecycle/activate`

### `OktaContracts4.Api.V1.Idps.Lifecycle.Deactivate`

- `callAsFunction(idpId:)`: `POST /api/v1/idps/{idpId}/lifecycle/deactivate`

### `OktaContracts4.Api.V1.Idps.Users`

- `list(idpId:_:)`: `GET /api/v1/idps/{idpId}/users`
- `get(idpId:userId:)`: `GET /api/v1/idps/{idpId}/users/{userId}`
- `update(idpId:userId:_:)`: `POST /api/v1/idps/{idpId}/users/{userId}`
- `delete(idpId:userId:)`: `DELETE /api/v1/idps/{idpId}/users/{userId}`

### `OktaContracts4.Api.V1.Idps.Users.Credentials.Tokens`

- `list(idpId:userId:)`: `GET /api/v1/idps/{idpId}/users/{userId}/credentials/tokens`

### `OktaContracts4.Api.V1.InlineHooks`

- `list(_:)`: `GET /api/v1/inlineHooks`
- `create(_:)`: `POST /api/v1/inlineHooks`
- `get(inlineHookId:)`: `GET /api/v1/inlineHooks/{inlineHookId}`
- `update(inlineHookId:_:)`: `POST /api/v1/inlineHooks/{inlineHookId}`
- `replace(inlineHookId:_:)`: `PUT /api/v1/inlineHooks/{inlineHookId}`
- `delete(inlineHookId:)`: `DELETE /api/v1/inlineHooks/{inlineHookId}`
- `execute(inlineHookId:_:)`: `POST /api/v1/inlineHooks/{inlineHookId}/execute`

### `OktaContracts4.Api.V1.InlineHooks.Lifecycle.Activate`

- `callAsFunction(inlineHookId:)`: `POST /api/v1/inlineHooks/{inlineHookId}/lifecycle/activate`

### `OktaContracts4.Api.V1.InlineHooks.Lifecycle.Deactivate`

- `callAsFunction(inlineHookId:)`: `POST /api/v1/inlineHooks/{inlineHookId}/lifecycle/deactivate`

### `OktaContracts4.Api.V1.LogStreams`

- `list(_:)`: `GET /api/v1/logStreams`
- `create(_:)`: `POST /api/v1/logStreams`
- `get(logStreamId:)`: `GET /api/v1/logStreams/{logStreamId}`
- `replace(logStreamId:_:)`: `PUT /api/v1/logStreams/{logStreamId}`
- `delete(logStreamId:)`: `DELETE /api/v1/logStreams/{logStreamId}`

### `OktaContracts4.Api.V1.LogStreams.Lifecycle.Activate`

- `callAsFunction(logStreamId:)`: `POST /api/v1/logStreams/{logStreamId}/lifecycle/activate`

### `OktaContracts4.Api.V1.LogStreams.Lifecycle.Deactivate`

- `callAsFunction(logStreamId:)`: `POST /api/v1/logStreams/{logStreamId}/lifecycle/deactivate`

### `OktaContracts4.Api.V1.Logs`

- `list(_:)`: `GET /api/v1/logs`

### `OktaContracts4.Api.V1.Mappings`

- `list(_:)`: `GET /api/v1/mappings`
- `get(mappingId:)`: `GET /api/v1/mappings/{mappingId}`
- `update(mappingId:_:)`: `POST /api/v1/mappings/{mappingId}`

### `OktaContracts4.Api.V1.Meta.Schemas.Apps.Default`

- `get(appId:)`: `GET /api/v1/meta/schemas/apps/{appId}/default`
- `create(appId:_:)`: `POST /api/v1/meta/schemas/apps/{appId}/default`

### `OktaContracts4.Api.V1.Meta.Schemas.Group.Default`

- `get()`: `GET /api/v1/meta/schemas/group/default`
- `create(_:)`: `POST /api/v1/meta/schemas/group/default`

### `OktaContracts4.Api.V1.Meta.Schemas.LogStream`

- `list()`: `GET /api/v1/meta/schemas/logStream`
- `get(logStreamType:)`: `GET /api/v1/meta/schemas/logStream/{logStreamType}`

### `OktaContracts4.Api.V1.Meta.Schemas.User`

- `get(schemaId:)`: `GET /api/v1/meta/schemas/user/{schemaId}`
- `update(schemaId:_:)`: `POST /api/v1/meta/schemas/user/{schemaId}`

### `OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects`

- `list()`: `GET /api/v1/meta/schemas/user/linkedObjects`
- `create(_:)`: `POST /api/v1/meta/schemas/user/linkedObjects`
- `get(linkedObjectName:)`: `GET /api/v1/meta/schemas/user/linkedObjects/{linkedObjectName}`
- `delete(linkedObjectName:)`: `DELETE /api/v1/meta/schemas/user/linkedObjects/{linkedObjectName}`

### `OktaContracts4.Api.V1.Meta.Types.User`

- `list()`: `GET /api/v1/meta/types/user`
- `create(_:)`: `POST /api/v1/meta/types/user`
- `get(typeId:)`: `GET /api/v1/meta/types/user/{typeId}`
- `update(typeId:_:)`: `POST /api/v1/meta/types/user/{typeId}`
- `replace(typeId:_:)`: `PUT /api/v1/meta/types/user/{typeId}`
- `delete(typeId:)`: `DELETE /api/v1/meta/types/user/{typeId}`

### `OktaContracts4.Api.V1.Meta.Uischemas`

- `list()`: `GET /api/v1/meta/uischemas`
- `create(_:)`: `POST /api/v1/meta/uischemas`
- `get(id:)`: `GET /api/v1/meta/uischemas/{id}`
- `replace(id:_:)`: `PUT /api/v1/meta/uischemas/{id}`
- `delete(id:)`: `DELETE /api/v1/meta/uischemas/{id}`

### `OktaContracts4.Api.V1.Org`

- `get()`: `GET /api/v1/org`
- `create(_:)`: `POST /api/v1/org`
- `replace(_:)`: `PUT /api/v1/org`

### `OktaContracts4.Api.V1.Org.Captcha`

- `get()`: `GET /api/v1/org/captcha`
- `replace(_:)`: `PUT /api/v1/org/captcha`
- `delete()`: `DELETE /api/v1/org/captcha`

### `OktaContracts4.Api.V1.Org.Contacts`

- `list()`: `GET /api/v1/org/contacts`
- `get(contactType:)`: `GET /api/v1/org/contacts/{contactType}`
- `replace(contactType:_:)`: `PUT /api/v1/org/contacts/{contactType}`

### `OktaContracts4.Api.V1.Org.Email.Bounces.RemoveList`

- `callAsFunction(_:)`: `POST /api/v1/org/email/bounces/remove-list`

### `OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens`

- `list(_:)`: `GET /api/v1/org/factors/yubikey_token/tokens`
- `create(_:_:)`: `POST /api/v1/org/factors/yubikey_token/tokens`
- `get(tokenId:)`: `GET /api/v1/org/factors/yubikey_token/tokens/{tokenId}`

### `OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting`

- `get()`: `GET /api/v1/org/orgSettings/thirdPartyAdminSetting`
- `create(_:)`: `POST /api/v1/org/orgSettings/thirdPartyAdminSetting`

### `OktaContracts4.Api.V1.Org.Preferences`

- `get()`: `GET /api/v1/org/preferences`

### `OktaContracts4.Api.V1.Org.Preferences.HideEndUserFooter`

- `callAsFunction()`: `POST /api/v1/org/preferences/hideEndUserFooter`

### `OktaContracts4.Api.V1.Org.Preferences.ShowEndUserFooter`

- `callAsFunction()`: `POST /api/v1/org/preferences/showEndUserFooter`

### `OktaContracts4.Api.V1.Org.Privacy.Aerial`

- `get()`: `GET /api/v1/org/privacy/aerial`

### `OktaContracts4.Api.V1.Org.Privacy.Aerial.Grant`

- `callAsFunction(_:)`: `POST /api/v1/org/privacy/aerial/grant`

### `OktaContracts4.Api.V1.Org.Privacy.Aerial.Revoke`

- `callAsFunction(_:)`: `POST /api/v1/org/privacy/aerial/revoke`

### `OktaContracts4.Api.V1.Org.Privacy.OktaCommunication`

- `get()`: `GET /api/v1/org/privacy/oktaCommunication`

### `OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.OptIn`

- `callAsFunction()`: `POST /api/v1/org/privacy/oktaCommunication/optIn`

### `OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.OptOut`

- `callAsFunction()`: `POST /api/v1/org/privacy/oktaCommunication/optOut`

### `OktaContracts4.Api.V1.Org.Privacy.OktaSupport`

- `get()`: `GET /api/v1/org/privacy/oktaSupport`

### `OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue`

- `get()`: `GET /api/v1/org/privacy/oktaSupport/cases`
- `update(caseNumber:_:)`: `PATCH /api/v1/org/privacy/oktaSupport/cases/{caseNumber}`

### `OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Extend`

- `callAsFunction()`: `POST /api/v1/org/privacy/oktaSupport/extend`

### `OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Grant`

- `callAsFunction()`: `POST /api/v1/org/privacy/oktaSupport/grant`

### `OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Revoke`

- `callAsFunction()`: `POST /api/v1/org/privacy/oktaSupport/revoke`

### `OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting`

- `get()`: `GET /api/v1/org/settings/autoAssignAdminAppSetting`
- `create(_:)`: `POST /api/v1/org/settings/autoAssignAdminAppSetting`

### `OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting`

- `get()`: `GET /api/v1/org/settings/clientPrivilegesSetting`
- `replace(_:)`: `PUT /api/v1/org/settings/clientPrivilegesSetting`

### `OktaContracts4.Api.V1.Orgs`

- `create(_:)`: `POST /api/v1/orgs`

### `OktaContracts4.Api.V1.Policies`

- `list(_:)`: `GET /api/v1/policies`
- `create(_:_:)`: `POST /api/v1/policies`
- `get(policyId:_:)`: `GET /api/v1/policies/{policyId}`
- `replace(policyId:_:)`: `PUT /api/v1/policies/{policyId}`
- `delete(policyId:)`: `DELETE /api/v1/policies/{policyId}`
- `clone(policyId:)`: `POST /api/v1/policies/{policyId}/clone`

### `OktaContracts4.Api.V1.Policies.App`

- `list(policyId:)`: `GET /api/v1/policies/{policyId}/app`

### `OktaContracts4.Api.V1.Policies.Lifecycle.Activate`

- `callAsFunction(policyId:)`: `POST /api/v1/policies/{policyId}/lifecycle/activate`

### `OktaContracts4.Api.V1.Policies.Lifecycle.Deactivate`

- `callAsFunction(policyId:)`: `POST /api/v1/policies/{policyId}/lifecycle/deactivate`

### `OktaContracts4.Api.V1.Policies.Mappings`

- `list(policyId:)`: `GET /api/v1/policies/{policyId}/mappings`
- `create(policyId:_:)`: `POST /api/v1/policies/{policyId}/mappings`
- `get(policyId:mappingId:)`: `GET /api/v1/policies/{policyId}/mappings/{mappingId}`
- `delete(policyId:mappingId:)`: `DELETE /api/v1/policies/{policyId}/mappings/{mappingId}`

### `OktaContracts4.Api.V1.Policies.Rules`

- `list(policyId:_:)`: `GET /api/v1/policies/{policyId}/rules`
- `create(policyId:_:_:)`: `POST /api/v1/policies/{policyId}/rules`
- `get(policyId:ruleId:)`: `GET /api/v1/policies/{policyId}/rules/{ruleId}`
- `replace(policyId:ruleId:_:)`: `PUT /api/v1/policies/{policyId}/rules/{ruleId}`
- `delete(policyId:ruleId:)`: `DELETE /api/v1/policies/{policyId}/rules/{ruleId}`

### `OktaContracts4.Api.V1.Policies.Rules.Lifecycle.Activate`

- `callAsFunction(policyId:ruleId:)`: `POST /api/v1/policies/{policyId}/rules/{ruleId}/lifecycle/activate`

### `OktaContracts4.Api.V1.Policies.Rules.Lifecycle.Deactivate`

- `callAsFunction(policyId:ruleId:)`: `POST /api/v1/policies/{policyId}/rules/{ruleId}/lifecycle/deactivate`

### `OktaContracts4.Api.V1.Policies.Simulate`

- `callAsFunction(_:_:)`: `POST /api/v1/policies/simulate`

### `OktaContracts4.Api.V1.PrincipalRateLimits`

- `list(_:)`: `GET /api/v1/principal-rate-limits`
- `create(_:)`: `POST /api/v1/principal-rate-limits`
- `get(principalRateLimitId:)`: `GET /api/v1/principal-rate-limits/{principalRateLimitId}`
- `replace(principalRateLimitId:_:)`: `PUT /api/v1/principal-rate-limits/{principalRateLimitId}`

### `OktaContracts5.Api.V1.PushProviders`

- `list(_:)`: `GET /api/v1/push-providers`
- `create(_:)`: `POST /api/v1/push-providers`
- `get(pushProviderId:)`: `GET /api/v1/push-providers/{pushProviderId}`
- `replace(pushProviderId:_:)`: `PUT /api/v1/push-providers/{pushProviderId}`
- `delete(pushProviderId:)`: `DELETE /api/v1/push-providers/{pushProviderId}`

### `OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications`

- `get()`: `GET /api/v1/rate-limit-settings/admin-notifications`
- `replace(_:)`: `PUT /api/v1/rate-limit-settings/admin-notifications`

### `OktaContracts5.Api.V1.RateLimitSettings.PerClient`

- `get()`: `GET /api/v1/rate-limit-settings/per-client`
- `replace(_:)`: `PUT /api/v1/rate-limit-settings/per-client`

### `OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold`

- `get()`: `GET /api/v1/rate-limit-settings/warning-threshold`
- `replace(_:)`: `PUT /api/v1/rate-limit-settings/warning-threshold`

### `OktaContracts5.Api.V1.RealmAssignments`

- `list(_:)`: `GET /api/v1/realm-assignments`
- `create(_:)`: `POST /api/v1/realm-assignments`
- `get(assignmentId:)`: `GET /api/v1/realm-assignments/{assignmentId}`
- `replace(assignmentId:_:)`: `PUT /api/v1/realm-assignments/{assignmentId}`
- `delete(assignmentId:)`: `DELETE /api/v1/realm-assignments/{assignmentId}`

### `OktaContracts5.Api.V1.RealmAssignments.Lifecycle.Activate`

- `callAsFunction(assignmentId:)`: `POST /api/v1/realm-assignments/{assignmentId}/lifecycle/activate`

### `OktaContracts5.Api.V1.RealmAssignments.Lifecycle.Deactivate`

- `callAsFunction(assignmentId:)`: `POST /api/v1/realm-assignments/{assignmentId}/lifecycle/deactivate`

### `OktaContracts5.Api.V1.RealmAssignments.Operations`

- `list(_:)`: `GET /api/v1/realm-assignments/operations`
- `create(_:)`: `POST /api/v1/realm-assignments/operations`

### `OktaContracts5.Api.V1.Realms`

- `list(_:)`: `GET /api/v1/realms`
- `create(_:)`: `POST /api/v1/realms`
- `get(realmId:)`: `GET /api/v1/realms/{realmId}`
- `replace(realmId:_:)`: `PUT /api/v1/realms/{realmId}`
- `delete(realmId:)`: `DELETE /api/v1/realms/{realmId}`

### `OktaContracts5.Api.V1.Roles.Subscriptions`

- `list(roleRef:)`: `GET /api/v1/roles/{roleRef}/subscriptions`
- `get(roleRef:notificationType:)`: `GET /api/v1/roles/{roleRef}/subscriptions/{notificationType}`
- `subscribe(roleRef:notificationType:)`: `POST /api/v1/roles/{roleRef}/subscriptions/{notificationType}/subscribe`
- `unsubscribe(roleRef:notificationType:)`: `POST /api/v1/roles/{roleRef}/subscriptions/{notificationType}/unsubscribe`

### `OktaContracts5.Api.V1.SecurityEventsProviders`

- `list()`: `GET /api/v1/security-events-providers`
- `create(_:)`: `POST /api/v1/security-events-providers`
- `get(securityEventProviderId:)`: `GET /api/v1/security-events-providers/{securityEventProviderId}`
- `replace(securityEventProviderId:_:)`: `PUT /api/v1/security-events-providers/{securityEventProviderId}`
- `delete(securityEventProviderId:)`: `DELETE /api/v1/security-events-providers/{securityEventProviderId}`

### `OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle.Activate`

- `callAsFunction(securityEventProviderId:)`: `POST /api/v1/security-events-providers/{securityEventProviderId}/lifecycle/activate`

### `OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle.Deactivate`

- `callAsFunction(securityEventProviderId:)`: `POST /api/v1/security-events-providers/{securityEventProviderId}/lifecycle/deactivate`

### `OktaContracts5.Api.V1.Sessions`

- `get(sessionId:)`: `GET /api/v1/sessions/{sessionId}`
- `delete(sessionId:)`: `DELETE /api/v1/sessions/{sessionId}`

### `OktaContracts5.Api.V1.Sessions.Lifecycle.Refresh`

- `callAsFunction(sessionId:)`: `POST /api/v1/sessions/{sessionId}/lifecycle/refresh`

### `OktaContracts5.Api.V1.Ssf.Stream`

- `get(_:)`: `GET /api/v1/ssf/stream`
- `create(_:)`: `POST /api/v1/ssf/stream`
- `replace(_:)`: `PUT /api/v1/ssf/stream`
- `update(_:)`: `PATCH /api/v1/ssf/stream`
- `delete(_:)`: `DELETE /api/v1/ssf/stream`

### `OktaContracts5.Api.V1.Ssf.Stream.Status`

- `get(_:)`: `GET /api/v1/ssf/stream/status`

### `OktaContracts5.Api.V1.Ssf.Stream.Verification`

- `create(_:)`: `POST /api/v1/ssf/stream/verification`

### `OktaContracts5.Api.V1.TelephonyProviders`

- `list()`: `GET /api/v1/telephony-providers`
- `create(_:)`: `POST /api/v1/telephony-providers`
- `get(customTelephonyProviderId:)`: `GET /api/v1/telephony-providers/{customTelephonyProviderId}`
- `update(customTelephonyProviderId:_:)`: `PATCH /api/v1/telephony-providers/{customTelephonyProviderId}`
- `delete(customTelephonyProviderId:)`: `DELETE /api/v1/telephony-providers/{customTelephonyProviderId}`
- `setAsPrimary(customTelephonyProviderId:)`: `POST /api/v1/telephony-providers/{customTelephonyProviderId}/setAsPrimary`
- `test(customTelephonyProviderId:_:)`: `POST /api/v1/telephony-providers/{customTelephonyProviderId}/test`

### `OktaContracts5.Api.V1.TelephonyProviders.Lifecycle.Activate`

- `callAsFunction(customTelephonyProviderId:)`: `POST /api/v1/telephony-providers/{customTelephonyProviderId}/lifecycle/activate`

### `OktaContracts5.Api.V1.TelephonyProviders.Lifecycle.Deactivate`

- `callAsFunction(customTelephonyProviderId:)`: `POST /api/v1/telephony-providers/{customTelephonyProviderId}/lifecycle/deactivate`

### `OktaContracts5.Api.V1.Templates.Sms`

- `list(_:)`: `GET /api/v1/templates/sms`
- `create(_:)`: `POST /api/v1/templates/sms`
- `get(templateId:)`: `GET /api/v1/templates/sms/{templateId}`
- `update(templateId:_:)`: `POST /api/v1/templates/sms/{templateId}`
- `replace(templateId:_:)`: `PUT /api/v1/templates/sms/{templateId}`
- `delete(templateId:)`: `DELETE /api/v1/templates/sms/{templateId}`

### `OktaContracts5.Api.V1.Threats.Configuration`

- `get()`: `GET /api/v1/threats/configuration`
- `create(_:)`: `POST /api/v1/threats/configuration`

### `OktaContracts5.Api.V1.TrustedOrigins`

- `list(_:)`: `GET /api/v1/trustedOrigins`
- `create(_:)`: `POST /api/v1/trustedOrigins`
- `get(trustedOriginId:)`: `GET /api/v1/trustedOrigins/{trustedOriginId}`
- `replace(trustedOriginId:_:)`: `PUT /api/v1/trustedOrigins/{trustedOriginId}`
- `delete(trustedOriginId:)`: `DELETE /api/v1/trustedOrigins/{trustedOriginId}`

### `OktaContracts5.Api.V1.TrustedOrigins.Lifecycle.Activate`

- `callAsFunction(trustedOriginId:)`: `POST /api/v1/trustedOrigins/{trustedOriginId}/lifecycle/activate`

### `OktaContracts5.Api.V1.TrustedOrigins.Lifecycle.Deactivate`

- `callAsFunction(trustedOriginId:)`: `POST /api/v1/trustedOrigins/{trustedOriginId}/lifecycle/deactivate`

### `OktaContracts5.Api.V1.Users`

- `list(_:)`: `GET /api/v1/users`
- `create(_:_:)`: `POST /api/v1/users`
- `get(userId:_:)`: `GET /api/v1/users/{userId}`
- `update(userId:_:_:_:)`: `POST /api/v1/users/{userId}`
- `replace(userId:_:_:_:)`: `PUT /api/v1/users/{userId}`
- `delete(userId:_:_:)`: `DELETE /api/v1/users/{userId}`

### `OktaContracts5.Api.V1.Users.AppLinks`

- `list(userId:)`: `GET /api/v1/users/{userId}/appLinks`

### `OktaContracts5.Api.V1.Users.AuthenticatorEnrollments`

- `get(userId:_:)`: `GET /api/v1/users/{userId}/authenticator-enrollments`
- `get(userId:enrollmentId:_:)`: `GET /api/v1/users/{userId}/authenticator-enrollments/{enrollmentId}`
- `delete(userId:enrollmentId:)`: `DELETE /api/v1/users/{userId}/authenticator-enrollments/{enrollmentId}`

### `OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Phone`

- `create(userId:_:)`: `POST /api/v1/users/{userId}/authenticator-enrollments/phone`

### `OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Tac`

- `create(userId:_:)`: `POST /api/v1/users/{userId}/authenticator-enrollments/tac`

### `OktaContracts5.Api.V1.Users.Blocks`

- `list(userId:)`: `GET /api/v1/users/{userId}/blocks`

### `OktaContracts5.Api.V1.Users.Classification`

- `get(userId:)`: `GET /api/v1/users/{userId}/classification`
- `replace(userId:_:)`: `PUT /api/v1/users/{userId}/classification`

### `OktaContracts5.Api.V1.Users.Clients`

- `list(userId:)`: `GET /api/v1/users/{userId}/clients`

### `OktaContracts5.Api.V1.Users.Clients.Grants`

- `list(userId:clientId:_:)`: `GET /api/v1/users/{userId}/clients/{clientId}/grants`
- `delete(userId:clientId:)`: `DELETE /api/v1/users/{userId}/clients/{clientId}/grants`

### `OktaContracts5.Api.V1.Users.Clients.Tokens`

- `list(userId:clientId:_:)`: `GET /api/v1/users/{userId}/clients/{clientId}/tokens`
- `delete(userId:clientId:)`: `DELETE /api/v1/users/{userId}/clients/{clientId}/tokens`
- `get(userId:clientId:tokenId:_:)`: `GET /api/v1/users/{userId}/clients/{clientId}/tokens/{tokenId}`
- `delete(userId:clientId:tokenId:)`: `DELETE /api/v1/users/{userId}/clients/{clientId}/tokens/{tokenId}`

### `OktaContracts5.Api.V1.Users.Credentials.ChangePassword`

- `callAsFunction(userId:_:_:)`: `POST /api/v1/users/{userId}/credentials/change_password`

### `OktaContracts5.Api.V1.Users.Credentials.ChangeRecoveryQuestion`

- `callAsFunction(userId:_:)`: `POST /api/v1/users/{userId}/credentials/change_recovery_question`

### `OktaContracts5.Api.V1.Users.Credentials.ForgotPassword`

- `callAsFunction(userId:_:)`: `POST /api/v1/users/{userId}/credentials/forgot_password`

### `OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion`

- `callAsFunction(userId:_:_:)`: `POST /api/v1/users/{userId}/credentials/forgot_password_recovery_question`

### `OktaContracts5.Api.V1.Users.Devices`

- `list(userId:)`: `GET /api/v1/users/{userId}/devices`

### `OktaContracts5.Api.V1.Users.Factors`

- `list(userId:)`: `GET /api/v1/users/{userId}/factors`
- `create(userId:_:_:_:)`: `POST /api/v1/users/{userId}/factors`
- `get(userId:factorId:)`: `GET /api/v1/users/{userId}/factors/{factorId}`
- `delete(userId:factorId:_:)`: `DELETE /api/v1/users/{userId}/factors/{factorId}`
- `resend(userId:factorId:_:_:)`: `POST /api/v1/users/{userId}/factors/{factorId}/resend`
- `verify(userId:factorId:_:_:_:)`: `POST /api/v1/users/{userId}/factors/{factorId}/verify`

### `OktaContracts5.Api.V1.Users.Factors.Catalog`

- `list(userId:)`: `GET /api/v1/users/{userId}/factors/catalog`

### `OktaContracts5.Api.V1.Users.Factors.Lifecycle.Activate`

- `callAsFunction(userId:factorId:_:)`: `POST /api/v1/users/{userId}/factors/{factorId}/lifecycle/activate`

### `OktaContracts5.Api.V1.Users.Factors.Questions`

- `list(userId:)`: `GET /api/v1/users/{userId}/factors/questions`

### `OktaContracts5.Api.V1.Users.Factors.Transactions`

- `get(userId:factorId:transactionId:)`: `GET /api/v1/users/{userId}/factors/{factorId}/transactions/{transactionId}`

### `OktaContracts5.Api.V1.Users.Grants`

- `list(userId:_:)`: `GET /api/v1/users/{userId}/grants`
- `delete(userId:)`: `DELETE /api/v1/users/{userId}/grants`
- `get(userId:grantId:_:)`: `GET /api/v1/users/{userId}/grants/{grantId}`
- `delete(userId:grantId:)`: `DELETE /api/v1/users/{userId}/grants/{grantId}`

### `OktaContracts5.Api.V1.Users.Groups`

- `list(userId:)`: `GET /api/v1/users/{userId}/groups`

### `OktaContracts5.Api.V1.Users.Idps`

- `list(userId:)`: `GET /api/v1/users/{userId}/idps`

### `OktaContracts5.Api.V1.Users.Lifecycle.Activate`

- `callAsFunction(userId:_:)`: `POST /api/v1/users/{userId}/lifecycle/activate`

### `OktaContracts5.Api.V1.Users.Lifecycle.Deactivate`

- `callAsFunction(userId:_:_:)`: `POST /api/v1/users/{userId}/lifecycle/deactivate`

### `OktaContracts5.Api.V1.Users.Lifecycle.ExpirePassword`

- `callAsFunction(userId:)`: `POST /api/v1/users/{userId}/lifecycle/expire_password`

### `OktaContracts5.Api.V1.Users.Lifecycle.ExpirePasswordWithTempPassword`

- `callAsFunction(userId:_:)`: `POST /api/v1/users/{userId}/lifecycle/expire_password_with_temp_password`

### `OktaContracts5.Api.V1.Users.Lifecycle.Reactivate`

- `callAsFunction(userId:_:)`: `POST /api/v1/users/{userId}/lifecycle/reactivate`

### `OktaContracts5.Api.V1.Users.Lifecycle.ResetFactors`

- `callAsFunction(userId:)`: `POST /api/v1/users/{userId}/lifecycle/reset_factors`

### `OktaContracts5.Api.V1.Users.Lifecycle.ResetPassword`

- `callAsFunction(userId:_:)`: `POST /api/v1/users/{userId}/lifecycle/reset_password`

### `OktaContracts5.Api.V1.Users.Lifecycle.Suspend`

- `callAsFunction(userId:)`: `POST /api/v1/users/{userId}/lifecycle/suspend`

### `OktaContracts5.Api.V1.Users.Lifecycle.Unlock`

- `callAsFunction(userId:)`: `POST /api/v1/users/{userId}/lifecycle/unlock`

### `OktaContracts5.Api.V1.Users.Lifecycle.Unsuspend`

- `callAsFunction(userId:)`: `POST /api/v1/users/{userId}/lifecycle/unsuspend`

### `OktaContracts5.Api.V1.Users.LinkedObjects`

- `replace(userId:relationshipName:primaryUserId:)`: `PUT /api/v1/users/{userId}/linkedObjects/{relationshipName}/{primaryUserId}`
- `list(userId:relationshipName:)`: `GET /api/v1/users/{userId}/linkedObjects/{relationshipName}`
- `delete(userId:relationshipName:)`: `DELETE /api/v1/users/{userId}/linkedObjects/{relationshipName}`

### `OktaContracts5.Api.V1.Users.Risk`

- `get(userId:)`: `GET /api/v1/users/{userId}/risk`
- `replace(userId:_:)`: `PUT /api/v1/users/{userId}/risk`

### `OktaContracts5.Api.V1.Users.Roles`

- `list(userId:_:)`: `GET /api/v1/users/{userId}/roles`
- `create(userId:_:_:)`: `POST /api/v1/users/{userId}/roles`
- `get(userId:roleAssignmentId:)`: `GET /api/v1/users/{userId}/roles/{roleAssignmentId}`
- `delete(userId:roleAssignmentId:)`: `DELETE /api/v1/users/{userId}/roles/{roleAssignmentId}`

### `OktaContracts5.Api.V1.Users.Roles.Governance`

- `get(userId:roleAssignmentId:)`: `GET /api/v1/users/{userId}/roles/{roleAssignmentId}/governance`
- `get(userId:roleAssignmentId:grantId:)`: `GET /api/v1/users/{userId}/roles/{roleAssignmentId}/governance/{grantId}`

### `OktaContracts5.Api.V1.Users.Roles.Governance.Resources`

- `get(userId:roleAssignmentId:grantId:)`: `GET /api/v1/users/{userId}/roles/{roleAssignmentId}/governance/{grantId}/resources`

### `OktaContracts5.Api.V1.Users.Roles.Targets`

- `list(userId:roleAssignmentId:_:)`: `GET /api/v1/users/{userId}/roles/{roleAssignmentId}/targets`

### `OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps`

- `list(userId:roleAssignmentId:_:)`: `GET /api/v1/users/{userId}/roles/{roleAssignmentId}/targets/catalog/apps`
- `replace(userId:roleAssignmentId:)`: `PUT /api/v1/users/{userId}/roles/{roleAssignmentId}/targets/catalog/apps`
- `replace(userId:roleAssignmentId:appName:)`: `PUT /api/v1/users/{userId}/roles/{roleAssignmentId}/targets/catalog/apps/{appName}`
- `delete(userId:roleAssignmentId:appName:)`: `DELETE /api/v1/users/{userId}/roles/{roleAssignmentId}/targets/catalog/apps/{appName}`
- `replace(userId:roleAssignmentId:appName:appId:)`: `PUT /api/v1/users/{userId}/{roleAssignmentId}/targets/catalog/apps/{appName}/{appId}`
- `delete(userId:roleAssignmentId:appName:appId:)`: `DELETE /api/v1/users/{userId}/{roleAssignmentId}/targets/catalog/apps/{appName}/{appId}`

### `OktaContracts5.Api.V1.Users.Roles.Targets.Groups`

- `list(userId:roleAssignmentId:_:)`: `GET /api/v1/users/{userId}/roles/{roleAssignmentId}/targets/groups`
- `replace(userId:roleAssignmentId:groupId:)`: `PUT /api/v1/users/{userId}/roles/{roleAssignmentId}/targets/groups/{groupId}`
- `delete(userId:roleAssignmentId:groupId:)`: `DELETE /api/v1/users/{userId}/roles/{roleAssignmentId}/targets/groups/{groupId}`

### `OktaContracts5.Api.V1.Users.Sessions`

- `delete(userId:_:)`: `DELETE /api/v1/users/{userId}/sessions`

### `OktaContracts5.Api.V1.Users.Subscriptions`

- `list(userId:)`: `GET /api/v1/users/{userId}/subscriptions`
- `get(userId:notificationType:)`: `GET /api/v1/users/{userId}/subscriptions/{notificationType}`
- `subscribe(userId:notificationType:)`: `POST /api/v1/users/{userId}/subscriptions/{notificationType}/subscribe`
- `unsubscribe(userId:notificationType:)`: `POST /api/v1/users/{userId}/subscriptions/{notificationType}/unsubscribe`

### `OktaContracts6.Api.V1.Zones`

- `list(_:)`: `GET /api/v1/zones`
- `create(_:)`: `POST /api/v1/zones`
- `get(zoneId:)`: `GET /api/v1/zones/{zoneId}`
- `replace(zoneId:_:)`: `PUT /api/v1/zones/{zoneId}`
- `delete(zoneId:)`: `DELETE /api/v1/zones/{zoneId}`

### `OktaContracts6.Api.V1.Zones.Lifecycle.Activate`

- `callAsFunction(zoneId:)`: `POST /api/v1/zones/{zoneId}/lifecycle/activate`

### `OktaContracts6.Api.V1.Zones.Lifecycle.Deactivate`

- `callAsFunction(zoneId:)`: `POST /api/v1/zones/{zoneId}/lifecycle/deactivate`

## Laws

- `Okta.API.Laws.reads(_:)`

## Left out

- Okta's other APIs (the OpenID Connect and OAuth endpoints that sign users in, the Identity Governance API): this package is the Management API as Okta describes it.
- Getting a token: `Okta.client(at:token:over:)` sends the API token or the access token it is given.
- Following `Link` headers from page to page: a list gives one page.

## Notice

`Tests/Fixtures/openapi.yaml` is Okta's own description, 726 operations, copied unchanged from [okta/okta-management-openapi-spec](https://github.com/okta/okta-management-openapi-spec/blob/68eed9d2039a/dist/current/management-oneOfInheritance.yaml). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Okta, which neither makes nor endorses it.

The generated code differs from the description where the corrections in `Tests/Fixtures/profile.json` say: one name for one path parameter, and the SAML metadata of an app as the bytes it is. `swift run --traits Generator "Okta Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
