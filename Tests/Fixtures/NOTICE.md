# Notice

`openapi.yaml` in this folder is Okta's description of its Management API, copied from
https://github.com/okta/okta-management-openapi-spec at commit `68eed9d2039a59b5c7cf045ba1993a6cac7e0ec5`, where it is
`dist/current/management-oneOfInheritance.yaml`, version 2026.44.0. It was copied on 27 December 2026. The newest commit
then, `ec20a8e9f2f204912d9b0f03a866ea5d181e69d5`, holds the same file. The file says it is licensed under the Apache
License 2.0; that repository has no licence file, so `LICENSE` holds the licence's standard text. The file names
Okta's developer terms at https://developer.okta.com/terms/.

The file was not changed.

It is the fuller file of its folder: `management-minimal.yaml` states only the base schema where a reply or a body is one
of several, and `management-noEnums-*` drops the enumerations. The `dev` files are of the earlier version 2026.03.0.

## Corrections

The generator reads the description with the corrections of `profile.json`.

| Correction | Why |
|---|---|
| one name for one path parameter: `userId` for `id` and `userIdOrLogin` below `/api/v1/users`, `roleAssignmentId` for `roleIdOrEncodedRoleId`, `methodType` for `webAuthnMethodType`, `relationshipName` for `primaryRelationshipName` | the description names one place in several ways, which would give one place several steps in the chain of calls |
| `GET /api/v1/apps/{appId}/sso/saml/metadata` gives its XML document as bytes | the description states no schema for it |

The names of `steps` and `operations` in `profile.json` are this package's own.

The shape of a refusal (`errorCode`, `errorSummary`) follows the schema `Error` of the description.
