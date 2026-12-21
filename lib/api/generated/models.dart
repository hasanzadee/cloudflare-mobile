// GENERATED CODE — DO NOT EDIT BY HAND.
//
// Produced by tool/openapi/generate.dart from spec/openapi.json.
// Re-run `dart run tool/openapi/generate.dart` after changing the spec or
// tool/openapi/allowlist.yaml.

import '../coerce.dart';

class Account {
  const Account({
    this.createdOn,
    this.id,
    this.legacyFlags,
    this.managedBy,
    this.name,
    this.settings,
    this.type_,
    this.extra = const <String, Object?>{},
  });

  factory Account.fromJson(Map<String, Object?> json) => Account(
    createdOn: asString(json['created_on']),
    id: asString(json['id']),
    legacyFlags: asModel(json['legacy_flags'], AccountLegacyFlags.fromJson),
    managedBy: asModel(json['managed_by'], AccountManagedBy.fromJson),
    name: asString(json['name']),
    settings: asModel(json['settings'], AccountSettings.fromJson),
    type_: json['type'],
    extra: extraOf(json, _knownKeys),
  );

  /// Timestamp for the creation of the account
  final String? createdOn;

  /// Identifier
  final String? id;

  /// Legacy account flags.
  final AccountLegacyFlags? legacyFlags;

  /// Parent container details
  final AccountManagedBy? managedBy;

  /// Account name. When creating or updating an account, the name is limited to
  /// 65 UTF-8 bytes.
  final String? name;

  /// Account settings
  final AccountSettings? settings;

  /// Allowed values: `standard`, `enterprise`.
  final Object? type_;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'created_on',
    'id',
    'legacy_flags',
    'managed_by',
    'name',
    'settings',
    'type',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (createdOn != null) 'created_on': createdOn!,
    if (id != null) 'id': id!,
    if (legacyFlags != null) 'legacy_flags': legacyFlags!.toJson(),
    if (managedBy != null) 'managed_by': managedBy!.toJson(),
    if (name != null) 'name': name!,
    if (settings != null) 'settings': settings!.toJson(),
    if (type_ != null) 'type': type_!,
  };

  Account copyWith({
    String? createdOn,
    String? id,
    AccountLegacyFlags? legacyFlags,
    AccountManagedBy? managedBy,
    String? name,
    AccountSettings? settings,
    Object? type_,
    Map<String, Object?>? extra,
  }) => Account(
    createdOn: createdOn ?? this.createdOn,
    id: id ?? this.id,
    legacyFlags: legacyFlags ?? this.legacyFlags,
    managedBy: managedBy ?? this.managedBy,
    name: name ?? this.name,
    settings: settings ?? this.settings,
    type_: type_ ?? this.type_,
    extra: extra ?? this.extra,
  );
}

/// Legacy account flags.
class AccountLegacyFlags {
  const AccountLegacyFlags({
    this.enterpriseZoneQuota,
    this.extra = const <String, Object?>{},
  });

  factory AccountLegacyFlags.fromJson(Map<String, Object?> json) =>
      AccountLegacyFlags(
        enterpriseZoneQuota: asModel(
          json['enterprise_zone_quota'],
          AccountLegacyFlagsEnterpriseZoneQuota.fromJson,
        ),
        extra: extraOf(json, _knownKeys),
      );

  /// Enterprise zone quota for standard and enterprise accounts. Accounts without
  /// a quota have a maximum of 0.
  final AccountLegacyFlagsEnterpriseZoneQuota? enterpriseZoneQuota;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'enterprise_zone_quota'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enterpriseZoneQuota != null)
      'enterprise_zone_quota': enterpriseZoneQuota!.toJson(),
  };

  AccountLegacyFlags copyWith({
    AccountLegacyFlagsEnterpriseZoneQuota? enterpriseZoneQuota,
    Map<String, Object?>? extra,
  }) => AccountLegacyFlags(
    enterpriseZoneQuota: enterpriseZoneQuota ?? this.enterpriseZoneQuota,
    extra: extra ?? this.extra,
  );
}

/// Enterprise zone quota for standard and enterprise accounts. Accounts without
/// a quota have a maximum of 0.
class AccountLegacyFlagsEnterpriseZoneQuota {
  const AccountLegacyFlagsEnterpriseZoneQuota({
    this.available,
    this.current,
    this.maximum,
    this.extra = const <String, Object?>{},
  });

  factory AccountLegacyFlagsEnterpriseZoneQuota.fromJson(
    Map<String, Object?> json,
  ) => AccountLegacyFlagsEnterpriseZoneQuota(
    available: asInt(json['available']),
    current: asInt(json['current']),
    maximum: asInt(json['maximum']),
    extra: extraOf(json, _knownKeys),
  );

  /// Number of additional Enterprise zones available. Returns 0 if the quota is
  /// not allocated or is exhausted.
  final int? available;

  /// Current number of Enterprise zones.
  final int? current;

  /// Maximum number of Enterprise zones allowed.
  final int? maximum;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'available', 'current', 'maximum'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (available != null) 'available': available!,
    if (current != null) 'current': current!,
    if (maximum != null) 'maximum': maximum!,
  };

  AccountLegacyFlagsEnterpriseZoneQuota copyWith({
    int? available,
    int? current,
    int? maximum,
    Map<String, Object?>? extra,
  }) => AccountLegacyFlagsEnterpriseZoneQuota(
    available: available ?? this.available,
    current: current ?? this.current,
    maximum: maximum ?? this.maximum,
    extra: extra ?? this.extra,
  );
}

/// Parent container details
class AccountManagedBy {
  const AccountManagedBy({
    this.parentOrgId,
    this.parentOrgName,
    this.rootOrgId,
    this.shouldDisplayParentOrgs,
    this.extra = const <String, Object?>{},
  });

  factory AccountManagedBy.fromJson(Map<String, Object?> json) =>
      AccountManagedBy(
        parentOrgId: asString(json['parent_org_id']),
        parentOrgName: asString(json['parent_org_name']),
        rootOrgId: asString(json['root_org_id']),
        shouldDisplayParentOrgs: asBool(json['should_display_parent_orgs']),
        extra: extraOf(json, _knownKeys),
      );

  /// ID of the parent Organization, if one exists
  final String? parentOrgId;

  /// Name of the parent Organization, if one exists
  final String? parentOrgName;

  /// ID of the root Organization, if one exists
  final String? rootOrgId;

  /// Indicates whether the parent Organization hierarchy should be displayed
  final bool? shouldDisplayParentOrgs;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'parent_org_id',
    'parent_org_name',
    'root_org_id',
    'should_display_parent_orgs',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (parentOrgId != null) 'parent_org_id': parentOrgId!,
    if (parentOrgName != null) 'parent_org_name': parentOrgName!,
    if (rootOrgId != null) 'root_org_id': rootOrgId!,
    if (shouldDisplayParentOrgs != null)
      'should_display_parent_orgs': shouldDisplayParentOrgs!,
  };

  AccountManagedBy copyWith({
    String? parentOrgId,
    String? parentOrgName,
    String? rootOrgId,
    bool? shouldDisplayParentOrgs,
    Map<String, Object?>? extra,
  }) => AccountManagedBy(
    parentOrgId: parentOrgId ?? this.parentOrgId,
    parentOrgName: parentOrgName ?? this.parentOrgName,
    rootOrgId: rootOrgId ?? this.rootOrgId,
    shouldDisplayParentOrgs:
        shouldDisplayParentOrgs ?? this.shouldDisplayParentOrgs,
    extra: extra ?? this.extra,
  );
}

/// Account settings
class AccountSettings {
  const AccountSettings({
    this.abuseContactEmail,
    this.enforceTwofactor,
    this.extra = const <String, Object?>{},
  });

  factory AccountSettings.fromJson(Map<String, Object?> json) =>
      AccountSettings(
        abuseContactEmail: asString(json['abuse_contact_email']),
        enforceTwofactor: asBool(json['enforce_twofactor']),
        extra: extraOf(json, _knownKeys),
      );

  /// Sets an abuse contact email to notify for abuse reports.
  final String? abuseContactEmail;

  /// Indicates whether membership in this account requires that Two-Factor
  /// Authentication is enabled
  final bool? enforceTwofactor;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'abuse_contact_email',
    'enforce_twofactor',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (abuseContactEmail != null) 'abuse_contact_email': abuseContactEmail!,
    if (enforceTwofactor != null) 'enforce_twofactor': enforceTwofactor!,
  };

  AccountSettings copyWith({
    String? abuseContactEmail,
    bool? enforceTwofactor,
    Map<String, Object?>? extra,
  }) => AccountSettings(
    abuseContactEmail: abuseContactEmail ?? this.abuseContactEmail,
    enforceTwofactor: enforceTwofactor ?? this.enforceTwofactor,
    extra: extra ?? this.extra,
  );
}

/// Controls features that modify the routing of requests to pools and origins
/// in response to dynamic conditions, such as during the interval between
/// active health monitoring requests. For example, zero-downtime failover
/// occurs immediately when an origin becomes unavailable due to HTTP 521, 522,
/// or 523 response codes. If there is another healthy origin in the same pool,
/// the request is retried once against this alternate origin.
class AdaptiveRouting {
  const AdaptiveRouting({
    this.failoverAcrossPools,
    this.extra = const <String, Object?>{},
  });

  factory AdaptiveRouting.fromJson(Map<String, Object?> json) =>
      AdaptiveRouting(
        failoverAcrossPools: asBool(json['failover_across_pools']),
        extra: extraOf(json, _knownKeys),
      );

  /// Extends zero-downtime failover of requests to healthy origins from alternate
  /// pools, when no healthy alternate exists in the same pool, according to the
  /// failover order defined by traffic and origin steering. When set false (the
  /// default) zero-downtime failover will only occur between origins within the
  /// same pool. See `session_affinity_attributes` for control over when sessions
  /// are broken or reassigned.
  final bool? failoverAcrossPools;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'failover_across_pools'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (failoverAcrossPools != null)
      'failover_across_pools': failoverAcrossPools!,
  };

  AdaptiveRouting copyWith({
    bool? failoverAcrossPools,
    Map<String, Object?>? extra,
  }) => AdaptiveRouting(
    failoverAcrossPools: failoverAcrossPools ?? this.failoverAcrossPools,
    extra: extra ?? this.extra,
  );
}

class Addresses {
  const Addresses({
    this.created,
    this.email,
    this.id,
    this.modified,
    this.tag,
    this.verified,
    this.extra = const <String, Object?>{},
  });

  factory Addresses.fromJson(Map<String, Object?> json) => Addresses(
    created: asString(json['created']),
    email: asString(json['email']),
    id: asString(json['id']),
    modified: asString(json['modified']),
    tag: asString(json['tag']),
    verified: asString(json['verified']),
    extra: extraOf(json, _knownKeys),
  );

  /// The date and time the destination address has been created.
  final String? created;

  /// The contact email address of the user.
  final String? email;

  /// Destination address identifier.
  final String? id;

  /// The date and time the destination address was last modified.
  final String? modified;

  /// Destination address tag. (Deprecated, replaced by destination address
  /// identifier)
  final String? tag;

  /// The date and time the destination address has been verified. Null means not
  /// verified yet.
  final String? verified;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'created',
    'email',
    'id',
    'modified',
    'tag',
    'verified',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (created != null) 'created': created!,
    if (email != null) 'email': email!,
    if (id != null) 'id': id!,
    if (modified != null) 'modified': modified!,
    if (tag != null) 'tag': tag!,
    if (verified != null) 'verified': verified!,
  };

  Addresses copyWith({
    String? created,
    String? email,
    String? id,
    String? modified,
    String? tag,
    String? verified,
    Map<String, Object?>? extra,
  }) => Addresses(
    created: created ?? this.created,
    email: email ?? this.email,
    id: id ?? this.id,
    modified: modified ?? this.modified,
    tag: tag ?? this.tag,
    verified: verified ?? this.verified,
    extra: extra ?? this.extra,
  );
}

class AppPolicyResponse {
  const AppPolicyResponse({
    this.createdAt,
    this.decision,
    this.exclude,
    this.id,
    this.include,
    this.name,
    this.policyResolutionAccountId,
    this.require,
    this.updatedAt,
    this.approvalGroups,
    this.approvalRequired,
    this.connectionRules,
    this.isolationRequired,
    this.mfaConfig,
    this.purposeJustificationPrompt,
    this.purposeJustificationRequired,
    this.sessionDuration,
    this.accountId,
    this.precedence,
    this.extra = const <String, Object?>{},
  });

  factory AppPolicyResponse.fromJson(
    Map<String, Object?> json,
  ) => AppPolicyResponse(
    createdAt: asString(json['created_at']),
    decision: asString(json['decision']),
    exclude: asModelList(json['exclude'], Rule2.fromJson),
    id: asString(json['id']),
    include: asModelList(json['include'], Rule2.fromJson),
    name: asString(json['name']),
    policyResolutionAccountId: asString(json['policy_resolution_account_id']),
    require: asModelList(json['require'], Rule2.fromJson),
    updatedAt: asString(json['updated_at']),
    approvalGroups: asModelList(
      json['approval_groups'],
      ApprovalGroup.fromJson,
    ),
    approvalRequired: asBool(json['approval_required']),
    connectionRules: asModel(
      json['connection_rules'],
      ConnectionRules.fromJson,
    ),
    isolationRequired: asBool(json['isolation_required']),
    mfaConfig: asModel(json['mfa_config'], MfaConfig.fromJson),
    purposeJustificationPrompt: asString(json['purpose_justification_prompt']),
    purposeJustificationRequired: asBool(
      json['purpose_justification_required'],
    ),
    sessionDuration: asString(json['session_duration']),
    accountId: asString(json['account_id']),
    precedence: asInt(json['precedence']),
    extra: extraOf(json, _knownKeys),
  );

  final String? createdAt;

  /// The action Access will take if a user matches this policy. Infrastructure
  /// application policies can only use the Allow action. Allowed values: `allow`,
  /// `deny`, `non_identity`, `bypass`.
  final String? decision;

  /// Rules evaluated with a NOT logical operator. To match the policy, a user
  /// cannot meet any of the Exclude rules.
  final List<Rule2>? exclude;

  /// The UUID of the policy
  final String? id;

  /// Rules evaluated with an OR logical operator. A user needs to meet only one
  /// of the Include rules.
  final List<Rule2>? include;

  /// The name of the Access policy.
  final String? name;

  /// The account ID used to resolve policy resources and identity for
  /// cross-account WARP authentication. The account must be trusted by the
  /// account that owns this policy.
  final String? policyResolutionAccountId;

  /// Rules evaluated with an AND logical operator. To match the policy, a user
  /// must meet all of the Require rules.
  final List<Rule2>? require;
  final String? updatedAt;

  /// Administrators who can approve a temporary authentication request.
  final List<ApprovalGroup>? approvalGroups;

  /// Requires the user to request access from an administrator at the start of
  /// each session.
  final bool? approvalRequired;

  /// The rules that define how users may connect to targets secured by your
  /// application.
  final ConnectionRules? connectionRules;

  /// Require this application to be served in an isolated browser for users
  /// matching this policy. 'Client Web Isolation' must be on for the account in
  /// order to use this feature.
  final bool? isolationRequired;

  /// Configures multi-factor authentication (MFA) settings.
  final MfaConfig? mfaConfig;

  /// A custom message that will appear on the purpose justification screen.
  final String? purposeJustificationPrompt;

  /// Require users to enter a justification when they log in to the application.
  final bool? purposeJustificationRequired;

  /// The amount of time that tokens issued for the application will be valid.
  /// Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or
  /// µs), ms, s, m, h.
  final String? sessionDuration;

  /// Identifier.
  final String? accountId;

  /// The order of execution for this policy. Must be unique for each policy
  /// within an app.
  final int? precedence;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'created_at',
    'decision',
    'exclude',
    'id',
    'include',
    'name',
    'policy_resolution_account_id',
    'require',
    'updated_at',
    'approval_groups',
    'approval_required',
    'connection_rules',
    'isolation_required',
    'mfa_config',
    'purpose_justification_prompt',
    'purpose_justification_required',
    'session_duration',
    'account_id',
    'precedence',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (createdAt != null) 'created_at': createdAt!,
    if (decision != null) 'decision': decision!,
    if (exclude != null) 'exclude': exclude!.map((e) => e.toJson()).toList(),
    if (id != null) 'id': id!,
    if (include != null) 'include': include!.map((e) => e.toJson()).toList(),
    if (name != null) 'name': name!,
    if (policyResolutionAccountId != null)
      'policy_resolution_account_id': policyResolutionAccountId!,
    if (require != null) 'require': require!.map((e) => e.toJson()).toList(),
    if (updatedAt != null) 'updated_at': updatedAt!,
    if (approvalGroups != null)
      'approval_groups': approvalGroups!.map((e) => e.toJson()).toList(),
    if (approvalRequired != null) 'approval_required': approvalRequired!,
    if (connectionRules != null) 'connection_rules': connectionRules!.toJson(),
    if (isolationRequired != null) 'isolation_required': isolationRequired!,
    if (mfaConfig != null) 'mfa_config': mfaConfig!.toJson(),
    if (purposeJustificationPrompt != null)
      'purpose_justification_prompt': purposeJustificationPrompt!,
    if (purposeJustificationRequired != null)
      'purpose_justification_required': purposeJustificationRequired!,
    if (sessionDuration != null) 'session_duration': sessionDuration!,
    if (accountId != null) 'account_id': accountId!,
    if (precedence != null) 'precedence': precedence!,
  };

  AppPolicyResponse copyWith({
    String? createdAt,
    String? decision,
    List<Rule2>? exclude,
    String? id,
    List<Rule2>? include,
    String? name,
    String? policyResolutionAccountId,
    List<Rule2>? require,
    String? updatedAt,
    List<ApprovalGroup>? approvalGroups,
    bool? approvalRequired,
    ConnectionRules? connectionRules,
    bool? isolationRequired,
    MfaConfig? mfaConfig,
    String? purposeJustificationPrompt,
    bool? purposeJustificationRequired,
    String? sessionDuration,
    String? accountId,
    int? precedence,
    Map<String, Object?>? extra,
  }) => AppPolicyResponse(
    createdAt: createdAt ?? this.createdAt,
    decision: decision ?? this.decision,
    exclude: exclude ?? this.exclude,
    id: id ?? this.id,
    include: include ?? this.include,
    name: name ?? this.name,
    policyResolutionAccountId:
        policyResolutionAccountId ?? this.policyResolutionAccountId,
    require: require ?? this.require,
    updatedAt: updatedAt ?? this.updatedAt,
    approvalGroups: approvalGroups ?? this.approvalGroups,
    approvalRequired: approvalRequired ?? this.approvalRequired,
    connectionRules: connectionRules ?? this.connectionRules,
    isolationRequired: isolationRequired ?? this.isolationRequired,
    mfaConfig: mfaConfig ?? this.mfaConfig,
    purposeJustificationPrompt:
        purposeJustificationPrompt ?? this.purposeJustificationPrompt,
    purposeJustificationRequired:
        purposeJustificationRequired ?? this.purposeJustificationRequired,
    sessionDuration: sessionDuration ?? this.sessionDuration,
    accountId: accountId ?? this.accountId,
    precedence: precedence ?? this.precedence,
    extra: extra ?? this.extra,
  );
}

class AppPolicyResult {
  const AppPolicyResult({
    this.createdAt,
    this.decision,
    this.exclude,
    this.id,
    this.include,
    this.name,
    this.policyResolutionAccountId,
    this.require,
    this.updatedAt,
    this.approvalGroups,
    this.approvalRequired,
    this.connectionRules,
    this.isolationRequired,
    this.mfaConfig,
    this.purposeJustificationPrompt,
    this.purposeJustificationRequired,
    this.sessionDuration,
    this.accountId,
    this.precedence,
    this.extra = const <String, Object?>{},
  });

  factory AppPolicyResult.fromJson(
    Map<String, Object?> json,
  ) => AppPolicyResult(
    createdAt: asString(json['created_at']),
    decision: asString(json['decision']),
    exclude: asModelList(json['exclude'], Rule2.fromJson),
    id: asString(json['id']),
    include: asModelList(json['include'], Rule2.fromJson),
    name: asString(json['name']),
    policyResolutionAccountId: asString(json['policy_resolution_account_id']),
    require: asModelList(json['require'], Rule2.fromJson),
    updatedAt: asString(json['updated_at']),
    approvalGroups: asModelList(
      json['approval_groups'],
      ApprovalGroup.fromJson,
    ),
    approvalRequired: asBool(json['approval_required']),
    connectionRules: asModel(
      json['connection_rules'],
      ConnectionRulesInfra.fromJson,
    ),
    isolationRequired: asBool(json['isolation_required']),
    mfaConfig: asModel(json['mfa_config'], InfraMfaConfig.fromJson),
    purposeJustificationPrompt: asString(json['purpose_justification_prompt']),
    purposeJustificationRequired: asBool(
      json['purpose_justification_required'],
    ),
    sessionDuration: asString(json['session_duration']),
    accountId: asString(json['account_id']),
    precedence: asInt(json['precedence']),
    extra: extraOf(json, _knownKeys),
  );

  final String? createdAt;

  /// The action Access will take if a user matches this policy. Infrastructure
  /// application policies can only use the Allow action. Allowed values: `allow`,
  /// `deny`, `non_identity`, `bypass`.
  final String? decision;

  /// Rules evaluated with a NOT logical operator. To match the policy, a user
  /// cannot meet any of the Exclude rules.
  final List<Rule2>? exclude;

  /// The UUID of the policy
  final String? id;

  /// Rules evaluated with an OR logical operator. A user needs to meet only one
  /// of the Include rules.
  final List<Rule2>? include;

  /// The name of the Access policy.
  final String? name;

  /// The account ID used to resolve policy resources and identity for
  /// cross-account WARP authentication. The account must be trusted by the
  /// account that owns this policy.
  final String? policyResolutionAccountId;

  /// Rules evaluated with an AND logical operator. To match the policy, a user
  /// must meet all of the Require rules.
  final List<Rule2>? require;
  final String? updatedAt;

  /// Administrators who can approve a temporary authentication request.
  final List<ApprovalGroup>? approvalGroups;

  /// Requires the user to request access from an administrator at the start of
  /// each session.
  final bool? approvalRequired;

  /// The rules that define how users may connect to the targets secured by your
  /// application.
  final ConnectionRulesInfra? connectionRules;

  /// Require this application to be served in an isolated browser for users
  /// matching this policy. 'Client Web Isolation' must be on for the account in
  /// order to use this feature.
  final bool? isolationRequired;

  /// Configures multi-factor authentication (MFA) settings for infrastructure
  /// applications.
  final InfraMfaConfig? mfaConfig;

  /// A custom message that will appear on the purpose justification screen.
  final String? purposeJustificationPrompt;

  /// Require users to enter a justification when they log in to the application.
  final bool? purposeJustificationRequired;

  /// The amount of time that tokens issued for the application will be valid.
  /// Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or
  /// µs), ms, s, m, h.
  final String? sessionDuration;

  /// Identifier.
  final String? accountId;

  /// The order of execution for this policy. Must be unique for each policy
  /// within an app.
  final int? precedence;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'created_at',
    'decision',
    'exclude',
    'id',
    'include',
    'name',
    'policy_resolution_account_id',
    'require',
    'updated_at',
    'approval_groups',
    'approval_required',
    'connection_rules',
    'isolation_required',
    'mfa_config',
    'purpose_justification_prompt',
    'purpose_justification_required',
    'session_duration',
    'account_id',
    'precedence',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (createdAt != null) 'created_at': createdAt!,
    if (decision != null) 'decision': decision!,
    if (exclude != null) 'exclude': exclude!.map((e) => e.toJson()).toList(),
    if (id != null) 'id': id!,
    if (include != null) 'include': include!.map((e) => e.toJson()).toList(),
    if (name != null) 'name': name!,
    if (policyResolutionAccountId != null)
      'policy_resolution_account_id': policyResolutionAccountId!,
    if (require != null) 'require': require!.map((e) => e.toJson()).toList(),
    if (updatedAt != null) 'updated_at': updatedAt!,
    if (approvalGroups != null)
      'approval_groups': approvalGroups!.map((e) => e.toJson()).toList(),
    if (approvalRequired != null) 'approval_required': approvalRequired!,
    if (connectionRules != null) 'connection_rules': connectionRules!.toJson(),
    if (isolationRequired != null) 'isolation_required': isolationRequired!,
    if (mfaConfig != null) 'mfa_config': mfaConfig!.toJson(),
    if (purposeJustificationPrompt != null)
      'purpose_justification_prompt': purposeJustificationPrompt!,
    if (purposeJustificationRequired != null)
      'purpose_justification_required': purposeJustificationRequired!,
    if (sessionDuration != null) 'session_duration': sessionDuration!,
    if (accountId != null) 'account_id': accountId!,
    if (precedence != null) 'precedence': precedence!,
  };

  AppPolicyResult copyWith({
    String? createdAt,
    String? decision,
    List<Rule2>? exclude,
    String? id,
    List<Rule2>? include,
    String? name,
    String? policyResolutionAccountId,
    List<Rule2>? require,
    String? updatedAt,
    List<ApprovalGroup>? approvalGroups,
    bool? approvalRequired,
    ConnectionRulesInfra? connectionRules,
    bool? isolationRequired,
    InfraMfaConfig? mfaConfig,
    String? purposeJustificationPrompt,
    bool? purposeJustificationRequired,
    String? sessionDuration,
    String? accountId,
    int? precedence,
    Map<String, Object?>? extra,
  }) => AppPolicyResult(
    createdAt: createdAt ?? this.createdAt,
    decision: decision ?? this.decision,
    exclude: exclude ?? this.exclude,
    id: id ?? this.id,
    include: include ?? this.include,
    name: name ?? this.name,
    policyResolutionAccountId:
        policyResolutionAccountId ?? this.policyResolutionAccountId,
    require: require ?? this.require,
    updatedAt: updatedAt ?? this.updatedAt,
    approvalGroups: approvalGroups ?? this.approvalGroups,
    approvalRequired: approvalRequired ?? this.approvalRequired,
    connectionRules: connectionRules ?? this.connectionRules,
    isolationRequired: isolationRequired ?? this.isolationRequired,
    mfaConfig: mfaConfig ?? this.mfaConfig,
    purposeJustificationPrompt:
        purposeJustificationPrompt ?? this.purposeJustificationPrompt,
    purposeJustificationRequired:
        purposeJustificationRequired ?? this.purposeJustificationRequired,
    sessionDuration: sessionDuration ?? this.sessionDuration,
    accountId: accountId ?? this.accountId,
    precedence: precedence ?? this.precedence,
    extra: extra ?? this.extra,
  );
}

class AppResponse {
  const AppResponse({
    this.aud,
    this.createdAt,
    this.id,
    this.updatedAt,
    this.allowedIdps,
    this.destinations,
    this.domain,
    this.name,
    this.oauthConfiguration,
    this.selfHostedDomains,
    this.type_,
    this.userPopulations,
    this.allowAuthenticateViaWarp,
    this.allowIframe,
    this.appLauncherVisible,
    this.assertionAlg,
    this.autoRedirectToIdentity,
    this.corsHeaders,
    this.customDenyMessage,
    this.customDenyUrl,
    this.customNonIdentityDenyUrl,
    this.customPages,
    this.eagerRedirectCookieSetting,
    this.enableBindingCookie,
    this.httpOnlyCookieAttribute,
    this.logoUrl,
    this.mfaConfig,
    this.optionsPreflightBypass,
    this.pathCookieAttribute,
    this.readServiceTokensFromHeader,
    this.sameSiteCookieAttribute,
    this.scimConfig,
    this.serviceAuth401Redirect,
    this.sessionDuration,
    this.skipInterstitial,
    this.tags,
    this.useClientlessIsolationAppLauncherUrl,
    this.policies,
    this.saasApp,
    this.appLauncherLogoUrl,
    this.bgColor,
    this.footerLinks,
    this.headerBgColor,
    this.landingPageDesign,
    this.skipAppLauncherLoginPage,
    this.targetCriteria,
    this.extra = const <String, Object?>{},
  });

  factory AppResponse.fromJson(Map<String, Object?> json) => AppResponse(
    aud: asString(json['aud']),
    createdAt: json['created_at'],
    id: asString(json['id']),
    updatedAt: json['updated_at'],
    allowedIdps: asPrimitiveList<String>(json['allowed_idps'], asString),
    destinations: asModelList(
      json['destinations'],
      AppResponseDestinationsItem.fromJson,
    ),
    domain: asString(json['domain']),
    name: asString(json['name']),
    oauthConfiguration: asModel(
      json['oauth_configuration'],
      OauthConfiguration.fromJson,
    ),
    selfHostedDomains: asPrimitiveList<String>(
      json['self_hosted_domains'],
      asString,
    ),
    type_: json['type'],
    userPopulations: asPrimitiveList<String>(
      json['user_populations'],
      asString,
    ),
    allowAuthenticateViaWarp: asBool(json['allow_authenticate_via_warp']),
    allowIframe: asBool(json['allow_iframe']),
    appLauncherVisible: asBool(json['app_launcher_visible']),
    assertionAlg: asString(json['assertion_alg']),
    autoRedirectToIdentity: asBool(json['auto_redirect_to_identity']),
    corsHeaders: asModel(json['cors_headers'], CorsHeaders.fromJson),
    customDenyMessage: asString(json['custom_deny_message']),
    customDenyUrl: asString(json['custom_deny_url']),
    customNonIdentityDenyUrl: asString(json['custom_non_identity_deny_url']),
    customPages: asPrimitiveList<String>(json['custom_pages'], asString),
    eagerRedirectCookieSetting: asBool(json['eager_redirect_cookie_setting']),
    enableBindingCookie: asBool(json['enable_binding_cookie']),
    httpOnlyCookieAttribute: asBool(json['http_only_cookie_attribute']),
    logoUrl: asString(json['logo_url']),
    mfaConfig: asModel(json['mfa_config'], MfaConfig.fromJson),
    optionsPreflightBypass: asBool(json['options_preflight_bypass']),
    pathCookieAttribute: asBool(json['path_cookie_attribute']),
    readServiceTokensFromHeader: asString(
      json['read_service_tokens_from_header'],
    ),
    sameSiteCookieAttribute: asString(json['same_site_cookie_attribute']),
    scimConfig: asModel(json['scim_config'], ScimConfig.fromJson),
    serviceAuth401Redirect: asBool(json['service_auth_401_redirect']),
    sessionDuration: asString(json['session_duration']),
    skipInterstitial: asBool(json['skip_interstitial']),
    tags: asPrimitiveList<String>(json['tags'], asString),
    useClientlessIsolationAppLauncherUrl: asBool(
      json['use_clientless_isolation_app_launcher_url'],
    ),
    policies: asModelList(json['policies'], AppPolicyResponse.fromJson),
    saasApp: asModel(json['saas_app'], AppResponseSaasApp.fromJson),
    appLauncherLogoUrl: asString(json['app_launcher_logo_url']),
    bgColor: asString(json['bg_color']),
    footerLinks: asModelList(
      json['footer_links'],
      AppResponseFooterLinksItem.fromJson,
    ),
    headerBgColor: asString(json['header_bg_color']),
    landingPageDesign: asModel(
      json['landing_page_design'],
      LandingPageDesign.fromJson,
    ),
    skipAppLauncherLoginPage: asBool(json['skip_app_launcher_login_page']),
    targetCriteria: asModelList(
      json['target_criteria'],
      TargetCriteriaSelfHostedApp.fromJson,
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// Audience tag.
  final String? aud;
  final Object? createdAt;

  /// UUID.
  final String? id;
  final Object? updatedAt;

  /// The identity providers your users can select when connecting to this
  /// application. Defaults to all IdPs configured in your account.
  final List<String>? allowedIdps;

  /// List of destinations secured by Access. This supersedes
  /// `self_hosted_domains` to allow for more flexibility in defining different
  /// types of domains. If `destinations` are provided, then `self_hosted_domains`
  /// will be ignored.
  final List<AppResponseDestinationsItem>? destinations;

  /// The primary hostname and path secured by Access. This domain will be
  /// displayed if the app is visible in the App Launcher.
  final String? domain;

  /// The name of the application.
  final String? name;

  /// **Beta:** Optional configuration for managing an OAuth authorization flow
  /// controlled by Access. When set, Access will act as the OAuth authorization
  /// server for this application. Only compatible with OAuth clients that support
  /// [RFC 8707](https://datatracker.ietf.org/doc/html/rfc8707) (Resource
  /// Indicators for OAuth 2.0). This feature is currently in beta.
  final OauthConfiguration? oauthConfiguration;

  /// List of public domains that Access will secure. This field is deprecated in
  /// favor of `destinations` and will be supported until **November 21, 2025.**
  /// If `destinations` are provided, then `self_hosted_domains` will be ignored.
  final List<String>? selfHostedDomains;
  final Object? type_;

  /// The single user population associated with this application.
  final List<String>? userPopulations;

  /// When set to true, users can authenticate to this application using their
  /// WARP session. When set to false this application will always require direct
  /// IdP authentication. This setting always overrides the organization setting
  /// for WARP authentication.
  final bool? allowAuthenticateViaWarp;

  /// Enables loading application content in an iFrame.
  final bool? allowIframe;

  /// Displays the application in the App Launcher.
  final bool? appLauncherVisible;

  /// The algorithm Access uses to sign the JWT sent to the origin. Uses `RS256`
  /// when omitted. Setting a value requires post-quantum signing keys to be
  /// provisioned for the account. Allowed values: `RS256`, `ML-DSA-44`.
  final String? assertionAlg;

  /// When set to `true`, users skip the identity provider selection step during
  /// login. You must specify only one identity provider in allowed_idps.
  final bool? autoRedirectToIdentity;
  final CorsHeaders? corsHeaders;

  /// The custom error message shown to a user when they are denied access to the
  /// application.
  final String? customDenyMessage;

  /// The custom URL a user is redirected to when they are denied access to the
  /// application when failing identity-based rules.
  final String? customDenyUrl;

  /// The custom URL a user is redirected to when they are denied access to the
  /// application when failing non-identity rules.
  final String? customNonIdentityDenyUrl;

  /// The custom pages that will be displayed when applicable for this application
  final List<String>? customPages;

  /// Preemptively sets the Access session cookie on every hostname in a
  /// multi-hostname self-hosted application during the initial redirect chain,
  /// rather than setting it lazily on first visit. Defaults to true. Set to false
  /// to disable the eager redirect cookie behavior.
  final bool? eagerRedirectCookieSetting;

  /// Enables the binding cookie, which increases security against compromised
  /// authorization tokens and CSRF attacks.
  final bool? enableBindingCookie;

  /// Enables the HttpOnly cookie attribute, which increases security against XSS
  /// attacks.
  final bool? httpOnlyCookieAttribute;

  /// The image URL for the logo shown in the App Launcher dashboard.
  final String? logoUrl;

  /// Configures multi-factor authentication (MFA) settings.
  final MfaConfig? mfaConfig;

  /// Allows options preflight requests to bypass Access authentication and go
  /// directly to the origin. Cannot turn on if cors_headers is set.
  final bool? optionsPreflightBypass;

  /// Enables cookie paths to scope an application's JWT to the application path.
  /// If disabled, the JWT will scope to the hostname by default
  final bool? pathCookieAttribute;

  /// Allows matching Access Service Tokens passed HTTP in a single header with
  /// this name. This works as an alternative to the (CF-Access-Client-Id,
  /// CF-Access-Client-Secret) pair of headers. The header value will be
  /// interpreted as a json object similar to: { "cf-access-client-id":
  /// "88bf3b6d86161464f6509f7219099e57.access.example.com",
  /// "cf-access-client-secret":
  /// "bdd31cbc4dec990953e39163fbbb194c93313ca9f0a6e420346af9d326b1d2a5" }
  final String? readServiceTokensFromHeader;

  /// Sets the SameSite cookie setting, which provides increased security against
  /// CSRF attacks.
  final String? sameSiteCookieAttribute;

  /// Configuration for provisioning to this application via SCIM. This is
  /// currently in closed beta.
  final ScimConfig? scimConfig;

  /// Returns a 401 status code when the request is blocked by a Service Auth
  /// policy.
  final bool? serviceAuth401Redirect;

  /// The amount of time that tokens issued for this application will be valid.
  /// Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or
  /// µs), ms, s, m, h.
  final String? sessionDuration;

  /// Enables automatic authentication through cloudflared.
  final bool? skipInterstitial;

  /// The tags you want assigned to an application. Tags are used to filter
  /// applications in the App Launcher dashboard.
  final List<String>? tags;

  /// Determines if users can access this application via a clientless browser
  /// isolation URL. This allows users to access private domains without
  /// connecting to Gateway. The option requires Clientless Browser Isolation to
  /// be set up with policies that allow users of this application.
  final bool? useClientlessIsolationAppLauncherUrl;
  final List<AppPolicyResponse>? policies;
  final AppResponseSaasApp? saasApp;

  /// The image URL of the logo shown in the App Launcher header.
  final String? appLauncherLogoUrl;

  /// The background color of the App Launcher page.
  final String? bgColor;

  /// The links in the App Launcher footer.
  final List<AppResponseFooterLinksItem>? footerLinks;

  /// The background color of the App Launcher header.
  final String? headerBgColor;

  /// The design of the App Launcher landing page shown to users when they log in.
  final LandingPageDesign? landingPageDesign;

  /// Determines when to skip the App Launcher landing page.
  final bool? skipAppLauncherLoginPage;
  final List<TargetCriteriaSelfHostedApp>? targetCriteria;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'aud',
    'created_at',
    'id',
    'updated_at',
    'allowed_idps',
    'destinations',
    'domain',
    'name',
    'oauth_configuration',
    'self_hosted_domains',
    'type',
    'user_populations',
    'allow_authenticate_via_warp',
    'allow_iframe',
    'app_launcher_visible',
    'assertion_alg',
    'auto_redirect_to_identity',
    'cors_headers',
    'custom_deny_message',
    'custom_deny_url',
    'custom_non_identity_deny_url',
    'custom_pages',
    'eager_redirect_cookie_setting',
    'enable_binding_cookie',
    'http_only_cookie_attribute',
    'logo_url',
    'mfa_config',
    'options_preflight_bypass',
    'path_cookie_attribute',
    'read_service_tokens_from_header',
    'same_site_cookie_attribute',
    'scim_config',
    'service_auth_401_redirect',
    'session_duration',
    'skip_interstitial',
    'tags',
    'use_clientless_isolation_app_launcher_url',
    'policies',
    'saas_app',
    'app_launcher_logo_url',
    'bg_color',
    'footer_links',
    'header_bg_color',
    'landing_page_design',
    'skip_app_launcher_login_page',
    'target_criteria',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (aud != null) 'aud': aud!,
    if (createdAt != null) 'created_at': createdAt!,
    if (id != null) 'id': id!,
    if (updatedAt != null) 'updated_at': updatedAt!,
    if (allowedIdps != null) 'allowed_idps': allowedIdps!,
    if (destinations != null)
      'destinations': destinations!.map((e) => e.toJson()).toList(),
    if (domain != null) 'domain': domain!,
    if (name != null) 'name': name!,
    if (oauthConfiguration != null)
      'oauth_configuration': oauthConfiguration!.toJson(),
    if (selfHostedDomains != null) 'self_hosted_domains': selfHostedDomains!,
    if (type_ != null) 'type': type_!,
    if (userPopulations != null) 'user_populations': userPopulations!,
    if (allowAuthenticateViaWarp != null)
      'allow_authenticate_via_warp': allowAuthenticateViaWarp!,
    if (allowIframe != null) 'allow_iframe': allowIframe!,
    if (appLauncherVisible != null) 'app_launcher_visible': appLauncherVisible!,
    if (assertionAlg != null) 'assertion_alg': assertionAlg!,
    if (autoRedirectToIdentity != null)
      'auto_redirect_to_identity': autoRedirectToIdentity!,
    if (corsHeaders != null) 'cors_headers': corsHeaders!.toJson(),
    if (customDenyMessage != null) 'custom_deny_message': customDenyMessage!,
    if (customDenyUrl != null) 'custom_deny_url': customDenyUrl!,
    if (customNonIdentityDenyUrl != null)
      'custom_non_identity_deny_url': customNonIdentityDenyUrl!,
    if (customPages != null) 'custom_pages': customPages!,
    if (eagerRedirectCookieSetting != null)
      'eager_redirect_cookie_setting': eagerRedirectCookieSetting!,
    if (enableBindingCookie != null)
      'enable_binding_cookie': enableBindingCookie!,
    if (httpOnlyCookieAttribute != null)
      'http_only_cookie_attribute': httpOnlyCookieAttribute!,
    if (logoUrl != null) 'logo_url': logoUrl!,
    if (mfaConfig != null) 'mfa_config': mfaConfig!.toJson(),
    if (optionsPreflightBypass != null)
      'options_preflight_bypass': optionsPreflightBypass!,
    if (pathCookieAttribute != null)
      'path_cookie_attribute': pathCookieAttribute!,
    if (readServiceTokensFromHeader != null)
      'read_service_tokens_from_header': readServiceTokensFromHeader!,
    if (sameSiteCookieAttribute != null)
      'same_site_cookie_attribute': sameSiteCookieAttribute!,
    if (scimConfig != null) 'scim_config': scimConfig!.toJson(),
    if (serviceAuth401Redirect != null)
      'service_auth_401_redirect': serviceAuth401Redirect!,
    if (sessionDuration != null) 'session_duration': sessionDuration!,
    if (skipInterstitial != null) 'skip_interstitial': skipInterstitial!,
    if (tags != null) 'tags': tags!,
    if (useClientlessIsolationAppLauncherUrl != null)
      'use_clientless_isolation_app_launcher_url':
          useClientlessIsolationAppLauncherUrl!,
    if (policies != null) 'policies': policies!.map((e) => e.toJson()).toList(),
    if (saasApp != null) 'saas_app': saasApp!.toJson(),
    if (appLauncherLogoUrl != null)
      'app_launcher_logo_url': appLauncherLogoUrl!,
    if (bgColor != null) 'bg_color': bgColor!,
    if (footerLinks != null)
      'footer_links': footerLinks!.map((e) => e.toJson()).toList(),
    if (headerBgColor != null) 'header_bg_color': headerBgColor!,
    if (landingPageDesign != null)
      'landing_page_design': landingPageDesign!.toJson(),
    if (skipAppLauncherLoginPage != null)
      'skip_app_launcher_login_page': skipAppLauncherLoginPage!,
    if (targetCriteria != null)
      'target_criteria': targetCriteria!.map((e) => e.toJson()).toList(),
  };

  AppResponse copyWith({
    String? aud,
    Object? createdAt,
    String? id,
    Object? updatedAt,
    List<String>? allowedIdps,
    List<AppResponseDestinationsItem>? destinations,
    String? domain,
    String? name,
    OauthConfiguration? oauthConfiguration,
    List<String>? selfHostedDomains,
    Object? type_,
    List<String>? userPopulations,
    bool? allowAuthenticateViaWarp,
    bool? allowIframe,
    bool? appLauncherVisible,
    String? assertionAlg,
    bool? autoRedirectToIdentity,
    CorsHeaders? corsHeaders,
    String? customDenyMessage,
    String? customDenyUrl,
    String? customNonIdentityDenyUrl,
    List<String>? customPages,
    bool? eagerRedirectCookieSetting,
    bool? enableBindingCookie,
    bool? httpOnlyCookieAttribute,
    String? logoUrl,
    MfaConfig? mfaConfig,
    bool? optionsPreflightBypass,
    bool? pathCookieAttribute,
    String? readServiceTokensFromHeader,
    String? sameSiteCookieAttribute,
    ScimConfig? scimConfig,
    bool? serviceAuth401Redirect,
    String? sessionDuration,
    bool? skipInterstitial,
    List<String>? tags,
    bool? useClientlessIsolationAppLauncherUrl,
    List<AppPolicyResponse>? policies,
    AppResponseSaasApp? saasApp,
    String? appLauncherLogoUrl,
    String? bgColor,
    List<AppResponseFooterLinksItem>? footerLinks,
    String? headerBgColor,
    LandingPageDesign? landingPageDesign,
    bool? skipAppLauncherLoginPage,
    List<TargetCriteriaSelfHostedApp>? targetCriteria,
    Map<String, Object?>? extra,
  }) => AppResponse(
    aud: aud ?? this.aud,
    createdAt: createdAt ?? this.createdAt,
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    allowedIdps: allowedIdps ?? this.allowedIdps,
    destinations: destinations ?? this.destinations,
    domain: domain ?? this.domain,
    name: name ?? this.name,
    oauthConfiguration: oauthConfiguration ?? this.oauthConfiguration,
    selfHostedDomains: selfHostedDomains ?? this.selfHostedDomains,
    type_: type_ ?? this.type_,
    userPopulations: userPopulations ?? this.userPopulations,
    allowAuthenticateViaWarp:
        allowAuthenticateViaWarp ?? this.allowAuthenticateViaWarp,
    allowIframe: allowIframe ?? this.allowIframe,
    appLauncherVisible: appLauncherVisible ?? this.appLauncherVisible,
    assertionAlg: assertionAlg ?? this.assertionAlg,
    autoRedirectToIdentity:
        autoRedirectToIdentity ?? this.autoRedirectToIdentity,
    corsHeaders: corsHeaders ?? this.corsHeaders,
    customDenyMessage: customDenyMessage ?? this.customDenyMessage,
    customDenyUrl: customDenyUrl ?? this.customDenyUrl,
    customNonIdentityDenyUrl:
        customNonIdentityDenyUrl ?? this.customNonIdentityDenyUrl,
    customPages: customPages ?? this.customPages,
    eagerRedirectCookieSetting:
        eagerRedirectCookieSetting ?? this.eagerRedirectCookieSetting,
    enableBindingCookie: enableBindingCookie ?? this.enableBindingCookie,
    httpOnlyCookieAttribute:
        httpOnlyCookieAttribute ?? this.httpOnlyCookieAttribute,
    logoUrl: logoUrl ?? this.logoUrl,
    mfaConfig: mfaConfig ?? this.mfaConfig,
    optionsPreflightBypass:
        optionsPreflightBypass ?? this.optionsPreflightBypass,
    pathCookieAttribute: pathCookieAttribute ?? this.pathCookieAttribute,
    readServiceTokensFromHeader:
        readServiceTokensFromHeader ?? this.readServiceTokensFromHeader,
    sameSiteCookieAttribute:
        sameSiteCookieAttribute ?? this.sameSiteCookieAttribute,
    scimConfig: scimConfig ?? this.scimConfig,
    serviceAuth401Redirect:
        serviceAuth401Redirect ?? this.serviceAuth401Redirect,
    sessionDuration: sessionDuration ?? this.sessionDuration,
    skipInterstitial: skipInterstitial ?? this.skipInterstitial,
    tags: tags ?? this.tags,
    useClientlessIsolationAppLauncherUrl:
        useClientlessIsolationAppLauncherUrl ??
        this.useClientlessIsolationAppLauncherUrl,
    policies: policies ?? this.policies,
    saasApp: saasApp ?? this.saasApp,
    appLauncherLogoUrl: appLauncherLogoUrl ?? this.appLauncherLogoUrl,
    bgColor: bgColor ?? this.bgColor,
    footerLinks: footerLinks ?? this.footerLinks,
    headerBgColor: headerBgColor ?? this.headerBgColor,
    landingPageDesign: landingPageDesign ?? this.landingPageDesign,
    skipAppLauncherLoginPage:
        skipAppLauncherLoginPage ?? this.skipAppLauncherLoginPage,
    targetCriteria: targetCriteria ?? this.targetCriteria,
    extra: extra ?? this.extra,
  );
}

class AppResponseDestinationsItem {
  const AppResponseDestinationsItem({
    this.overrides,
    this.type_,
    this.uri,
    this.cidr,
    this.hostname,
    this.l4Protocol,
    this.portRange,
    this.vnetId,
    this.mcpServerId,
    this.workerId,
    this.extra = const <String, Object?>{},
  });

  factory AppResponseDestinationsItem.fromJson(Map<String, Object?> json) =>
      AppResponseDestinationsItem(
        overrides: asModelList(
          json['overrides'],
          AppResponseDestinationsItemOverridesItem.fromJson,
        ),
        type_: asString(json['type']),
        uri: asString(json['uri']),
        cidr: asString(json['cidr']),
        hostname: asString(json['hostname']),
        l4Protocol: asString(json['l4_protocol']),
        portRange: asString(json['port_range']),
        vnetId: asString(json['vnet_id']),
        mcpServerId: asString(json['mcp_server_id']),
        workerId: asString(json['worker_id']),
        extra: extraOf(json, _knownKeys),
      );

  /// Rules that override how Access handles requests to this destination. Each
  /// rule can make a matching path public, bypassing Access authentication.
  /// Overrides are supported for public destinations and Worker destinations.
  final List<AppResponseDestinationsItemOverridesItem>? overrides;

  /// Allowed values: `all_preview_workers`.
  final String? type_;

  /// The URI of the destination. Public destinations' URIs can include a domain
  /// and path with
  /// [wildcards](https://developers.cloudflare.com/cloudflare-one/policies/access/app-paths/).
  /// Non-ASCII whitespace in the path must be percent-encoded.
  final String? uri;

  /// The CIDR range of the destination. Single IPs will be computed as /32.
  final String? cidr;

  /// The hostname of the destination. Matches a valid SNI served by an HTTPS
  /// origin.
  final String? hostname;

  /// The L4 protocol of the destination. When omitted, both UDP and TCP traffic
  /// will match. Allowed values: `tcp`, `udp`.
  final String? l4Protocol;

  /// The port range of the destination. Can be a single port or a range of ports.
  /// When omitted, all ports will match.
  final String? portRange;

  /// The VNET ID to match the destination. When omitted, all VNETs will match.
  final String? vnetId;

  /// The MCP server id configured in ai-controls.
  final String? mcpServerId;

  /// The ID of the Cloudflare Worker whose preview deployments to protect with
  /// Access.
  final String? workerId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'overrides',
    'type',
    'uri',
    'cidr',
    'hostname',
    'l4_protocol',
    'port_range',
    'vnet_id',
    'mcp_server_id',
    'worker_id',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (overrides != null)
      'overrides': overrides!.map((e) => e.toJson()).toList(),
    if (type_ != null) 'type': type_!,
    if (uri != null) 'uri': uri!,
    if (cidr != null) 'cidr': cidr!,
    if (hostname != null) 'hostname': hostname!,
    if (l4Protocol != null) 'l4_protocol': l4Protocol!,
    if (portRange != null) 'port_range': portRange!,
    if (vnetId != null) 'vnet_id': vnetId!,
    if (mcpServerId != null) 'mcp_server_id': mcpServerId!,
    if (workerId != null) 'worker_id': workerId!,
  };

  AppResponseDestinationsItem copyWith({
    List<AppResponseDestinationsItemOverridesItem>? overrides,
    String? type_,
    String? uri,
    String? cidr,
    String? hostname,
    String? l4Protocol,
    String? portRange,
    String? vnetId,
    String? mcpServerId,
    String? workerId,
    Map<String, Object?>? extra,
  }) => AppResponseDestinationsItem(
    overrides: overrides ?? this.overrides,
    type_: type_ ?? this.type_,
    uri: uri ?? this.uri,
    cidr: cidr ?? this.cidr,
    hostname: hostname ?? this.hostname,
    l4Protocol: l4Protocol ?? this.l4Protocol,
    portRange: portRange ?? this.portRange,
    vnetId: vnetId ?? this.vnetId,
    mcpServerId: mcpServerId ?? this.mcpServerId,
    workerId: workerId ?? this.workerId,
    extra: extra ?? this.extra,
  );
}

class AppResponseDestinationsItemOverridesItem {
  const AppResponseDestinationsItemOverridesItem({
    this.behavior,
    this.pathPattern,
    this.extra = const <String, Object?>{},
  });

  factory AppResponseDestinationsItemOverridesItem.fromJson(
    Map<String, Object?> json,
  ) => AppResponseDestinationsItemOverridesItem(
    behavior: asString(json['behavior']),
    pathPattern: asString(json['path_pattern']),
    extra: extraOf(json, _knownKeys),
  );

  /// The behavior to apply to matching requests. Allowed values: `public`.
  final String? behavior;

  /// The request path pattern to match. Wildcards (`*`) are supported, but each
  /// path segment may have at most one wildcard. Unlike the `uri` in public
  /// destinations, override path patterns do not implicitly cover subpaths; to do
  /// that, use a wildcard.
  final String? pathPattern;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'behavior', 'path_pattern'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (behavior != null) 'behavior': behavior!,
    if (pathPattern != null) 'path_pattern': pathPattern!,
  };

  AppResponseDestinationsItemOverridesItem copyWith({
    String? behavior,
    String? pathPattern,
    Map<String, Object?>? extra,
  }) => AppResponseDestinationsItemOverridesItem(
    behavior: behavior ?? this.behavior,
    pathPattern: pathPattern ?? this.pathPattern,
    extra: extra ?? this.extra,
  );
}

class AppResponseFooterLinksItem {
  const AppResponseFooterLinksItem({
    this.name,
    this.url,
    this.extra = const <String, Object?>{},
  });

  factory AppResponseFooterLinksItem.fromJson(Map<String, Object?> json) =>
      AppResponseFooterLinksItem(
        name: asString(json['name']),
        url: asString(json['url']),
        extra: extraOf(json, _knownKeys),
      );

  /// The hypertext in the footer link.
  final String? name;

  /// the hyperlink in the footer link.
  final String? url;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'name', 'url'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (name != null) 'name': name!,
    if (url != null) 'url': url!,
  };

  AppResponseFooterLinksItem copyWith({
    String? name,
    String? url,
    Map<String, Object?>? extra,
  }) => AppResponseFooterLinksItem(
    name: name ?? this.name,
    url: url ?? this.url,
    extra: extra ?? this.extra,
  );
}

class AppResponseSaasApp {
  const AppResponseSaasApp({
    this.authType,
    this.consumerServiceUrl,
    this.createdAt,
    this.customAttributes,
    this.defaultRelayState,
    this.idpEntityId,
    this.nameIdFormat,
    this.nameIdTransformJsonata,
    this.publicKey,
    this.samlAttributeTransformJsonata,
    this.spEntityId,
    this.ssoEndpoint,
    this.updatedAt,
    this.accessTokenLifetime,
    this.allowPkceWithoutClientSecret,
    this.appLauncherUrl,
    this.clientId,
    this.clientSecret,
    this.customClaims,
    this.grantTypes,
    this.groupFilterRegex,
    this.hybridAndImplicitOptions,
    this.redirectUris,
    this.refreshTokenOptions,
    this.scopes,
    this.extra = const <String, Object?>{},
  });

  factory AppResponseSaasApp.fromJson(Map<String, Object?> json) =>
      AppResponseSaasApp(
        authType: asString(json['auth_type']),
        consumerServiceUrl: asString(json['consumer_service_url']),
        createdAt: json['created_at'],
        customAttributes: asModelList(
          json['custom_attributes'],
          AppResponseSaasAppCustomAttributesItem.fromJson,
        ),
        defaultRelayState: asString(json['default_relay_state']),
        idpEntityId: asString(json['idp_entity_id']),
        nameIdFormat: asString(json['name_id_format']),
        nameIdTransformJsonata: asString(json['name_id_transform_jsonata']),
        publicKey: asString(json['public_key']),
        samlAttributeTransformJsonata: asString(
          json['saml_attribute_transform_jsonata'],
        ),
        spEntityId: asString(json['sp_entity_id']),
        ssoEndpoint: asString(json['sso_endpoint']),
        updatedAt: json['updated_at'],
        accessTokenLifetime: asString(json['access_token_lifetime']),
        allowPkceWithoutClientSecret: asBool(
          json['allow_pkce_without_client_secret'],
        ),
        appLauncherUrl: asString(json['app_launcher_url']),
        clientId: asString(json['client_id']),
        clientSecret: asString(json['client_secret']),
        customClaims: asModelList(
          json['custom_claims'],
          AppResponseSaasAppCustomClaimsItem.fromJson,
        ),
        grantTypes: asPrimitiveList<String>(json['grant_types'], asString),
        groupFilterRegex: asString(json['group_filter_regex']),
        hybridAndImplicitOptions: asModel(
          json['hybrid_and_implicit_options'],
          AppResponseSaasAppHybridAndImplicitOptions.fromJson,
        ),
        redirectUris: asPrimitiveList<String>(json['redirect_uris'], asString),
        refreshTokenOptions: asModel(
          json['refresh_token_options'],
          AppResponseSaasAppRefreshTokenOptions.fromJson,
        ),
        scopes: asPrimitiveList<String>(json['scopes'], asString),
        extra: extraOf(json, _knownKeys),
      );

  /// Identifier of the authentication protocol used for the saas app. Required
  /// for OIDC. Allowed values: `saml`, `oidc`.
  final String? authType;

  /// The service provider's endpoint that is responsible for receiving and
  /// parsing a SAML assertion.
  final String? consumerServiceUrl;
  final Object? createdAt;
  final List<AppResponseSaasAppCustomAttributesItem>? customAttributes;

  /// The URL that the user will be redirected to after a successful login for IDP
  /// initiated logins.
  final String? defaultRelayState;

  /// The unique identifier for your SaaS application.
  final String? idpEntityId;

  /// The format of the name identifier sent to the SaaS application. Allowed
  /// values: `id`, `email`.
  final String? nameIdFormat;

  /// A [JSONata](https://jsonata.org/) expression that transforms an
  /// application's user identities into a NameID value for its SAML assertion.
  /// This expression should evaluate to a singular string. The output of this
  /// expression can override the `name_id_format` setting.
  final String? nameIdTransformJsonata;

  /// The Access public certificate that will be used to verify your identity.
  final String? publicKey;

  /// A [JSONata] (https://jsonata.org/) expression that transforms an
  /// application's user identities into attribute assertions in the SAML
  /// response. The expression can transform id, email, name, and groups values.
  /// It can also transform fields listed in the saml_attributes or oidc_fields of
  /// the identity provider used to authenticate. The output of this expression
  /// must be a JSON object.
  final String? samlAttributeTransformJsonata;

  /// A globally unique name for an identity or service provider.
  final String? spEntityId;

  /// The endpoint where your SaaS application will send login requests.
  final String? ssoEndpoint;
  final Object? updatedAt;

  /// The lifetime of the OIDC Access Token after creation. Valid units are m,h.
  /// Must be greater than or equal to 1m and less than or equal to 24h.
  final String? accessTokenLifetime;

  /// If client secret should be required on the token endpoint when
  /// authorization_code_with_pkce grant is used.
  final bool? allowPkceWithoutClientSecret;

  /// The URL where this applications tile redirects users
  final String? appLauncherUrl;

  /// The application client id
  final String? clientId;

  /// The application client secret, only returned on POST request.
  final String? clientSecret;
  final List<AppResponseSaasAppCustomClaimsItem>? customClaims;

  /// The OIDC flows supported by this application
  final List<String>? grantTypes;

  /// A regex to filter Cloudflare groups returned in ID token and userinfo
  /// endpoint
  final String? groupFilterRegex;
  final AppResponseSaasAppHybridAndImplicitOptions? hybridAndImplicitOptions;

  /// The permitted URL's for Cloudflare to return Authorization codes and
  /// Access/ID tokens
  final List<String>? redirectUris;
  final AppResponseSaasAppRefreshTokenOptions? refreshTokenOptions;

  /// Define the user information shared with access, "offline_access" scope will
  /// be automatically enabled if refresh tokens are enabled
  final List<String>? scopes;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'auth_type',
    'consumer_service_url',
    'created_at',
    'custom_attributes',
    'default_relay_state',
    'idp_entity_id',
    'name_id_format',
    'name_id_transform_jsonata',
    'public_key',
    'saml_attribute_transform_jsonata',
    'sp_entity_id',
    'sso_endpoint',
    'updated_at',
    'access_token_lifetime',
    'allow_pkce_without_client_secret',
    'app_launcher_url',
    'client_id',
    'client_secret',
    'custom_claims',
    'grant_types',
    'group_filter_regex',
    'hybrid_and_implicit_options',
    'redirect_uris',
    'refresh_token_options',
    'scopes',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (authType != null) 'auth_type': authType!,
    if (consumerServiceUrl != null) 'consumer_service_url': consumerServiceUrl!,
    if (createdAt != null) 'created_at': createdAt!,
    if (customAttributes != null)
      'custom_attributes': customAttributes!.map((e) => e.toJson()).toList(),
    if (defaultRelayState != null) 'default_relay_state': defaultRelayState!,
    if (idpEntityId != null) 'idp_entity_id': idpEntityId!,
    if (nameIdFormat != null) 'name_id_format': nameIdFormat!,
    if (nameIdTransformJsonata != null)
      'name_id_transform_jsonata': nameIdTransformJsonata!,
    if (publicKey != null) 'public_key': publicKey!,
    if (samlAttributeTransformJsonata != null)
      'saml_attribute_transform_jsonata': samlAttributeTransformJsonata!,
    if (spEntityId != null) 'sp_entity_id': spEntityId!,
    if (ssoEndpoint != null) 'sso_endpoint': ssoEndpoint!,
    if (updatedAt != null) 'updated_at': updatedAt!,
    if (accessTokenLifetime != null)
      'access_token_lifetime': accessTokenLifetime!,
    if (allowPkceWithoutClientSecret != null)
      'allow_pkce_without_client_secret': allowPkceWithoutClientSecret!,
    if (appLauncherUrl != null) 'app_launcher_url': appLauncherUrl!,
    if (clientId != null) 'client_id': clientId!,
    if (clientSecret != null) 'client_secret': clientSecret!,
    if (customClaims != null)
      'custom_claims': customClaims!.map((e) => e.toJson()).toList(),
    if (grantTypes != null) 'grant_types': grantTypes!,
    if (groupFilterRegex != null) 'group_filter_regex': groupFilterRegex!,
    if (hybridAndImplicitOptions != null)
      'hybrid_and_implicit_options': hybridAndImplicitOptions!.toJson(),
    if (redirectUris != null) 'redirect_uris': redirectUris!,
    if (refreshTokenOptions != null)
      'refresh_token_options': refreshTokenOptions!.toJson(),
    if (scopes != null) 'scopes': scopes!,
  };

  AppResponseSaasApp copyWith({
    String? authType,
    String? consumerServiceUrl,
    Object? createdAt,
    List<AppResponseSaasAppCustomAttributesItem>? customAttributes,
    String? defaultRelayState,
    String? idpEntityId,
    String? nameIdFormat,
    String? nameIdTransformJsonata,
    String? publicKey,
    String? samlAttributeTransformJsonata,
    String? spEntityId,
    String? ssoEndpoint,
    Object? updatedAt,
    String? accessTokenLifetime,
    bool? allowPkceWithoutClientSecret,
    String? appLauncherUrl,
    String? clientId,
    String? clientSecret,
    List<AppResponseSaasAppCustomClaimsItem>? customClaims,
    List<String>? grantTypes,
    String? groupFilterRegex,
    AppResponseSaasAppHybridAndImplicitOptions? hybridAndImplicitOptions,
    List<String>? redirectUris,
    AppResponseSaasAppRefreshTokenOptions? refreshTokenOptions,
    List<String>? scopes,
    Map<String, Object?>? extra,
  }) => AppResponseSaasApp(
    authType: authType ?? this.authType,
    consumerServiceUrl: consumerServiceUrl ?? this.consumerServiceUrl,
    createdAt: createdAt ?? this.createdAt,
    customAttributes: customAttributes ?? this.customAttributes,
    defaultRelayState: defaultRelayState ?? this.defaultRelayState,
    idpEntityId: idpEntityId ?? this.idpEntityId,
    nameIdFormat: nameIdFormat ?? this.nameIdFormat,
    nameIdTransformJsonata:
        nameIdTransformJsonata ?? this.nameIdTransformJsonata,
    publicKey: publicKey ?? this.publicKey,
    samlAttributeTransformJsonata:
        samlAttributeTransformJsonata ?? this.samlAttributeTransformJsonata,
    spEntityId: spEntityId ?? this.spEntityId,
    ssoEndpoint: ssoEndpoint ?? this.ssoEndpoint,
    updatedAt: updatedAt ?? this.updatedAt,
    accessTokenLifetime: accessTokenLifetime ?? this.accessTokenLifetime,
    allowPkceWithoutClientSecret:
        allowPkceWithoutClientSecret ?? this.allowPkceWithoutClientSecret,
    appLauncherUrl: appLauncherUrl ?? this.appLauncherUrl,
    clientId: clientId ?? this.clientId,
    clientSecret: clientSecret ?? this.clientSecret,
    customClaims: customClaims ?? this.customClaims,
    grantTypes: grantTypes ?? this.grantTypes,
    groupFilterRegex: groupFilterRegex ?? this.groupFilterRegex,
    hybridAndImplicitOptions:
        hybridAndImplicitOptions ?? this.hybridAndImplicitOptions,
    redirectUris: redirectUris ?? this.redirectUris,
    refreshTokenOptions: refreshTokenOptions ?? this.refreshTokenOptions,
    scopes: scopes ?? this.scopes,
    extra: extra ?? this.extra,
  );
}

class AppResponseSaasAppCustomAttributesItem {
  const AppResponseSaasAppCustomAttributesItem({
    this.friendlyName,
    this.name,
    this.nameFormat,
    this.required_,
    this.source,
    this.extra = const <String, Object?>{},
  });

  factory AppResponseSaasAppCustomAttributesItem.fromJson(
    Map<String, Object?> json,
  ) => AppResponseSaasAppCustomAttributesItem(
    friendlyName: asString(json['friendly_name']),
    name: asString(json['name']),
    nameFormat: asString(json['name_format']),
    required_: asBool(json['required']),
    source: asModel(
      json['source'],
      AppResponseSaasAppCustomAttributesItemSource.fromJson,
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// The SAML FriendlyName of the attribute.
  final String? friendlyName;

  /// The name of the attribute.
  final String? name;

  /// A globally unique name for an identity or service provider. Allowed values:
  /// `urn:oasis:names:tc:SAML:2.0:attrname-format:unspecified`,
  /// `urn:oasis:names:tc:SAML:2.0:attrname-format:basic`,
  /// `urn:oasis:names:tc:SAML:2.0:attrname-format:uri`.
  final String? nameFormat;

  /// If the attribute is required when building a SAML assertion.
  final bool? required_;
  final AppResponseSaasAppCustomAttributesItemSource? source;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'friendly_name',
    'name',
    'name_format',
    'required',
    'source',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (friendlyName != null) 'friendly_name': friendlyName!,
    if (name != null) 'name': name!,
    if (nameFormat != null) 'name_format': nameFormat!,
    if (required_ != null) 'required': required_!,
    if (source != null) 'source': source!.toJson(),
  };

  AppResponseSaasAppCustomAttributesItem copyWith({
    String? friendlyName,
    String? name,
    String? nameFormat,
    bool? required_,
    AppResponseSaasAppCustomAttributesItemSource? source,
    Map<String, Object?>? extra,
  }) => AppResponseSaasAppCustomAttributesItem(
    friendlyName: friendlyName ?? this.friendlyName,
    name: name ?? this.name,
    nameFormat: nameFormat ?? this.nameFormat,
    required_: required_ ?? this.required_,
    source: source ?? this.source,
    extra: extra ?? this.extra,
  );
}

class AppResponseSaasAppCustomAttributesItemSource {
  const AppResponseSaasAppCustomAttributesItemSource({
    this.name,
    this.nameByIdp,
    this.extra = const <String, Object?>{},
  });

  factory AppResponseSaasAppCustomAttributesItemSource.fromJson(
    Map<String, Object?> json,
  ) => AppResponseSaasAppCustomAttributesItemSource(
    name: asString(json['name']),
    nameByIdp: asModelList(
      json['name_by_idp'],
      AppResponseSaasAppCustomAttributesItemSourceNameByIdpItem.fromJson,
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// The name of the IdP attribute.
  final String? name;

  /// A mapping from IdP ID to attribute name.
  final List<AppResponseSaasAppCustomAttributesItemSourceNameByIdpItem>?
  nameByIdp;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'name', 'name_by_idp'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (name != null) 'name': name!,
    if (nameByIdp != null)
      'name_by_idp': nameByIdp!.map((e) => e.toJson()).toList(),
  };

  AppResponseSaasAppCustomAttributesItemSource copyWith({
    String? name,
    List<AppResponseSaasAppCustomAttributesItemSourceNameByIdpItem>? nameByIdp,
    Map<String, Object?>? extra,
  }) => AppResponseSaasAppCustomAttributesItemSource(
    name: name ?? this.name,
    nameByIdp: nameByIdp ?? this.nameByIdp,
    extra: extra ?? this.extra,
  );
}

class AppResponseSaasAppCustomAttributesItemSourceNameByIdpItem {
  const AppResponseSaasAppCustomAttributesItemSourceNameByIdpItem({
    this.idpId,
    this.sourceName,
    this.extra = const <String, Object?>{},
  });

  factory AppResponseSaasAppCustomAttributesItemSourceNameByIdpItem.fromJson(
    Map<String, Object?> json,
  ) => AppResponseSaasAppCustomAttributesItemSourceNameByIdpItem(
    idpId: asString(json['idp_id']),
    sourceName: asString(json['source_name']),
    extra: extraOf(json, _knownKeys),
  );

  /// The UID of the IdP.
  final String? idpId;

  /// The name of the IdP provided attribute.
  final String? sourceName;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'idp_id', 'source_name'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (idpId != null) 'idp_id': idpId!,
    if (sourceName != null) 'source_name': sourceName!,
  };

  AppResponseSaasAppCustomAttributesItemSourceNameByIdpItem copyWith({
    String? idpId,
    String? sourceName,
    Map<String, Object?>? extra,
  }) => AppResponseSaasAppCustomAttributesItemSourceNameByIdpItem(
    idpId: idpId ?? this.idpId,
    sourceName: sourceName ?? this.sourceName,
    extra: extra ?? this.extra,
  );
}

class AppResponseSaasAppCustomClaimsItem {
  const AppResponseSaasAppCustomClaimsItem({
    this.name,
    this.required_,
    this.scope,
    this.source,
    this.extra = const <String, Object?>{},
  });

  factory AppResponseSaasAppCustomClaimsItem.fromJson(
    Map<String, Object?> json,
  ) => AppResponseSaasAppCustomClaimsItem(
    name: asString(json['name']),
    required_: asBool(json['required']),
    scope: asString(json['scope']),
    source: asModel(
      json['source'],
      AppResponseSaasAppCustomClaimsItemSource.fromJson,
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// The name of the claim.
  final String? name;

  /// If the claim is required when building an OIDC token.
  final bool? required_;

  /// The scope of the claim. Allowed values: `groups`, `profile`, `email`,
  /// `openid`.
  final String? scope;
  final AppResponseSaasAppCustomClaimsItemSource? source;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'name', 'required', 'scope', 'source'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (name != null) 'name': name!,
    if (required_ != null) 'required': required_!,
    if (scope != null) 'scope': scope!,
    if (source != null) 'source': source!.toJson(),
  };

  AppResponseSaasAppCustomClaimsItem copyWith({
    String? name,
    bool? required_,
    String? scope,
    AppResponseSaasAppCustomClaimsItemSource? source,
    Map<String, Object?>? extra,
  }) => AppResponseSaasAppCustomClaimsItem(
    name: name ?? this.name,
    required_: required_ ?? this.required_,
    scope: scope ?? this.scope,
    source: source ?? this.source,
    extra: extra ?? this.extra,
  );
}

class AppResponseSaasAppCustomClaimsItemSource {
  const AppResponseSaasAppCustomClaimsItemSource({
    this.name,
    this.nameByIdp,
    this.extra = const <String, Object?>{},
  });

  factory AppResponseSaasAppCustomClaimsItemSource.fromJson(
    Map<String, Object?> json,
  ) => AppResponseSaasAppCustomClaimsItemSource(
    name: asString(json['name']),
    nameByIdp: asMap(json['name_by_idp']),
    extra: extraOf(json, _knownKeys),
  );

  /// The name of the IdP claim.
  final String? name;

  /// A mapping from IdP ID to claim name.
  final Map<String, Object?>? nameByIdp;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'name', 'name_by_idp'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (name != null) 'name': name!,
    if (nameByIdp != null) 'name_by_idp': nameByIdp!,
  };

  AppResponseSaasAppCustomClaimsItemSource copyWith({
    String? name,
    Map<String, Object?>? nameByIdp,
    Map<String, Object?>? extra,
  }) => AppResponseSaasAppCustomClaimsItemSource(
    name: name ?? this.name,
    nameByIdp: nameByIdp ?? this.nameByIdp,
    extra: extra ?? this.extra,
  );
}

class AppResponseSaasAppHybridAndImplicitOptions {
  const AppResponseSaasAppHybridAndImplicitOptions({
    this.returnAccessTokenFromAuthorizationEndpoint,
    this.returnIdTokenFromAuthorizationEndpoint,
    this.extra = const <String, Object?>{},
  });

  factory AppResponseSaasAppHybridAndImplicitOptions.fromJson(
    Map<String, Object?> json,
  ) => AppResponseSaasAppHybridAndImplicitOptions(
    returnAccessTokenFromAuthorizationEndpoint: asBool(
      json['return_access_token_from_authorization_endpoint'],
    ),
    returnIdTokenFromAuthorizationEndpoint: asBool(
      json['return_id_token_from_authorization_endpoint'],
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// If an Access Token should be returned from the OIDC Authorization endpoint
  final bool? returnAccessTokenFromAuthorizationEndpoint;

  /// If an ID Token should be returned from the OIDC Authorization endpoint
  final bool? returnIdTokenFromAuthorizationEndpoint;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'return_access_token_from_authorization_endpoint',
    'return_id_token_from_authorization_endpoint',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (returnAccessTokenFromAuthorizationEndpoint != null)
      'return_access_token_from_authorization_endpoint':
          returnAccessTokenFromAuthorizationEndpoint!,
    if (returnIdTokenFromAuthorizationEndpoint != null)
      'return_id_token_from_authorization_endpoint':
          returnIdTokenFromAuthorizationEndpoint!,
  };

  AppResponseSaasAppHybridAndImplicitOptions copyWith({
    bool? returnAccessTokenFromAuthorizationEndpoint,
    bool? returnIdTokenFromAuthorizationEndpoint,
    Map<String, Object?>? extra,
  }) => AppResponseSaasAppHybridAndImplicitOptions(
    returnAccessTokenFromAuthorizationEndpoint:
        returnAccessTokenFromAuthorizationEndpoint ??
        this.returnAccessTokenFromAuthorizationEndpoint,
    returnIdTokenFromAuthorizationEndpoint:
        returnIdTokenFromAuthorizationEndpoint ??
        this.returnIdTokenFromAuthorizationEndpoint,
    extra: extra ?? this.extra,
  );
}

class AppResponseSaasAppRefreshTokenOptions {
  const AppResponseSaasAppRefreshTokenOptions({
    this.lifetime,
    this.extra = const <String, Object?>{},
  });

  factory AppResponseSaasAppRefreshTokenOptions.fromJson(
    Map<String, Object?> json,
  ) => AppResponseSaasAppRefreshTokenOptions(
    lifetime: asString(json['lifetime']),
    extra: extraOf(json, _knownKeys),
  );

  /// How long a refresh token will be valid for after creation. Valid units are
  /// m,h,d. Must be longer than 1m.
  final String? lifetime;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'lifetime'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (lifetime != null) 'lifetime': lifetime!,
  };

  AppResponseSaasAppRefreshTokenOptions copyWith({
    String? lifetime,
    Map<String, Object?>? extra,
  }) => AppResponseSaasAppRefreshTokenOptions(
    lifetime: lifetime ?? this.lifetime,
    extra: extra ?? this.extra,
  );
}

/// A group of email addresses that can approve a temporary authentication
/// request.
class ApprovalGroup {
  const ApprovalGroup({
    this.approvalsNeeded,
    this.emailAddresses,
    this.emailListUuid,
    this.extra = const <String, Object?>{},
  });

  factory ApprovalGroup.fromJson(Map<String, Object?> json) => ApprovalGroup(
    approvalsNeeded: asNum(json['approvals_needed']),
    emailAddresses: asPrimitiveList<String>(json['email_addresses'], asString),
    emailListUuid: asString(json['email_list_uuid']),
    extra: extraOf(json, _knownKeys),
  );

  /// The number of approvals needed to obtain access.
  final num? approvalsNeeded;

  /// A list of emails that can approve the access request.
  final List<String>? emailAddresses;

  /// The UUID of an re-usable email list.
  final String? emailListUuid;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'approvals_needed',
    'email_addresses',
    'email_list_uuid',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (approvalsNeeded != null) 'approvals_needed': approvalsNeeded!,
    if (emailAddresses != null) 'email_addresses': emailAddresses!,
    if (emailListUuid != null) 'email_list_uuid': emailListUuid!,
  };

  ApprovalGroup copyWith({
    num? approvalsNeeded,
    List<String>? emailAddresses,
    String? emailListUuid,
    Map<String, Object?>? extra,
  }) => ApprovalGroup(
    approvalsNeeded: approvalsNeeded ?? this.approvalsNeeded,
    emailAddresses: emailAddresses ?? this.emailAddresses,
    emailListUuid: emailListUuid ?? this.emailListUuid,
    extra: extra ?? this.extra,
  );
}

/// A single query object or a batch query object
class BatchQuery {
  const BatchQuery({
    this.params,
    this.sql,
    this.batch,
    this.extra = const <String, Object?>{},
  });

  factory BatchQuery.fromJson(Map<String, Object?> json) => BatchQuery(
    params: asPrimitiveList<String>(json['params'], asString),
    sql: asString(json['sql']),
    batch: asModelList(json['batch'], SingleQuery.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  final List<String>? params;

  /// Your SQL query. Supports multiple statements, joined by semicolons, which
  /// will be executed as a batch.
  final String? sql;
  final List<SingleQuery>? batch;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'params', 'sql', 'batch'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (params != null) 'params': params!,
    if (sql != null) 'sql': sql!,
    if (batch != null) 'batch': batch!.map((e) => e.toJson()).toList(),
  };

  BatchQuery copyWith({
    List<String>? params,
    String? sql,
    List<SingleQuery>? batch,
    Map<String, Object?>? extra,
  }) => BatchQuery(
    params: params ?? this.params,
    sql: sql ?? this.sql,
    batch: batch ?? this.batch,
    extra: extra ?? this.extra,
  );
}

/// A single R2 bucket.
class Bucket {
  const Bucket({
    this.creationDate,
    this.jurisdiction,
    this.location,
    this.name,
    this.storageClass,
    this.extra = const <String, Object?>{},
  });

  factory Bucket.fromJson(Map<String, Object?> json) => Bucket(
    creationDate: asString(json['creation_date']),
    jurisdiction: asString(json['jurisdiction']),
    location: asString(json['location']),
    name: asString(json['name']),
    storageClass: asString(json['storage_class']),
    extra: extraOf(json, _knownKeys),
  );

  /// Creation timestamp.
  final String? creationDate;

  /// Jurisdiction where objects in this bucket are guaranteed to be stored.
  /// Allowed values: `default`, `eu`, `us`, `fedramp`, `fedramp-high`.
  final String? jurisdiction;

  /// Location of the bucket. Allowed values: `apac`, `eeur`, `enam`, `weur`,
  /// `wnam`, `oc`.
  final String? location;

  /// Name of the bucket.
  final String? name;

  /// Storage class for newly uploaded objects, unless specified otherwise.
  /// Allowed values: `Standard`, `InfrequentAccess`.
  final String? storageClass;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'creation_date',
    'jurisdiction',
    'location',
    'name',
    'storage_class',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (creationDate != null) 'creation_date': creationDate!,
    if (jurisdiction != null) 'jurisdiction': jurisdiction!,
    if (location != null) 'location': location!,
    if (name != null) 'name': name!,
    if (storageClass != null) 'storage_class': storageClass!,
  };

  Bucket copyWith({
    String? creationDate,
    String? jurisdiction,
    String? location,
    String? name,
    String? storageClass,
    Map<String, Object?>? extra,
  }) => Bucket(
    creationDate: creationDate ?? this.creationDate,
    jurisdiction: jurisdiction ?? this.jurisdiction,
    location: location ?? this.location,
    name: name ?? this.name,
    storageClass: storageClass ?? this.storageClass,
    extra: extra ?? this.extra,
  );
}

/// Configs for the project build process.
class BuildConfig {
  const BuildConfig({
    this.buildCaching,
    this.buildCommand,
    this.destinationDir,
    this.rootDir,
    this.webAnalyticsTag,
    this.webAnalyticsToken,
    this.extra = const <String, Object?>{},
  });

  factory BuildConfig.fromJson(Map<String, Object?> json) => BuildConfig(
    buildCaching: asBool(json['build_caching']),
    buildCommand: asString(json['build_command']),
    destinationDir: asString(json['destination_dir']),
    rootDir: asString(json['root_dir']),
    webAnalyticsTag: asString(json['web_analytics_tag']),
    webAnalyticsToken: asString(json['web_analytics_token']),
    extra: extraOf(json, _knownKeys),
  );

  /// Enable build caching for the project.
  final bool? buildCaching;

  /// Command used to build project.
  final String? buildCommand;

  /// Assets output directory of the build.
  final String? destinationDir;

  /// Directory to run the command.
  final String? rootDir;

  /// The classifying tag for analytics.
  final String? webAnalyticsTag;

  /// The auth token for analytics.
  final String? webAnalyticsToken;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'build_caching',
    'build_command',
    'destination_dir',
    'root_dir',
    'web_analytics_tag',
    'web_analytics_token',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (buildCaching != null) 'build_caching': buildCaching!,
    if (buildCommand != null) 'build_command': buildCommand!,
    if (destinationDir != null) 'destination_dir': destinationDir!,
    if (rootDir != null) 'root_dir': rootDir!,
    if (webAnalyticsTag != null) 'web_analytics_tag': webAnalyticsTag!,
    if (webAnalyticsToken != null) 'web_analytics_token': webAnalyticsToken!,
  };

  BuildConfig copyWith({
    bool? buildCaching,
    String? buildCommand,
    String? destinationDir,
    String? rootDir,
    String? webAnalyticsTag,
    String? webAnalyticsToken,
    Map<String, Object?>? extra,
  }) => BuildConfig(
    buildCaching: buildCaching ?? this.buildCaching,
    buildCommand: buildCommand ?? this.buildCommand,
    destinationDir: destinationDir ?? this.destinationDir,
    rootDir: rootDir ?? this.rootDir,
    webAnalyticsTag: webAnalyticsTag ?? this.webAnalyticsTag,
    webAnalyticsToken: webAnalyticsToken ?? this.webAnalyticsToken,
    extra: extra ?? this.extra,
  );
}

/// Global CacheW configuration for the Worker. When caching is on, the platform
/// provisions a `cloudflare.app` zone for the Worker. A `type: worker` entry in
/// the `exports` map can override this value for a single entrypoint.
class CacheOptions {
  const CacheOptions({
    this.crossVersionCache,
    this.enabled,
    this.extra = const <String, Object?>{},
  });

  factory CacheOptions.fromJson(Map<String, Object?> json) => CacheOptions(
    crossVersionCache: asBool(json['cross_version_cache']),
    enabled: asBool(json['enabled']),
    extra: extraOf(json, _knownKeys),
  );

  /// Whether cached responses are shared across Worker version uploads. This is
  /// independent of `enabled`. It can stay true while caching is off, so the
  /// preference survives turning caching off and back on.
  final bool? crossVersionCache;

  /// Whether caching is enabled for this Worker.
  final bool? enabled;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'cross_version_cache', 'enabled'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (crossVersionCache != null) 'cross_version_cache': crossVersionCache!,
    if (enabled != null) 'enabled': enabled!,
  };

  CacheOptions copyWith({
    bool? crossVersionCache,
    bool? enabled,
    Map<String, Object?>? extra,
  }) => CacheOptions(
    crossVersionCache: crossVersionCache ?? this.crossVersionCache,
    enabled: enabled ?? this.enabled,
    extra: extra ?? this.extra,
  );
}

/// A certificate pack with all its properties.
class CertificatePack {
  const CertificatePack({
    this.certificateAuthority,
    this.certificates,
    this.cloudflareBranding,
    this.dcvDelegationRecords,
    this.hosts,
    this.id,
    this.primaryCertificate,
    this.status,
    this.type_,
    this.validationErrors,
    this.validationMethod,
    this.validationRecords,
    this.validityDays,
    this.extra = const <String, Object?>{},
  });

  factory CertificatePack.fromJson(Map<String, Object?> json) =>
      CertificatePack(
        certificateAuthority: asString(json['certificate_authority']),
        certificates: asModelList(
          json['certificates'],
          CertificatePackCertificate.fromJson,
        ),
        cloudflareBranding: asBool(json['cloudflare_branding']),
        dcvDelegationRecords: asModelList(
          json['dcv_delegation_records'],
          ValidationRecord.fromJson,
        ),
        hosts: asPrimitiveList<String>(json['hosts'], asString),
        id: asString(json['id']),
        primaryCertificate: asString(json['primary_certificate']),
        status: asString(json['status']),
        type_: asString(json['type']),
        validationErrors: asModelList(
          json['validation_errors'],
          CertificatePackValidationErrorsItem.fromJson,
        ),
        validationMethod: asString(json['validation_method']),
        validationRecords: asModelList(
          json['validation_records'],
          ValidationRecord.fromJson,
        ),
        validityDays: asInt(json['validity_days']),
        extra: extraOf(json, _knownKeys),
      );

  /// Certificate Authority selected for the order. For information on any
  /// certificate authority specific details or restrictions [see this page for
  /// more
  /// details](https://developers.cloudflare.com/ssl/reference/certificate-authorities).
  /// Allowed values: `google`, `lets_encrypt`, `ssl_com`.
  final String? certificateAuthority;

  /// Array of certificates in this pack.
  final List<CertificatePackCertificate>? certificates;

  /// Whether or not to add Cloudflare Branding for the order. This will add a
  /// subdomain of sni.cloudflaressl.com as the Common Name if set to true.
  final bool? cloudflareBranding;

  /// DCV Delegation records for domain validation.
  final List<ValidationRecord>? dcvDelegationRecords;

  /// Comma separated list of valid host names for the certificate packs. Must
  /// contain the zone apex, may not contain more than 50 hosts, and may not be
  /// empty.
  final List<String>? hosts;

  /// The unique identifier for a certificate_pack.
  final String? id;

  /// Identifier of the primary certificate in a pack.
  final String? primaryCertificate;

  /// Status of certificate pack. Allowed values: `initializing`,
  /// `pending_validation`, `deleted`, `pending_issuance`, `pending_deployment`,
  /// `pending_deletion`, `pending_expiration`, `expired`, `active`,
  /// `initializing_timed_out`, `validation_timed_out`, `issuance_timed_out`,
  /// `deployment_timed_out`, `deletion_timed_out`, `pending_cleanup`,
  /// `staging_deployment`, `staging_active`, `deactivating`, `inactive`,
  /// `backup_issued`, `holding_deployment`.
  final String? status;

  /// Type of certificate pack. Allowed values: `mh_custom`, `managed_hostname`,
  /// `sni_custom`, `universal`, `advanced`, `total_tls`, `keyless`,
  /// `legacy_custom`.
  final String? type_;

  /// Domain validation errors that have been received by the certificate
  /// authority (CA).
  final List<CertificatePackValidationErrorsItem>? validationErrors;

  /// Validation Method selected for the order. Allowed values: `txt`, `http`,
  /// `email`.
  final String? validationMethod;

  /// Certificates' validation records.
  final List<ValidationRecord>? validationRecords;

  /// Validity Days selected for the order. Allowed values: `14`, `30`, `90`,
  /// `365`.
  final int? validityDays;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'certificate_authority',
    'certificates',
    'cloudflare_branding',
    'dcv_delegation_records',
    'hosts',
    'id',
    'primary_certificate',
    'status',
    'type',
    'validation_errors',
    'validation_method',
    'validation_records',
    'validity_days',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (certificateAuthority != null)
      'certificate_authority': certificateAuthority!,
    if (certificates != null)
      'certificates': certificates!.map((e) => e.toJson()).toList(),
    if (cloudflareBranding != null) 'cloudflare_branding': cloudflareBranding!,
    if (dcvDelegationRecords != null)
      'dcv_delegation_records': dcvDelegationRecords!
          .map((e) => e.toJson())
          .toList(),
    if (hosts != null) 'hosts': hosts!,
    if (id != null) 'id': id!,
    if (primaryCertificate != null) 'primary_certificate': primaryCertificate!,
    if (status != null) 'status': status!,
    if (type_ != null) 'type': type_!,
    if (validationErrors != null)
      'validation_errors': validationErrors!.map((e) => e.toJson()).toList(),
    if (validationMethod != null) 'validation_method': validationMethod!,
    if (validationRecords != null)
      'validation_records': validationRecords!.map((e) => e.toJson()).toList(),
    if (validityDays != null) 'validity_days': validityDays!,
  };

  CertificatePack copyWith({
    String? certificateAuthority,
    List<CertificatePackCertificate>? certificates,
    bool? cloudflareBranding,
    List<ValidationRecord>? dcvDelegationRecords,
    List<String>? hosts,
    String? id,
    String? primaryCertificate,
    String? status,
    String? type_,
    List<CertificatePackValidationErrorsItem>? validationErrors,
    String? validationMethod,
    List<ValidationRecord>? validationRecords,
    int? validityDays,
    Map<String, Object?>? extra,
  }) => CertificatePack(
    certificateAuthority: certificateAuthority ?? this.certificateAuthority,
    certificates: certificates ?? this.certificates,
    cloudflareBranding: cloudflareBranding ?? this.cloudflareBranding,
    dcvDelegationRecords: dcvDelegationRecords ?? this.dcvDelegationRecords,
    hosts: hosts ?? this.hosts,
    id: id ?? this.id,
    primaryCertificate: primaryCertificate ?? this.primaryCertificate,
    status: status ?? this.status,
    type_: type_ ?? this.type_,
    validationErrors: validationErrors ?? this.validationErrors,
    validationMethod: validationMethod ?? this.validationMethod,
    validationRecords: validationRecords ?? this.validationRecords,
    validityDays: validityDays ?? this.validityDays,
    extra: extra ?? this.extra,
  );
}

/// An individual certificate within a certificate pack.
class CertificatePackCertificate {
  const CertificatePackCertificate({
    this.bundleMethod,
    this.expiresOn,
    this.geoRestrictions,
    this.hosts,
    this.id,
    this.issuer,
    this.modifiedOn,
    this.priority,
    this.signature,
    this.status,
    this.uploadedOn,
    this.zoneId,
    this.extra = const <String, Object?>{},
  });

  factory CertificatePackCertificate.fromJson(Map<String, Object?> json) =>
      CertificatePackCertificate(
        bundleMethod: asString(json['bundle_method']),
        expiresOn: asString(json['expires_on']),
        geoRestrictions: asModel(
          json['geo_restrictions'],
          CertificatePackCertificateGeoRestrictions.fromJson,
        ),
        hosts: asPrimitiveList<String>(json['hosts'], asString),
        id: asString(json['id']),
        issuer: asString(json['issuer']),
        modifiedOn: asString(json['modified_on']),
        priority: asNum(json['priority']),
        signature: asString(json['signature']),
        status: asString(json['status']),
        uploadedOn: asString(json['uploaded_on']),
        zoneId: asString(json['zone_id']),
        extra: extraOf(json, _knownKeys),
      );

  /// Certificate bundle method.
  final String? bundleMethod;

  /// When the certificate from the authority expires.
  final String? expiresOn;

  /// Specify the region where your private key can be held locally.
  final CertificatePackCertificateGeoRestrictions? geoRestrictions;

  /// Hostnames covered by this certificate.
  final List<String>? hosts;

  /// Certificate identifier.
  final String? id;

  /// The certificate authority that issued the certificate.
  final String? issuer;

  /// When the certificate was last modified.
  final String? modifiedOn;

  /// The order/priority in which the certificate will be used.
  final num? priority;

  /// The type of hash used for the certificate.
  final String? signature;

  /// Certificate status.
  final String? status;

  /// When the certificate was uploaded to Cloudflare.
  final String? uploadedOn;

  /// Identifier.
  final String? zoneId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'bundle_method',
    'expires_on',
    'geo_restrictions',
    'hosts',
    'id',
    'issuer',
    'modified_on',
    'priority',
    'signature',
    'status',
    'uploaded_on',
    'zone_id',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (bundleMethod != null) 'bundle_method': bundleMethod!,
    if (expiresOn != null) 'expires_on': expiresOn!,
    if (geoRestrictions != null) 'geo_restrictions': geoRestrictions!.toJson(),
    if (hosts != null) 'hosts': hosts!,
    if (id != null) 'id': id!,
    if (issuer != null) 'issuer': issuer!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (priority != null) 'priority': priority!,
    if (signature != null) 'signature': signature!,
    if (status != null) 'status': status!,
    if (uploadedOn != null) 'uploaded_on': uploadedOn!,
    if (zoneId != null) 'zone_id': zoneId!,
  };

  CertificatePackCertificate copyWith({
    String? bundleMethod,
    String? expiresOn,
    CertificatePackCertificateGeoRestrictions? geoRestrictions,
    List<String>? hosts,
    String? id,
    String? issuer,
    String? modifiedOn,
    num? priority,
    String? signature,
    String? status,
    String? uploadedOn,
    String? zoneId,
    Map<String, Object?>? extra,
  }) => CertificatePackCertificate(
    bundleMethod: bundleMethod ?? this.bundleMethod,
    expiresOn: expiresOn ?? this.expiresOn,
    geoRestrictions: geoRestrictions ?? this.geoRestrictions,
    hosts: hosts ?? this.hosts,
    id: id ?? this.id,
    issuer: issuer ?? this.issuer,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    priority: priority ?? this.priority,
    signature: signature ?? this.signature,
    status: status ?? this.status,
    uploadedOn: uploadedOn ?? this.uploadedOn,
    zoneId: zoneId ?? this.zoneId,
    extra: extra ?? this.extra,
  );
}

/// Specify the region where your private key can be held locally.
class CertificatePackCertificateGeoRestrictions {
  const CertificatePackCertificateGeoRestrictions({
    this.label,
    this.extra = const <String, Object?>{},
  });

  factory CertificatePackCertificateGeoRestrictions.fromJson(
    Map<String, Object?> json,
  ) => CertificatePackCertificateGeoRestrictions(
    label: asString(json['label']),
    extra: extraOf(json, _knownKeys),
  );

  /// Allowed values: `us`, `eu`, `highest_security`.
  final String? label;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'label'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (label != null) 'label': label!,
  };

  CertificatePackCertificateGeoRestrictions copyWith({
    String? label,
    Map<String, Object?>? extra,
  }) => CertificatePackCertificateGeoRestrictions(
    label: label ?? this.label,
    extra: extra ?? this.extra,
  );
}

class CertificatePackValidationErrorsItem {
  const CertificatePackValidationErrorsItem({
    this.message,
    this.extra = const <String, Object?>{},
  });

  factory CertificatePackValidationErrorsItem.fromJson(
    Map<String, Object?> json,
  ) => CertificatePackValidationErrorsItem(
    message: asString(json['message']),
    extra: extraOf(json, _knownKeys),
  );

  /// A domain validation error.
  final String? message;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'message'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (message != null) 'message': message!,
  };

  CertificatePackValidationErrorsItem copyWith({
    String? message,
    Map<String, Object?>? extra,
  }) => CertificatePackValidationErrorsItem(
    message: message ?? this.message,
    extra: extra ?? this.extra,
  );
}

/// A Cloudflare Tunnel that connects your origin to Cloudflare's edge.
class CfdTunnel {
  const CfdTunnel({
    this.accountTag,
    this.configSrc,
    this.connections,
    this.connsActiveAt,
    this.connsInactiveAt,
    this.createdAt,
    this.deletedAt,
    this.id,
    this.metadata,
    this.name,
    this.remoteConfig,
    this.status,
    this.tunType,
    this.extra = const <String, Object?>{},
  });

  factory CfdTunnel.fromJson(Map<String, Object?> json) => CfdTunnel(
    accountTag: asString(json['account_tag']),
    configSrc: asString(json['config_src']),
    connections: asModelList(json['connections'], SchemasConnection.fromJson),
    connsActiveAt: asString(json['conns_active_at']),
    connsInactiveAt: asString(json['conns_inactive_at']),
    createdAt: asString(json['created_at']),
    deletedAt: asString(json['deleted_at']),
    id: asString(json['id']),
    metadata: asMap(json['metadata']),
    name: asString(json['name']),
    remoteConfig: asBool(json['remote_config']),
    status: asString(json['status']),
    tunType: asString(json['tun_type']),
    extra: extraOf(json, _knownKeys),
  );

  /// Cloudflare account ID
  final String? accountTag;

  /// Indicates if this is a locally or remotely configured tunnel. If `local`,
  /// manage the tunnel using a YAML file on the origin machine. If `cloudflare`,
  /// manage the tunnel on the Zero Trust dashboard. Allowed values: `local`,
  /// `cloudflare`.
  final String? configSrc;

  /// The Cloudflare Tunnel connections between your origin and Cloudflare's edge.
  final List<SchemasConnection>? connections;

  /// Timestamp of when the tunnel established at least one connection to
  /// Cloudflare's edge. If `null`, the tunnel is inactive.
  final String? connsActiveAt;

  /// Timestamp of when the tunnel became inactive (no connections to Cloudflare's
  /// edge). If `null`, the tunnel is active.
  final String? connsInactiveAt;

  /// Timestamp of when the resource was created.
  final String? createdAt;

  /// Timestamp of when the resource was deleted. If `null`, the resource has not
  /// been deleted.
  final String? deletedAt;

  /// UUID of the tunnel.
  final String? id;

  /// Metadata associated with the tunnel.
  final Map<String, Object?>? metadata;

  /// A user-friendly name for a tunnel.
  final String? name;

  /// If `true`, the tunnel can be configured remotely from the Zero Trust
  /// dashboard. If `false`, the tunnel must be configured locally on the origin
  /// machine.
  final bool? remoteConfig;

  /// The status of the tunnel. Valid values are `inactive` (tunnel has never been
  /// run), `degraded` (tunnel is active and able to serve traffic but in an
  /// unhealthy state), `healthy` (tunnel is active and able to serve traffic), or
  /// `down` (tunnel can not serve traffic as it has no connections to the
  /// Cloudflare Edge). Allowed values: `inactive`, `degraded`, `healthy`, `down`.
  final String? status;

  /// The type of tunnel. Allowed values: `cfd_tunnel`, `warp_connector`, `warp`,
  /// `magic`, `ip_sec`, `gre`, `cni`.
  final String? tunType;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'account_tag',
    'config_src',
    'connections',
    'conns_active_at',
    'conns_inactive_at',
    'created_at',
    'deleted_at',
    'id',
    'metadata',
    'name',
    'remote_config',
    'status',
    'tun_type',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (accountTag != null) 'account_tag': accountTag!,
    if (configSrc != null) 'config_src': configSrc!,
    if (connections != null)
      'connections': connections!.map((e) => e.toJson()).toList(),
    if (connsActiveAt != null) 'conns_active_at': connsActiveAt!,
    if (connsInactiveAt != null) 'conns_inactive_at': connsInactiveAt!,
    if (createdAt != null) 'created_at': createdAt!,
    if (deletedAt != null) 'deleted_at': deletedAt!,
    if (id != null) 'id': id!,
    if (metadata != null) 'metadata': metadata!,
    if (name != null) 'name': name!,
    if (remoteConfig != null) 'remote_config': remoteConfig!,
    if (status != null) 'status': status!,
    if (tunType != null) 'tun_type': tunType!,
  };

  CfdTunnel copyWith({
    String? accountTag,
    String? configSrc,
    List<SchemasConnection>? connections,
    String? connsActiveAt,
    String? connsInactiveAt,
    String? createdAt,
    String? deletedAt,
    String? id,
    Map<String, Object?>? metadata,
    String? name,
    bool? remoteConfig,
    String? status,
    String? tunType,
    Map<String, Object?>? extra,
  }) => CfdTunnel(
    accountTag: accountTag ?? this.accountTag,
    configSrc: configSrc ?? this.configSrc,
    connections: connections ?? this.connections,
    connsActiveAt: connsActiveAt ?? this.connsActiveAt,
    connsInactiveAt: connsInactiveAt ?? this.connsInactiveAt,
    createdAt: createdAt ?? this.createdAt,
    deletedAt: deletedAt ?? this.deletedAt,
    id: id ?? this.id,
    metadata: metadata ?? this.metadata,
    name: name ?? this.name,
    remoteConfig: remoteConfig ?? this.remoteConfig,
    status: status ?? this.status,
    tunType: tunType ?? this.tunType,
    extra: extra ?? this.extra,
  );
}

/// The rule configuration.
class Configuration {
  const Configuration({
    this.target,
    this.value,
    this.extra = const <String, Object?>{},
  });

  factory Configuration.fromJson(Map<String, Object?> json) => Configuration(
    target: asString(json['target']),
    value: asString(json['value']),
    extra: extraOf(json, _knownKeys),
  );

  /// The configuration target. You must set the target to `country` when
  /// specifying a country code in the rule. Allowed values: `country`.
  final String? target;

  /// The two-letter ISO-3166-1 alpha-2 code to match. For more information, refer
  /// to [IP Access rules:
  /// Parameters](https://developers.cloudflare.com/waf/tools/ip-access-rules/parameters/#country).
  final String? value;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'target', 'value'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (target != null) 'target': target!,
    if (value != null) 'value': value!,
  };

  Configuration copyWith({
    String? target,
    String? value,
    Map<String, Object?>? extra,
  }) => Configuration(
    target: target ?? this.target,
    value: value ?? this.value,
    extra: extra ?? this.extra,
  );
}

/// The rules that define how users may connect to targets secured by your
/// application.
class ConnectionRules {
  const ConnectionRules({this.rdp, this.extra = const <String, Object?>{}});

  factory ConnectionRules.fromJson(Map<String, Object?> json) =>
      ConnectionRules(
        rdp: asModel(json['rdp'], ConnectionRulesRdp.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// The RDP-specific rules that define clipboard behavior for RDP connections.
  final ConnectionRulesRdp? rdp;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'rdp'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (rdp != null) 'rdp': rdp!.toJson(),
  };

  ConnectionRules copyWith({
    ConnectionRulesRdp? rdp,
    Map<String, Object?>? extra,
  }) => ConnectionRules(rdp: rdp ?? this.rdp, extra: extra ?? this.extra);
}

/// The rules that define how users may connect to the targets secured by your
/// application.
class ConnectionRulesInfra {
  const ConnectionRulesInfra({
    this.ssh,
    this.extra = const <String, Object?>{},
  });

  factory ConnectionRulesInfra.fromJson(Map<String, Object?> json) =>
      ConnectionRulesInfra(
        ssh: asModel(json['ssh'], ConnectionRulesSsh.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// The SSH-specific rules that define how users may connect to the targets
  /// secured by your application.
  final ConnectionRulesSsh? ssh;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'ssh'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (ssh != null) 'ssh': ssh!.toJson(),
  };

  ConnectionRulesInfra copyWith({
    ConnectionRulesSsh? ssh,
    Map<String, Object?>? extra,
  }) => ConnectionRulesInfra(ssh: ssh ?? this.ssh, extra: extra ?? this.extra);
}

/// The RDP-specific rules that define clipboard behavior for RDP connections.
class ConnectionRulesRdp {
  const ConnectionRulesRdp({
    this.allowedClipboardLocalToRemoteFormats,
    this.allowedClipboardRemoteToLocalFormats,
    this.extra = const <String, Object?>{},
  });

  factory ConnectionRulesRdp.fromJson(Map<String, Object?> json) =>
      ConnectionRulesRdp(
        allowedClipboardLocalToRemoteFormats: asPrimitiveList<String>(
          json['allowed_clipboard_local_to_remote_formats'],
          asString,
        ),
        allowedClipboardRemoteToLocalFormats: asPrimitiveList<String>(
          json['allowed_clipboard_remote_to_local_formats'],
          asString,
        ),
        extra: extraOf(json, _knownKeys),
      );

  /// Clipboard formats allowed when copying from local machine to remote RDP
  /// session.
  final List<String>? allowedClipboardLocalToRemoteFormats;

  /// Clipboard formats allowed when copying from remote RDP session to local
  /// machine.
  final List<String>? allowedClipboardRemoteToLocalFormats;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'allowed_clipboard_local_to_remote_formats',
    'allowed_clipboard_remote_to_local_formats',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (allowedClipboardLocalToRemoteFormats != null)
      'allowed_clipboard_local_to_remote_formats':
          allowedClipboardLocalToRemoteFormats!,
    if (allowedClipboardRemoteToLocalFormats != null)
      'allowed_clipboard_remote_to_local_formats':
          allowedClipboardRemoteToLocalFormats!,
  };

  ConnectionRulesRdp copyWith({
    List<String>? allowedClipboardLocalToRemoteFormats,
    List<String>? allowedClipboardRemoteToLocalFormats,
    Map<String, Object?>? extra,
  }) => ConnectionRulesRdp(
    allowedClipboardLocalToRemoteFormats:
        allowedClipboardLocalToRemoteFormats ??
        this.allowedClipboardLocalToRemoteFormats,
    allowedClipboardRemoteToLocalFormats:
        allowedClipboardRemoteToLocalFormats ??
        this.allowedClipboardRemoteToLocalFormats,
    extra: extra ?? this.extra,
  );
}

/// The SSH-specific rules that define how users may connect to the targets
/// secured by your application.
class ConnectionRulesSsh {
  const ConnectionRulesSsh({
    this.allowEmailAlias,
    this.capabilities,
    this.usernames,
    this.extra = const <String, Object?>{},
  });

  factory ConnectionRulesSsh.fromJson(Map<String, Object?> json) =>
      ConnectionRulesSsh(
        allowEmailAlias: asBool(json['allow_email_alias']),
        capabilities: asModel(json['capabilities'], SshCapabilities.fromJson),
        usernames: asPrimitiveList<String>(json['usernames'], asString),
        extra: extraOf(json, _knownKeys),
      );

  /// Enables using Identity Provider email alias as SSH username.
  final bool? allowEmailAlias;

  /// Sets the SSH actions the policy allows. Omit this field to allow shell, exec
  /// and SFTP. Actions you leave out of the object default to false. Set at least
  /// one to true. An update that omits this field resets the policy to shell,
  /// exec and SFTP.
  final SshCapabilities? capabilities;

  /// Contains the Unix usernames that may be used when connecting over SSH.
  final List<String>? usernames;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'allow_email_alias',
    'capabilities',
    'usernames',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (allowEmailAlias != null) 'allow_email_alias': allowEmailAlias!,
    if (capabilities != null) 'capabilities': capabilities!.toJson(),
    if (usernames != null) 'usernames': usernames!,
  };

  ConnectionRulesSsh copyWith({
    bool? allowEmailAlias,
    SshCapabilities? capabilities,
    List<String>? usernames,
    Map<String, Object?>? extra,
  }) => ConnectionRulesSsh(
    allowEmailAlias: allowEmailAlias ?? this.allowEmailAlias,
    capabilities: capabilities ?? this.capabilities,
    usernames: usernames ?? this.usernames,
    extra: extra ?? this.extra,
  );
}

/// Configures cookie attributes for the waiting room cookie. This encrypted
/// cookie stores a user's status in the waiting room, such as queue position.
class CookieAttributes {
  const CookieAttributes({
    this.samesite,
    this.secure,
    this.extra = const <String, Object?>{},
  });

  factory CookieAttributes.fromJson(Map<String, Object?> json) =>
      CookieAttributes(
        samesite: asString(json['samesite']),
        secure: asString(json['secure']),
        extra: extraOf(json, _knownKeys),
      );

  /// Configures the SameSite attribute on the waiting room cookie. Value `auto`
  /// will be translated to `lax` or `none` depending if **Always Use HTTPS** is
  /// enabled. Note that when using value `none`, the secure attribute cannot be
  /// set to `never`. Allowed values: `auto`, `lax`, `none`, `strict`.
  final String? samesite;

  /// Configures the Secure attribute on the waiting room cookie. Value `always`
  /// indicates that the Secure attribute will be set in the Set-Cookie header,
  /// `never` indicates that the Secure attribute will not be set, and `auto` will
  /// set the Secure attribute depending if **Always Use HTTPS** is enabled.
  /// Allowed values: `auto`, `always`, `never`.
  final String? secure;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'samesite', 'secure'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (samesite != null) 'samesite': samesite!,
    if (secure != null) 'secure': secure!,
  };

  CookieAttributes copyWith({
    String? samesite,
    String? secure,
    Map<String, Object?>? extra,
  }) => CookieAttributes(
    samesite: samesite ?? this.samesite,
    secure: secure ?? this.secure,
    extra: extra ?? this.extra,
  );
}

class CorsHeaders {
  const CorsHeaders({
    this.allowAllHeaders,
    this.allowAllMethods,
    this.allowAllOrigins,
    this.allowCredentials,
    this.allowedHeaders,
    this.allowedMethods,
    this.allowedOrigins,
    this.maxAge,
    this.extra = const <String, Object?>{},
  });

  factory CorsHeaders.fromJson(Map<String, Object?> json) => CorsHeaders(
    allowAllHeaders: asBool(json['allow_all_headers']),
    allowAllMethods: asBool(json['allow_all_methods']),
    allowAllOrigins: asBool(json['allow_all_origins']),
    allowCredentials: asBool(json['allow_credentials']),
    allowedHeaders: asPrimitiveList<String>(json['allowed_headers'], asString),
    allowedMethods: asPrimitiveList<String>(json['allowed_methods'], asString),
    allowedOrigins: asPrimitiveList<String>(json['allowed_origins'], asString),
    maxAge: asNum(json['max_age']),
    extra: extraOf(json, _knownKeys),
  );

  /// Allows all HTTP request headers.
  final bool? allowAllHeaders;

  /// Allows all HTTP request methods.
  final bool? allowAllMethods;

  /// Allows all origins.
  final bool? allowAllOrigins;

  /// When set to `true`, includes credentials (cookies, authorization headers, or
  /// TLS client certificates) with requests.
  final bool? allowCredentials;

  /// Allowed HTTP request headers.
  final List<String>? allowedHeaders;

  /// Allowed HTTP request methods.
  final List<String>? allowedMethods;

  /// Allowed origins.
  final List<String>? allowedOrigins;

  /// The maximum number of seconds the results of a preflight request can be
  /// cached.
  final num? maxAge;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'allow_all_headers',
    'allow_all_methods',
    'allow_all_origins',
    'allow_credentials',
    'allowed_headers',
    'allowed_methods',
    'allowed_origins',
    'max_age',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (allowAllHeaders != null) 'allow_all_headers': allowAllHeaders!,
    if (allowAllMethods != null) 'allow_all_methods': allowAllMethods!,
    if (allowAllOrigins != null) 'allow_all_origins': allowAllOrigins!,
    if (allowCredentials != null) 'allow_credentials': allowCredentials!,
    if (allowedHeaders != null) 'allowed_headers': allowedHeaders!,
    if (allowedMethods != null) 'allowed_methods': allowedMethods!,
    if (allowedOrigins != null) 'allowed_origins': allowedOrigins!,
    if (maxAge != null) 'max_age': maxAge!,
  };

  CorsHeaders copyWith({
    bool? allowAllHeaders,
    bool? allowAllMethods,
    bool? allowAllOrigins,
    bool? allowCredentials,
    List<String>? allowedHeaders,
    List<String>? allowedMethods,
    List<String>? allowedOrigins,
    num? maxAge,
    Map<String, Object?>? extra,
  }) => CorsHeaders(
    allowAllHeaders: allowAllHeaders ?? this.allowAllHeaders,
    allowAllMethods: allowAllMethods ?? this.allowAllMethods,
    allowAllOrigins: allowAllOrigins ?? this.allowAllOrigins,
    allowCredentials: allowCredentials ?? this.allowCredentials,
    allowedHeaders: allowedHeaders ?? this.allowedHeaders,
    allowedMethods: allowedMethods ?? this.allowedMethods,
    allowedOrigins: allowedOrigins ?? this.allowedOrigins,
    maxAge: maxAge ?? this.maxAge,
    extra: extra ?? this.extra,
  );
}

class CreateZoneRulesetRuleBody {
  const CreateZoneRulesetRuleBody({
    this.action,
    this.actionParameters,
    this.categories,
    this.description,
    this.enabled,
    this.exposedCredentialCheck,
    this.expression,
    this.id,
    this.lastUpdated,
    this.logging,
    this.ratelimit,
    this.ref,
    this.version,
    this.position,
    this.extra = const <String, Object?>{},
  });

  factory CreateZoneRulesetRuleBody.fromJson(Map<String, Object?> json) =>
      CreateZoneRulesetRuleBody(
        action: asString(json['action']),
        actionParameters: asModel(
          json['action_parameters'],
          CreateZoneRulesetRuleBodyActionParameters.fromJson,
        ),
        categories: asPrimitiveList<String>(json['categories'], asString),
        description: asString(json['description']),
        enabled: json['enabled'],
        exposedCredentialCheck: asModel(
          json['exposed_credential_check'],
          RuleExposedCredentialCheck.fromJson,
        ),
        expression: asString(json['expression']),
        id: asString(json['id']),
        lastUpdated: asString(json['last_updated']),
        logging: asModel(json['logging'], RuleLogging.fromJson),
        ratelimit: asModel(json['ratelimit'], RuleRatelimit.fromJson),
        ref: asString(json['ref']),
        version: asString(json['version']),
        position: asModel(
          json['position'],
          CreateZoneRulesetRuleBodyPosition.fromJson,
        ),
        extra: extraOf(json, _knownKeys),
      );

  /// Allowed values: `transform_response_html`.
  final String? action;
  final CreateZoneRulesetRuleBodyActionParameters? actionParameters;

  /// The categories of the rule.
  final List<String>? categories;
  final String? description;
  final Object? enabled;

  /// Configuration for exposed credential checking.
  final RuleExposedCredentialCheck? exposedCredentialCheck;

  /// The expression defining which traffic will match the rule.
  final String? expression;

  /// The unique ID of the rule.
  final String? id;

  /// The timestamp of when the rule was last modified.
  final String? lastUpdated;

  /// An object configuring the rule's logging behavior.
  final RuleLogging? logging;

  /// An object configuring the rule's rate limit behavior.
  final RuleRatelimit? ratelimit;

  /// The reference of the rule (the rule's ID by default).
  final String? ref;

  /// The version of the rule.
  final String? version;
  final CreateZoneRulesetRuleBodyPosition? position;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'action',
    'action_parameters',
    'categories',
    'description',
    'enabled',
    'exposed_credential_check',
    'expression',
    'id',
    'last_updated',
    'logging',
    'ratelimit',
    'ref',
    'version',
    'position',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (action != null) 'action': action!,
    if (actionParameters != null)
      'action_parameters': actionParameters!.toJson(),
    if (categories != null) 'categories': categories!,
    if (description != null) 'description': description!,
    if (enabled != null) 'enabled': enabled!,
    if (exposedCredentialCheck != null)
      'exposed_credential_check': exposedCredentialCheck!.toJson(),
    if (expression != null) 'expression': expression!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (logging != null) 'logging': logging!.toJson(),
    if (ratelimit != null) 'ratelimit': ratelimit!.toJson(),
    if (ref != null) 'ref': ref!,
    if (version != null) 'version': version!,
    if (position != null) 'position': position!.toJson(),
  };

  CreateZoneRulesetRuleBody copyWith({
    String? action,
    CreateZoneRulesetRuleBodyActionParameters? actionParameters,
    List<String>? categories,
    String? description,
    Object? enabled,
    RuleExposedCredentialCheck? exposedCredentialCheck,
    String? expression,
    String? id,
    String? lastUpdated,
    RuleLogging? logging,
    RuleRatelimit? ratelimit,
    String? ref,
    String? version,
    CreateZoneRulesetRuleBodyPosition? position,
    Map<String, Object?>? extra,
  }) => CreateZoneRulesetRuleBody(
    action: action ?? this.action,
    actionParameters: actionParameters ?? this.actionParameters,
    categories: categories ?? this.categories,
    description: description ?? this.description,
    enabled: enabled ?? this.enabled,
    exposedCredentialCheck:
        exposedCredentialCheck ?? this.exposedCredentialCheck,
    expression: expression ?? this.expression,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    logging: logging ?? this.logging,
    ratelimit: ratelimit ?? this.ratelimit,
    ref: ref ?? this.ref,
    version: version ?? this.version,
    position: position ?? this.position,
    extra: extra ?? this.extra,
  );
}

class CreateZoneRulesetRuleBodyActionParameters {
  const CreateZoneRulesetRuleBodyActionParameters({
    this.linkMaze,
    this.extra = const <String, Object?>{},
  });

  factory CreateZoneRulesetRuleBodyActionParameters.fromJson(
    Map<String, Object?> json,
  ) => CreateZoneRulesetRuleBodyActionParameters(
    linkMaze: asMap(json['link_maze']),
    extra: extraOf(json, _knownKeys),
  );

  /// Enables the link maze transformation on the response.
  final Map<String, Object?>? linkMaze;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'link_maze'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (linkMaze != null) 'link_maze': linkMaze!,
  };

  CreateZoneRulesetRuleBodyActionParameters copyWith({
    Map<String, Object?>? linkMaze,
    Map<String, Object?>? extra,
  }) => CreateZoneRulesetRuleBodyActionParameters(
    linkMaze: linkMaze ?? this.linkMaze,
    extra: extra ?? this.extra,
  );
}

class CreateZoneRulesetRuleBodyPosition {
  const CreateZoneRulesetRuleBodyPosition({
    this.before,
    this.after,
    this.index,
    this.extra = const <String, Object?>{},
  });

  factory CreateZoneRulesetRuleBodyPosition.fromJson(
    Map<String, Object?> json,
  ) => CreateZoneRulesetRuleBodyPosition(
    before: asString(json['before']),
    after: asString(json['after']),
    index: asInt(json['index']),
    extra: extraOf(json, _knownKeys),
  );

  /// The ID of another rule to place the rule before. An empty value causes the
  /// rule to be placed at the top.
  final String? before;

  /// The ID of another rule to place the rule after. An empty value causes the
  /// rule to be placed at the bottom.
  final String? after;

  /// An index at which to place the rule, where index 1 is the first rule.
  final int? index;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'before', 'after', 'index'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (before != null) 'before': before!,
    if (after != null) 'after': after!,
    if (index != null) 'index': index!,
  };

  CreateZoneRulesetRuleBodyPosition copyWith({
    String? before,
    String? after,
    int? index,
    Map<String, Object?>? extra,
  }) => CreateZoneRulesetRuleBodyPosition(
    before: before ?? this.before,
    after: after ?? this.after,
    index: index ?? this.index,
    extra: extra ?? this.extra,
  );
}

class CreateZoneRulesetRuleResult {
  const CreateZoneRulesetRuleResult({
    this.description,
    this.id,
    this.lastUpdated,
    this.name,
    this.version,
    this.kind,
    this.phase,
    this.rules,
    this.extra = const <String, Object?>{},
  });

  factory CreateZoneRulesetRuleResult.fromJson(Map<String, Object?> json) =>
      CreateZoneRulesetRuleResult(
        description: asString(json['description']),
        id: json['id'],
        lastUpdated: asString(json['last_updated']),
        name: asString(json['name']),
        version: json['version'],
        kind: asString(json['kind']),
        phase: asString(json['phase']),
        rules: asModelList(json['rules'], ResponseRule.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// An informative description of the ruleset.
  final String? description;
  final Object? id;

  /// The timestamp of when the ruleset was last modified.
  final String? lastUpdated;
  final String? name;
  final Object? version;

  /// The kind of the ruleset. Allowed values: `managed`, `custom`, `root`,
  /// `zone`.
  final String? kind;

  /// The phase of the ruleset. Allowed values: `ddos_l4`, `ddos_l7`,
  /// `http_config_settings`, `http_custom_errors`, `http_log_custom_fields`,
  /// `http_ratelimit`, `http_request_cache_settings`,
  /// `http_request_dynamic_redirect`, `http_request_firewall_custom`,
  /// `http_request_firewall_managed`, `http_request_late_transform`,
  /// `http_request_origin`, `http_request_redirect`, `http_request_sanitize`,
  /// `http_request_sbfm`, `http_request_transform`,
  /// `http_response_cache_settings`, `http_response_compression`,
  /// `http_response_firewall_custom`, `http_response_firewall_managed`,
  /// `http_response_headers_transform`, `magic_transit`,
  /// `magic_transit_ids_managed`, `magic_transit_managed`,
  /// `magic_transit_ratelimit`.
  final String? phase;

  /// The list of rules in the ruleset.
  final List<ResponseRule>? rules;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'description',
    'id',
    'last_updated',
    'name',
    'version',
    'kind',
    'phase',
    'rules',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (description != null) 'description': description!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (name != null) 'name': name!,
    if (version != null) 'version': version!,
    if (kind != null) 'kind': kind!,
    if (phase != null) 'phase': phase!,
    if (rules != null) 'rules': rules!.map((e) => e.toJson()).toList(),
  };

  CreateZoneRulesetRuleResult copyWith({
    String? description,
    Object? id,
    String? lastUpdated,
    String? name,
    Object? version,
    String? kind,
    String? phase,
    List<ResponseRule>? rules,
    Map<String, Object?>? extra,
  }) => CreateZoneRulesetRuleResult(
    description: description ?? this.description,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    name: name ?? this.name,
    version: version ?? this.version,
    kind: kind ?? this.kind,
    phase: phase ?? this.phase,
    rules: rules ?? this.rules,
    extra: extra ?? this.extra,
  );
}

class CustomHostname {
  const CustomHostname({
    this.createdAt,
    this.customMetadata,
    this.customOriginServer,
    this.customOriginSni,
    this.hostname,
    this.id,
    this.ownershipVerification,
    this.ownershipVerificationHttp,
    this.ssl,
    this.status,
    this.verificationErrors,
    this.extra = const <String, Object?>{},
  });

  factory CustomHostname.fromJson(Map<String, Object?> json) => CustomHostname(
    createdAt: asString(json['created_at']),
    customMetadata: asMap(json['custom_metadata']),
    customOriginServer: asString(json['custom_origin_server']),
    customOriginSni: asString(json['custom_origin_sni']),
    hostname: asString(json['hostname']),
    id: asString(json['id']),
    ownershipVerification: asModel(
      json['ownership_verification'],
      OwnershipVerification.fromJson,
    ),
    ownershipVerificationHttp: asModel(
      json['ownership_verification_http'],
      OwnershipVerificationHttp.fromJson,
    ),
    ssl: asModel(json['ssl'], Ssl.fromJson),
    status: asString(json['status']),
    verificationErrors: asPrimitiveList<String>(
      json['verification_errors'],
      asString,
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// This is the time the hostname was created.
  final String? createdAt;

  /// Unique key/value metadata for this hostname. These are per-hostname
  /// (customer) settings.
  final Map<String, Object?>? customMetadata;

  /// a valid hostname that’s been added to your DNS zone as an A, AAAA, or CNAME
  /// record.
  final String? customOriginServer;

  /// A hostname that will be sent to your custom origin server as SNI for TLS
  /// handshake. This can be a valid subdomain of the zone or custom origin server
  /// name or the string ':request_host_header:' which will cause the host header
  /// in the request to be used as SNI. Not configurable with default/fallback
  /// origin server.
  final String? customOriginSni;

  /// The custom hostname that will point to your hostname via CNAME.
  final String? hostname;

  /// Custom hostname identifier tag.
  final String? id;

  /// This is a record which can be placed to activate a hostname.
  final OwnershipVerification? ownershipVerification;

  /// This presents the token to be served by the given http url to activate a
  /// hostname.
  final OwnershipVerificationHttp? ownershipVerificationHttp;

  /// SSL properties for the custom hostname.
  final Ssl? ssl;

  /// Status of the hostname's activation. Allowed values: `active`, `pending`,
  /// `active_redeploying`, `moved`, `pending_deletion`, `deleted`,
  /// `pending_blocked`, `pending_migration`, `pending_provisioned`,
  /// `test_pending`, `test_active`, `test_active_apex`, `test_blocked`,
  /// `test_failed`, `provisioned`, `blocked`.
  final String? status;

  /// These are errors that were encountered while trying to activate a hostname.
  final List<String>? verificationErrors;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'created_at',
    'custom_metadata',
    'custom_origin_server',
    'custom_origin_sni',
    'hostname',
    'id',
    'ownership_verification',
    'ownership_verification_http',
    'ssl',
    'status',
    'verification_errors',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (createdAt != null) 'created_at': createdAt!,
    if (customMetadata != null) 'custom_metadata': customMetadata!,
    if (customOriginServer != null) 'custom_origin_server': customOriginServer!,
    if (customOriginSni != null) 'custom_origin_sni': customOriginSni!,
    if (hostname != null) 'hostname': hostname!,
    if (id != null) 'id': id!,
    if (ownershipVerification != null)
      'ownership_verification': ownershipVerification!.toJson(),
    if (ownershipVerificationHttp != null)
      'ownership_verification_http': ownershipVerificationHttp!.toJson(),
    if (ssl != null) 'ssl': ssl!.toJson(),
    if (status != null) 'status': status!,
    if (verificationErrors != null) 'verification_errors': verificationErrors!,
  };

  CustomHostname copyWith({
    String? createdAt,
    Map<String, Object?>? customMetadata,
    String? customOriginServer,
    String? customOriginSni,
    String? hostname,
    String? id,
    OwnershipVerification? ownershipVerification,
    OwnershipVerificationHttp? ownershipVerificationHttp,
    Ssl? ssl,
    String? status,
    List<String>? verificationErrors,
    Map<String, Object?>? extra,
  }) => CustomHostname(
    createdAt: createdAt ?? this.createdAt,
    customMetadata: customMetadata ?? this.customMetadata,
    customOriginServer: customOriginServer ?? this.customOriginServer,
    customOriginSni: customOriginSni ?? this.customOriginSni,
    hostname: hostname ?? this.hostname,
    id: id ?? this.id,
    ownershipVerification: ownershipVerification ?? this.ownershipVerification,
    ownershipVerificationHttp:
        ownershipVerificationHttp ?? this.ownershipVerificationHttp,
    ssl: ssl ?? this.ssl,
    status: status ?? this.status,
    verificationErrors: verificationErrors ?? this.verificationErrors,
    extra: extra ?? this.extra,
  );
}

class DatabaseResponse {
  const DatabaseResponse({
    this.createdAt,
    this.fileSize,
    this.jurisdiction,
    this.name,
    this.numTables,
    this.recommendationCount,
    this.uuid,
    this.version,
    this.extra = const <String, Object?>{},
  });

  factory DatabaseResponse.fromJson(Map<String, Object?> json) =>
      DatabaseResponse(
        createdAt: asString(json['created_at']),
        fileSize: asNum(json['file_size']),
        jurisdiction: asString(json['jurisdiction']),
        name: asString(json['name']),
        numTables: asNum(json['num_tables']),
        recommendationCount: asInt(json['recommendation_count']),
        uuid: asString(json['uuid']),
        version: asString(json['version']),
        extra: extraOf(json, _knownKeys),
      );

  /// Specifies the timestamp the resource was created as an ISO8601 string.
  final String? createdAt;

  /// The D1 database's size, in bytes.
  final num? fileSize;

  /// Specify the location to restrict the D1 database to run and store data. If
  /// this option is present, the location hint is ignored. Allowed values: `eu`,
  /// `fedramp`, `us`.
  final String? jurisdiction;

  /// D1 database name.
  final String? name;

  /// The number of tables in the D1 database. This count is no longer accurate
  /// and should not be relied upon.
  final num? numTables;

  /// Number of current index recommendations for the database. To list them, use
  /// `GET
  /// /accounts/{account_id}/d1/insights/recommendations?database_id={database_id}`.
  /// Only returned when requested with `fields`. Left out of every database when
  /// D1 Insights is turned off for the account, or when the count is unavailable,
  /// so a missing value means unknown, not `0`.
  final int? recommendationCount;

  /// D1 database identifier (UUID).
  final String? uuid;
  final String? version;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'created_at',
    'file_size',
    'jurisdiction',
    'name',
    'num_tables',
    'recommendation_count',
    'uuid',
    'version',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (createdAt != null) 'created_at': createdAt!,
    if (fileSize != null) 'file_size': fileSize!,
    if (jurisdiction != null) 'jurisdiction': jurisdiction!,
    if (name != null) 'name': name!,
    if (numTables != null) 'num_tables': numTables!,
    if (recommendationCount != null)
      'recommendation_count': recommendationCount!,
    if (uuid != null) 'uuid': uuid!,
    if (version != null) 'version': version!,
  };

  DatabaseResponse copyWith({
    String? createdAt,
    num? fileSize,
    String? jurisdiction,
    String? name,
    num? numTables,
    int? recommendationCount,
    String? uuid,
    String? version,
    Map<String, Object?>? extra,
  }) => DatabaseResponse(
    createdAt: createdAt ?? this.createdAt,
    fileSize: fileSize ?? this.fileSize,
    jurisdiction: jurisdiction ?? this.jurisdiction,
    name: name ?? this.name,
    numTables: numTables ?? this.numTables,
    recommendationCount: recommendationCount ?? this.recommendationCount,
    uuid: uuid ?? this.uuid,
    version: version ?? this.version,
    extra: extra ?? this.extra,
  );
}

class DeleteZoneRulesetRuleResult {
  const DeleteZoneRulesetRuleResult({
    this.description,
    this.id,
    this.lastUpdated,
    this.name,
    this.version,
    this.kind,
    this.phase,
    this.rules,
    this.extra = const <String, Object?>{},
  });

  factory DeleteZoneRulesetRuleResult.fromJson(Map<String, Object?> json) =>
      DeleteZoneRulesetRuleResult(
        description: asString(json['description']),
        id: json['id'],
        lastUpdated: asString(json['last_updated']),
        name: asString(json['name']),
        version: json['version'],
        kind: asString(json['kind']),
        phase: asString(json['phase']),
        rules: asModelList(json['rules'], ResponseRule.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// An informative description of the ruleset.
  final String? description;
  final Object? id;

  /// The timestamp of when the ruleset was last modified.
  final String? lastUpdated;
  final String? name;
  final Object? version;

  /// The kind of the ruleset. Allowed values: `managed`, `custom`, `root`,
  /// `zone`.
  final String? kind;

  /// The phase of the ruleset. Allowed values: `ddos_l4`, `ddos_l7`,
  /// `http_config_settings`, `http_custom_errors`, `http_log_custom_fields`,
  /// `http_ratelimit`, `http_request_cache_settings`,
  /// `http_request_dynamic_redirect`, `http_request_firewall_custom`,
  /// `http_request_firewall_managed`, `http_request_late_transform`,
  /// `http_request_origin`, `http_request_redirect`, `http_request_sanitize`,
  /// `http_request_sbfm`, `http_request_transform`,
  /// `http_response_cache_settings`, `http_response_compression`,
  /// `http_response_firewall_custom`, `http_response_firewall_managed`,
  /// `http_response_headers_transform`, `magic_transit`,
  /// `magic_transit_ids_managed`, `magic_transit_managed`,
  /// `magic_transit_ratelimit`.
  final String? phase;

  /// The list of rules in the ruleset.
  final List<ResponseRule>? rules;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'description',
    'id',
    'last_updated',
    'name',
    'version',
    'kind',
    'phase',
    'rules',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (description != null) 'description': description!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (name != null) 'name': name!,
    if (version != null) 'version': version!,
    if (kind != null) 'kind': kind!,
    if (phase != null) 'phase': phase!,
    if (rules != null) 'rules': rules!.map((e) => e.toJson()).toList(),
  };

  DeleteZoneRulesetRuleResult copyWith({
    String? description,
    Object? id,
    String? lastUpdated,
    String? name,
    Object? version,
    String? kind,
    String? phase,
    List<ResponseRule>? rules,
    Map<String, Object?>? extra,
  }) => DeleteZoneRulesetRuleResult(
    description: description ?? this.description,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    name: name ?? this.name,
    version: version ?? this.version,
    kind: kind ?? this.kind,
    phase: phase ?? this.phase,
    rules: rules ?? this.rules,
    extra: extra ?? this.extra,
  );
}

class Deployment {
  const Deployment({
    this.aliases,
    this.buildConfig,
    this.createdOn,
    this.deploymentTrigger,
    this.envVars,
    this.environment,
    this.id,
    this.isSkipped,
    this.latestStage,
    this.modifiedOn,
    this.projectId,
    this.projectName,
    this.shortId,
    this.skipReason,
    this.source,
    this.stages,
    this.url,
    this.usesFunctions,
    this.extra = const <String, Object?>{},
  });

  factory Deployment.fromJson(Map<String, Object?> json) => Deployment(
    aliases: asPrimitiveList<String>(json['aliases'], asString),
    buildConfig: asModel(json['build_config'], BuildConfig.fromJson),
    createdOn: asString(json['created_on']),
    deploymentTrigger: asModel(
      json['deployment_trigger'],
      DeploymentDeploymentTrigger.fromJson,
    ),
    envVars: asMap(json['env_vars']),
    environment: asString(json['environment']),
    id: asString(json['id']),
    isSkipped: asBool(json['is_skipped']),
    latestStage: asModel(json['latest_stage'], Stage.fromJson),
    modifiedOn: asString(json['modified_on']),
    projectId: asString(json['project_id']),
    projectName: asString(json['project_name']),
    shortId: asString(json['short_id']),
    skipReason: asString(json['skip_reason']),
    source: asModel(json['source'], Source.fromJson),
    stages: asModelList(json['stages'], Stage.fromJson),
    url: asString(json['url']),
    usesFunctions: asBool(json['uses_functions']),
    extra: extraOf(json, _knownKeys),
  );

  /// A list of alias URLs pointing to this deployment.
  final List<String>? aliases;

  /// Configs for the project build process.
  final BuildConfig? buildConfig;

  /// When the deployment was created.
  final String? createdOn;

  /// Info about what caused the deployment.
  final DeploymentDeploymentTrigger? deploymentTrigger;

  /// Environment variables used for builds and Pages Functions.
  final Map<String, Object?>? envVars;

  /// Type of deploy. Allowed values: `preview`, `production`.
  final String? environment;

  /// Id of the deployment.
  final String? id;

  /// Whether the deployment was skipped.
  final bool? isSkipped;

  /// The status of the deployment.
  final Stage? latestStage;

  /// When the deployment was last modified.
  final String? modifiedOn;

  /// Id of the project.
  final String? projectId;

  /// Name of the Pages project. Must begin with a lowercase letter or digit and
  /// contain only lowercase letters, digits, and hyphens.
  final String? projectName;

  /// Short Id (8 character) of the deployment.
  final String? shortId;

  /// Why the deployment was skipped. Allowed values: `commit_message`,
  /// `preview_deployments_disabled`, `production_deployments_disabled`,
  /// `path_config`, `branch_config`, `pages_to_workers_conversion`,
  /// `superseded_queued_build`.
  final String? skipReason;

  /// Configs for the project source control.
  final Source? source;

  /// List of past stages.
  final List<Stage>? stages;

  /// The live URL to view this deployment.
  final String? url;

  /// Whether the deployment uses functions.
  final bool? usesFunctions;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'aliases',
    'build_config',
    'created_on',
    'deployment_trigger',
    'env_vars',
    'environment',
    'id',
    'is_skipped',
    'latest_stage',
    'modified_on',
    'project_id',
    'project_name',
    'short_id',
    'skip_reason',
    'source',
    'stages',
    'url',
    'uses_functions',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (aliases != null) 'aliases': aliases!,
    if (buildConfig != null) 'build_config': buildConfig!.toJson(),
    if (createdOn != null) 'created_on': createdOn!,
    if (deploymentTrigger != null)
      'deployment_trigger': deploymentTrigger!.toJson(),
    if (envVars != null) 'env_vars': envVars!,
    if (environment != null) 'environment': environment!,
    if (id != null) 'id': id!,
    if (isSkipped != null) 'is_skipped': isSkipped!,
    if (latestStage != null) 'latest_stage': latestStage!.toJson(),
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (projectId != null) 'project_id': projectId!,
    if (projectName != null) 'project_name': projectName!,
    if (shortId != null) 'short_id': shortId!,
    if (skipReason != null) 'skip_reason': skipReason!,
    if (source != null) 'source': source!.toJson(),
    if (stages != null) 'stages': stages!.map((e) => e.toJson()).toList(),
    if (url != null) 'url': url!,
    if (usesFunctions != null) 'uses_functions': usesFunctions!,
  };

  Deployment copyWith({
    List<String>? aliases,
    BuildConfig? buildConfig,
    String? createdOn,
    DeploymentDeploymentTrigger? deploymentTrigger,
    Map<String, Object?>? envVars,
    String? environment,
    String? id,
    bool? isSkipped,
    Stage? latestStage,
    String? modifiedOn,
    String? projectId,
    String? projectName,
    String? shortId,
    String? skipReason,
    Source? source,
    List<Stage>? stages,
    String? url,
    bool? usesFunctions,
    Map<String, Object?>? extra,
  }) => Deployment(
    aliases: aliases ?? this.aliases,
    buildConfig: buildConfig ?? this.buildConfig,
    createdOn: createdOn ?? this.createdOn,
    deploymentTrigger: deploymentTrigger ?? this.deploymentTrigger,
    envVars: envVars ?? this.envVars,
    environment: environment ?? this.environment,
    id: id ?? this.id,
    isSkipped: isSkipped ?? this.isSkipped,
    latestStage: latestStage ?? this.latestStage,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    projectId: projectId ?? this.projectId,
    projectName: projectName ?? this.projectName,
    shortId: shortId ?? this.shortId,
    skipReason: skipReason ?? this.skipReason,
    source: source ?? this.source,
    stages: stages ?? this.stages,
    url: url ?? this.url,
    usesFunctions: usesFunctions ?? this.usesFunctions,
    extra: extra ?? this.extra,
  );
}

class DeploymentConfigValues {
  const DeploymentConfigValues({
    this.aiBindings,
    this.alwaysUseLatestCompatibilityDate,
    this.analyticsEngineDatasets,
    this.browsers,
    this.buildImageMajorVersion,
    this.compatibilityDate,
    this.compatibilityFlags,
    this.d1Databases,
    this.durableObjectNamespaces,
    this.envVars,
    this.failOpen,
    this.hyperdriveBindings,
    this.kvNamespaces,
    this.limits,
    this.mtlsCertificates,
    this.placement,
    this.queueProducers,
    this.r2Buckets,
    this.services,
    this.usageModel,
    this.vectorizeBindings,
    this.wranglerConfigHash,
    this.extra = const <String, Object?>{},
  });

  factory DeploymentConfigValues.fromJson(Map<String, Object?> json) =>
      DeploymentConfigValues(
        aiBindings: asMap(json['ai_bindings']),
        alwaysUseLatestCompatibilityDate: asBool(
          json['always_use_latest_compatibility_date'],
        ),
        analyticsEngineDatasets: asMap(json['analytics_engine_datasets']),
        browsers: asMap(json['browsers']),
        buildImageMajorVersion: asInt(json['build_image_major_version']),
        compatibilityDate: asString(json['compatibility_date']),
        compatibilityFlags: asPrimitiveList<String>(
          json['compatibility_flags'],
          asString,
        ),
        d1Databases: asMap(json['d1_databases']),
        durableObjectNamespaces: asMap(json['durable_object_namespaces']),
        envVars: asMap(json['env_vars']),
        failOpen: asBool(json['fail_open']),
        hyperdriveBindings: asMap(json['hyperdrive_bindings']),
        kvNamespaces: asMap(json['kv_namespaces']),
        limits: asModel(json['limits'], DeploymentConfigValuesLimits.fromJson),
        mtlsCertificates: asMap(json['mtls_certificates']),
        placement: asModel(
          json['placement'],
          DeploymentConfigValuesPlacement.fromJson,
        ),
        queueProducers: asMap(json['queue_producers']),
        r2Buckets: asMap(json['r2_buckets']),
        services: asMap(json['services']),
        usageModel: asString(json['usage_model']),
        vectorizeBindings: asMap(json['vectorize_bindings']),
        wranglerConfigHash: asString(json['wrangler_config_hash']),
        extra: extraOf(json, _knownKeys),
      );

  /// Constellation bindings used for Pages Functions.
  final Map<String, Object?>? aiBindings;

  /// Whether to always use the latest compatibility date for Pages Functions.
  final bool? alwaysUseLatestCompatibilityDate;

  /// Analytics Engine bindings used for Pages Functions.
  final Map<String, Object?>? analyticsEngineDatasets;

  /// Browser bindings used for Pages Functions.
  final Map<String, Object?>? browsers;

  /// The major version of the build image to use for Pages Functions. Version 1
  /// is retired and its projects are moved to version 3. Once a project's builds
  /// have been moved, this is the version the builds run on and
  /// `build_image_auto_upgrade` is set on the project.
  final int? buildImageMajorVersion;

  /// Compatibility date used for Pages Functions.
  final String? compatibilityDate;

  /// Compatibility flags used for Pages Functions.
  final List<String>? compatibilityFlags;

  /// D1 databases used for Pages Functions.
  final Map<String, Object?>? d1Databases;

  /// Durable Object namespaces used for Pages Functions.
  final Map<String, Object?>? durableObjectNamespaces;

  /// Environment variables used for builds and Pages Functions.
  final Map<String, Object?>? envVars;

  /// Whether to fail open when the deployment config cannot be applied.
  final bool? failOpen;

  /// Hyperdrive bindings used for Pages Functions.
  final Map<String, Object?>? hyperdriveBindings;

  /// KV namespaces used for Pages Functions.
  final Map<String, Object?>? kvNamespaces;

  /// Limits for Pages Functions.
  final DeploymentConfigValuesLimits? limits;

  /// mTLS bindings used for Pages Functions.
  final Map<String, Object?>? mtlsCertificates;

  /// Placement setting used for Pages Functions.
  final DeploymentConfigValuesPlacement? placement;

  /// Queue Producer bindings used for Pages Functions.
  final Map<String, Object?>? queueProducers;

  /// R2 buckets used for Pages Functions.
  final Map<String, Object?>? r2Buckets;

  /// Services used for Pages Functions.
  final Map<String, Object?>? services;

  /// The usage model for Pages Functions. Allowed values: `standard`, `bundled`,
  /// `unbound`.
  final String? usageModel;

  /// Vectorize bindings used for Pages Functions.
  final Map<String, Object?>? vectorizeBindings;

  /// Hash of the Wrangler configuration used for the deployment.
  final String? wranglerConfigHash;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'ai_bindings',
    'always_use_latest_compatibility_date',
    'analytics_engine_datasets',
    'browsers',
    'build_image_major_version',
    'compatibility_date',
    'compatibility_flags',
    'd1_databases',
    'durable_object_namespaces',
    'env_vars',
    'fail_open',
    'hyperdrive_bindings',
    'kv_namespaces',
    'limits',
    'mtls_certificates',
    'placement',
    'queue_producers',
    'r2_buckets',
    'services',
    'usage_model',
    'vectorize_bindings',
    'wrangler_config_hash',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (aiBindings != null) 'ai_bindings': aiBindings!,
    if (alwaysUseLatestCompatibilityDate != null)
      'always_use_latest_compatibility_date': alwaysUseLatestCompatibilityDate!,
    if (analyticsEngineDatasets != null)
      'analytics_engine_datasets': analyticsEngineDatasets!,
    if (browsers != null) 'browsers': browsers!,
    if (buildImageMajorVersion != null)
      'build_image_major_version': buildImageMajorVersion!,
    if (compatibilityDate != null) 'compatibility_date': compatibilityDate!,
    if (compatibilityFlags != null) 'compatibility_flags': compatibilityFlags!,
    if (d1Databases != null) 'd1_databases': d1Databases!,
    if (durableObjectNamespaces != null)
      'durable_object_namespaces': durableObjectNamespaces!,
    if (envVars != null) 'env_vars': envVars!,
    if (failOpen != null) 'fail_open': failOpen!,
    if (hyperdriveBindings != null) 'hyperdrive_bindings': hyperdriveBindings!,
    if (kvNamespaces != null) 'kv_namespaces': kvNamespaces!,
    if (limits != null) 'limits': limits!.toJson(),
    if (mtlsCertificates != null) 'mtls_certificates': mtlsCertificates!,
    if (placement != null) 'placement': placement!.toJson(),
    if (queueProducers != null) 'queue_producers': queueProducers!,
    if (r2Buckets != null) 'r2_buckets': r2Buckets!,
    if (services != null) 'services': services!,
    if (usageModel != null) 'usage_model': usageModel!,
    if (vectorizeBindings != null) 'vectorize_bindings': vectorizeBindings!,
    if (wranglerConfigHash != null) 'wrangler_config_hash': wranglerConfigHash!,
  };

  DeploymentConfigValues copyWith({
    Map<String, Object?>? aiBindings,
    bool? alwaysUseLatestCompatibilityDate,
    Map<String, Object?>? analyticsEngineDatasets,
    Map<String, Object?>? browsers,
    int? buildImageMajorVersion,
    String? compatibilityDate,
    List<String>? compatibilityFlags,
    Map<String, Object?>? d1Databases,
    Map<String, Object?>? durableObjectNamespaces,
    Map<String, Object?>? envVars,
    bool? failOpen,
    Map<String, Object?>? hyperdriveBindings,
    Map<String, Object?>? kvNamespaces,
    DeploymentConfigValuesLimits? limits,
    Map<String, Object?>? mtlsCertificates,
    DeploymentConfigValuesPlacement? placement,
    Map<String, Object?>? queueProducers,
    Map<String, Object?>? r2Buckets,
    Map<String, Object?>? services,
    String? usageModel,
    Map<String, Object?>? vectorizeBindings,
    String? wranglerConfigHash,
    Map<String, Object?>? extra,
  }) => DeploymentConfigValues(
    aiBindings: aiBindings ?? this.aiBindings,
    alwaysUseLatestCompatibilityDate:
        alwaysUseLatestCompatibilityDate ??
        this.alwaysUseLatestCompatibilityDate,
    analyticsEngineDatasets:
        analyticsEngineDatasets ?? this.analyticsEngineDatasets,
    browsers: browsers ?? this.browsers,
    buildImageMajorVersion:
        buildImageMajorVersion ?? this.buildImageMajorVersion,
    compatibilityDate: compatibilityDate ?? this.compatibilityDate,
    compatibilityFlags: compatibilityFlags ?? this.compatibilityFlags,
    d1Databases: d1Databases ?? this.d1Databases,
    durableObjectNamespaces:
        durableObjectNamespaces ?? this.durableObjectNamespaces,
    envVars: envVars ?? this.envVars,
    failOpen: failOpen ?? this.failOpen,
    hyperdriveBindings: hyperdriveBindings ?? this.hyperdriveBindings,
    kvNamespaces: kvNamespaces ?? this.kvNamespaces,
    limits: limits ?? this.limits,
    mtlsCertificates: mtlsCertificates ?? this.mtlsCertificates,
    placement: placement ?? this.placement,
    queueProducers: queueProducers ?? this.queueProducers,
    r2Buckets: r2Buckets ?? this.r2Buckets,
    services: services ?? this.services,
    usageModel: usageModel ?? this.usageModel,
    vectorizeBindings: vectorizeBindings ?? this.vectorizeBindings,
    wranglerConfigHash: wranglerConfigHash ?? this.wranglerConfigHash,
    extra: extra ?? this.extra,
  );
}

/// Limits for Pages Functions.
class DeploymentConfigValuesLimits {
  const DeploymentConfigValuesLimits({
    this.cpuMs,
    this.extra = const <String, Object?>{},
  });

  factory DeploymentConfigValuesLimits.fromJson(Map<String, Object?> json) =>
      DeploymentConfigValuesLimits(
        cpuMs: asInt(json['cpu_ms']),
        extra: extraOf(json, _knownKeys),
      );

  /// CPU time limit in milliseconds.
  final int? cpuMs;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'cpu_ms'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (cpuMs != null) 'cpu_ms': cpuMs!,
  };

  DeploymentConfigValuesLimits copyWith({
    int? cpuMs,
    Map<String, Object?>? extra,
  }) => DeploymentConfigValuesLimits(
    cpuMs: cpuMs ?? this.cpuMs,
    extra: extra ?? this.extra,
  );
}

/// Placement setting used for Pages Functions.
class DeploymentConfigValuesPlacement {
  const DeploymentConfigValuesPlacement({
    this.mode,
    this.extra = const <String, Object?>{},
  });

  factory DeploymentConfigValuesPlacement.fromJson(Map<String, Object?> json) =>
      DeploymentConfigValuesPlacement(
        mode: asString(json['mode']),
        extra: extraOf(json, _knownKeys),
      );

  /// Placement mode.
  final String? mode;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'mode'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (mode != null) 'mode': mode!,
  };

  DeploymentConfigValuesPlacement copyWith({
    String? mode,
    Map<String, Object?>? extra,
  }) => DeploymentConfigValuesPlacement(
    mode: mode ?? this.mode,
    extra: extra ?? this.extra,
  );
}

/// Info about what caused the deployment.
class DeploymentDeploymentTrigger {
  const DeploymentDeploymentTrigger({
    this.metadata,
    this.type_,
    this.extra = const <String, Object?>{},
  });

  factory DeploymentDeploymentTrigger.fromJson(Map<String, Object?> json) =>
      DeploymentDeploymentTrigger(
        metadata: asModel(
          json['metadata'],
          DeploymentDeploymentTriggerMetadata.fromJson,
        ),
        type_: asString(json['type']),
        extra: extraOf(json, _knownKeys),
      );

  /// Additional info about the trigger.
  final DeploymentDeploymentTriggerMetadata? metadata;

  /// What caused the deployment. Allowed values: `github:push`, `ad_hoc`,
  /// `deploy_hook`.
  final String? type_;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'metadata', 'type'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (metadata != null) 'metadata': metadata!.toJson(),
    if (type_ != null) 'type': type_!,
  };

  DeploymentDeploymentTrigger copyWith({
    DeploymentDeploymentTriggerMetadata? metadata,
    String? type_,
    Map<String, Object?>? extra,
  }) => DeploymentDeploymentTrigger(
    metadata: metadata ?? this.metadata,
    type_: type_ ?? this.type_,
    extra: extra ?? this.extra,
  );
}

/// Additional info about the trigger.
class DeploymentDeploymentTriggerMetadata {
  const DeploymentDeploymentTriggerMetadata({
    this.branch,
    this.commitDirty,
    this.commitHash,
    this.commitMessage,
    this.extra = const <String, Object?>{},
  });

  factory DeploymentDeploymentTriggerMetadata.fromJson(
    Map<String, Object?> json,
  ) => DeploymentDeploymentTriggerMetadata(
    branch: asString(json['branch']),
    commitDirty: asBool(json['commit_dirty']),
    commitHash: asString(json['commit_hash']),
    commitMessage: asString(json['commit_message']),
    extra: extraOf(json, _knownKeys),
  );

  /// Where the trigger happened.
  final String? branch;

  /// Whether the deployment trigger commit was dirty.
  final bool? commitDirty;

  /// Hash of the deployment trigger commit.
  final String? commitHash;

  /// Message of the deployment trigger commit.
  final String? commitMessage;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'branch',
    'commit_dirty',
    'commit_hash',
    'commit_message',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (branch != null) 'branch': branch!,
    if (commitDirty != null) 'commit_dirty': commitDirty!,
    if (commitHash != null) 'commit_hash': commitHash!,
    if (commitMessage != null) 'commit_message': commitMessage!,
  };

  DeploymentDeploymentTriggerMetadata copyWith({
    String? branch,
    bool? commitDirty,
    String? commitHash,
    String? commitMessage,
    Map<String, Object?>? extra,
  }) => DeploymentDeploymentTriggerMetadata(
    branch: branch ?? this.branch,
    commitDirty: commitDirty ?? this.commitDirty,
    commitHash: commitHash ?? this.commitHash,
    commitMessage: commitMessage ?? this.commitMessage,
    extra: extra ?? this.extra,
  );
}

class DnsRecordPatch {
  const DnsRecordPatch({
    this.comment,
    this.name,
    this.proxied,
    this.settings,
    this.tags,
    this.ttl,
    this.content,
    this.privateRouting,
    this.type_,
    this.priority,
    this.data,
    this.extra = const <String, Object?>{},
  });

  factory DnsRecordPatch.fromJson(Map<String, Object?> json) => DnsRecordPatch(
    comment: asString(json['comment']),
    name: asString(json['name']),
    proxied: asBool(json['proxied']),
    settings: asModel(json['settings'], Settings.fromJson),
    tags: asPrimitiveList<String>(json['tags'], asString),
    ttl: asNum(json['ttl']),
    content: asString(json['content']),
    privateRouting: asBool(json['private_routing']),
    type_: asString(json['type']),
    priority: asNum(json['priority']),
    data: asModel(json['data'], DnsRecordPatchData.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// Comments or notes about the DNS record. This field has no effect on DNS
  /// responses.
  final String? comment;

  /// Complete DNS record name, including the zone name, in Punycode.
  final String? name;

  /// Whether the record is receiving the performance and security benefits of
  /// Cloudflare.
  final bool? proxied;

  /// Settings for the DNS record.
  final Settings? settings;

  /// Custom tags for the DNS record. This field has no effect on DNS responses.
  final List<String>? tags;

  /// Time To Live (TTL) of the DNS record in seconds. Setting to 1 means
  /// 'automatic'. Value must be between 60 and 86400, with the minimum reduced to
  /// 30 for Enterprise zones.
  final num? ttl;

  /// Formatted URI content. See 'data' to set URI properties.
  final String? content;

  /// Enables private network routing to the origin.
  final bool? privateRouting;

  /// Record type. Allowed values: `URI`.
  final String? type_;

  /// Required for MX and URI records; ignored for other record types (but may
  /// still be returned by the API). Records with lower priorities are preferred.
  /// This field is to be deprecated in favor of the priority field within the
  /// data map.
  final num? priority;

  /// Components of a URI record.
  final DnsRecordPatchData? data;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'comment',
    'name',
    'proxied',
    'settings',
    'tags',
    'ttl',
    'content',
    'private_routing',
    'type',
    'priority',
    'data',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (comment != null) 'comment': comment!,
    if (name != null) 'name': name!,
    if (proxied != null) 'proxied': proxied!,
    if (settings != null) 'settings': settings!.toJson(),
    if (tags != null) 'tags': tags!,
    if (ttl != null) 'ttl': ttl!,
    if (content != null) 'content': content!,
    if (privateRouting != null) 'private_routing': privateRouting!,
    if (type_ != null) 'type': type_!,
    if (priority != null) 'priority': priority!,
    if (data != null) 'data': data!.toJson(),
  };

  DnsRecordPatch copyWith({
    String? comment,
    String? name,
    bool? proxied,
    Settings? settings,
    List<String>? tags,
    num? ttl,
    String? content,
    bool? privateRouting,
    String? type_,
    num? priority,
    DnsRecordPatchData? data,
    Map<String, Object?>? extra,
  }) => DnsRecordPatch(
    comment: comment ?? this.comment,
    name: name ?? this.name,
    proxied: proxied ?? this.proxied,
    settings: settings ?? this.settings,
    tags: tags ?? this.tags,
    ttl: ttl ?? this.ttl,
    content: content ?? this.content,
    privateRouting: privateRouting ?? this.privateRouting,
    type_: type_ ?? this.type_,
    priority: priority ?? this.priority,
    data: data ?? this.data,
    extra: extra ?? this.extra,
  );
}

/// Components of a URI record.
class DnsRecordPatchData {
  const DnsRecordPatchData({
    this.target,
    this.weight,
    this.extra = const <String, Object?>{},
  });

  factory DnsRecordPatchData.fromJson(Map<String, Object?> json) =>
      DnsRecordPatchData(
        target: asString(json['target']),
        weight: asNum(json['weight']),
        extra: extraOf(json, _knownKeys),
      );

  /// The record content.
  final String? target;

  /// The record weight.
  final num? weight;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'target', 'weight'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (target != null) 'target': target!,
    if (weight != null) 'weight': weight!,
  };

  DnsRecordPatchData copyWith({
    String? target,
    num? weight,
    Map<String, Object?>? extra,
  }) => DnsRecordPatchData(
    target: target ?? this.target,
    weight: weight ?? this.weight,
    extra: extra ?? this.extra,
  );
}

class DnsRecordPost {
  const DnsRecordPost({
    this.comment,
    this.name,
    this.proxied,
    this.settings,
    this.tags,
    this.ttl,
    this.content,
    this.privateRouting,
    this.type_,
    this.priority,
    this.data,
    this.extra = const <String, Object?>{},
  });

  factory DnsRecordPost.fromJson(Map<String, Object?> json) => DnsRecordPost(
    comment: asString(json['comment']),
    name: asString(json['name']),
    proxied: asBool(json['proxied']),
    settings: asModel(json['settings'], Settings.fromJson),
    tags: asPrimitiveList<String>(json['tags'], asString),
    ttl: asNum(json['ttl']),
    content: asString(json['content']),
    privateRouting: asBool(json['private_routing']),
    type_: asString(json['type']),
    priority: asNum(json['priority']),
    data: asModel(json['data'], DnsRecordPostData.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// Comments or notes about the DNS record. This field has no effect on DNS
  /// responses.
  final String? comment;

  /// Complete DNS record name, including the zone name, in Punycode.
  final String? name;

  /// Whether the record is receiving the performance and security benefits of
  /// Cloudflare.
  final bool? proxied;

  /// Settings for the DNS record.
  final Settings? settings;

  /// Custom tags for the DNS record. This field has no effect on DNS responses.
  final List<String>? tags;

  /// Time To Live (TTL) of the DNS record in seconds. Setting to 1 means
  /// 'automatic'. Value must be between 60 and 86400, with the minimum reduced to
  /// 30 for Enterprise zones.
  final num? ttl;

  /// Formatted URI content. See 'data' to set URI properties.
  final String? content;

  /// Enables private network routing to the origin.
  final bool? privateRouting;

  /// Record type. Allowed values: `URI`.
  final String? type_;

  /// Required for MX and URI records; ignored for other record types (but may
  /// still be returned by the API). Records with lower priorities are preferred.
  /// This field is to be deprecated in favor of the priority field within the
  /// data map.
  final num? priority;

  /// Components of a URI record.
  final DnsRecordPostData? data;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'comment',
    'name',
    'proxied',
    'settings',
    'tags',
    'ttl',
    'content',
    'private_routing',
    'type',
    'priority',
    'data',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (comment != null) 'comment': comment!,
    if (name != null) 'name': name!,
    if (proxied != null) 'proxied': proxied!,
    if (settings != null) 'settings': settings!.toJson(),
    if (tags != null) 'tags': tags!,
    if (ttl != null) 'ttl': ttl!,
    if (content != null) 'content': content!,
    if (privateRouting != null) 'private_routing': privateRouting!,
    if (type_ != null) 'type': type_!,
    if (priority != null) 'priority': priority!,
    if (data != null) 'data': data!.toJson(),
  };

  DnsRecordPost copyWith({
    String? comment,
    String? name,
    bool? proxied,
    Settings? settings,
    List<String>? tags,
    num? ttl,
    String? content,
    bool? privateRouting,
    String? type_,
    num? priority,
    DnsRecordPostData? data,
    Map<String, Object?>? extra,
  }) => DnsRecordPost(
    comment: comment ?? this.comment,
    name: name ?? this.name,
    proxied: proxied ?? this.proxied,
    settings: settings ?? this.settings,
    tags: tags ?? this.tags,
    ttl: ttl ?? this.ttl,
    content: content ?? this.content,
    privateRouting: privateRouting ?? this.privateRouting,
    type_: type_ ?? this.type_,
    priority: priority ?? this.priority,
    data: data ?? this.data,
    extra: extra ?? this.extra,
  );
}

/// Components of a URI record.
class DnsRecordPostData {
  const DnsRecordPostData({
    this.target,
    this.weight,
    this.extra = const <String, Object?>{},
  });

  factory DnsRecordPostData.fromJson(Map<String, Object?> json) =>
      DnsRecordPostData(
        target: asString(json['target']),
        weight: asNum(json['weight']),
        extra: extraOf(json, _knownKeys),
      );

  /// The record content.
  final String? target;

  /// The record weight.
  final num? weight;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'target', 'weight'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (target != null) 'target': target!,
    if (weight != null) 'weight': weight!,
  };

  DnsRecordPostData copyWith({
    String? target,
    num? weight,
    Map<String, Object?>? extra,
  }) => DnsRecordPostData(
    target: target ?? this.target,
    weight: weight ?? this.weight,
    extra: extra ?? this.extra,
  );
}

class DnsRecordResponse {
  const DnsRecordResponse({
    this.comment,
    this.name,
    this.proxied,
    this.settings,
    this.tags,
    this.ttl,
    this.content,
    this.privateRouting,
    this.type_,
    this.priority,
    this.data,
    this.commentModifiedOn,
    this.createdOn,
    this.id,
    this.meta,
    this.modifiedOn,
    this.proxiable,
    this.tagsModifiedOn,
    this.extra = const <String, Object?>{},
  });

  factory DnsRecordResponse.fromJson(Map<String, Object?> json) =>
      DnsRecordResponse(
        comment: asString(json['comment']),
        name: asString(json['name']),
        proxied: asBool(json['proxied']),
        settings: asModel(json['settings'], Settings.fromJson),
        tags: asPrimitiveList<String>(json['tags'], asString),
        ttl: asNum(json['ttl']),
        content: asString(json['content']),
        privateRouting: asBool(json['private_routing']),
        type_: asString(json['type']),
        priority: asNum(json['priority']),
        data: asModel(json['data'], DnsRecordResponseData.fromJson),
        commentModifiedOn: asString(json['comment_modified_on']),
        createdOn: asString(json['created_on']),
        id: asString(json['id']),
        meta: asModel(json['meta'], DnsRecordResponseMeta.fromJson),
        modifiedOn: asString(json['modified_on']),
        proxiable: asBool(json['proxiable']),
        tagsModifiedOn: asString(json['tags_modified_on']),
        extra: extraOf(json, _knownKeys),
      );

  /// Comments or notes about the DNS record. This field has no effect on DNS
  /// responses.
  final String? comment;

  /// Complete DNS record name, including the zone name, in Punycode.
  final String? name;

  /// Whether the record is receiving the performance and security benefits of
  /// Cloudflare.
  final bool? proxied;

  /// Settings for the DNS record.
  final Settings? settings;

  /// Custom tags for the DNS record. This field has no effect on DNS responses.
  final List<String>? tags;

  /// Time To Live (TTL) of the DNS record in seconds. Setting to 1 means
  /// 'automatic'. Value must be between 60 and 86400, with the minimum reduced to
  /// 30 for Enterprise zones.
  final num? ttl;

  /// Formatted URI content. See 'data' to set URI properties.
  final String? content;

  /// Enables private network routing to the origin.
  final bool? privateRouting;

  /// Record type. Allowed values: `URI`.
  final String? type_;

  /// Required for MX and URI records; ignored for other record types (but may
  /// still be returned by the API). Records with lower priorities are preferred.
  /// This field is to be deprecated in favor of the priority field within the
  /// data map.
  final num? priority;

  /// Components of a URI record.
  final DnsRecordResponseData? data;

  /// When the record comment was last modified. Omitted if there is no comment.
  final String? commentModifiedOn;

  /// When the record was created.
  final String? createdOn;

  /// Identifier.
  final String? id;

  /// Extra Cloudflare-specific metadata about the record.
  final DnsRecordResponseMeta? meta;

  /// When the record was last modified.
  final String? modifiedOn;

  /// Whether the record can be proxied by Cloudflare or not.
  final bool? proxiable;

  /// When the record tags were last modified. Omitted if there are no tags.
  final String? tagsModifiedOn;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'comment',
    'name',
    'proxied',
    'settings',
    'tags',
    'ttl',
    'content',
    'private_routing',
    'type',
    'priority',
    'data',
    'comment_modified_on',
    'created_on',
    'id',
    'meta',
    'modified_on',
    'proxiable',
    'tags_modified_on',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (comment != null) 'comment': comment!,
    if (name != null) 'name': name!,
    if (proxied != null) 'proxied': proxied!,
    if (settings != null) 'settings': settings!.toJson(),
    if (tags != null) 'tags': tags!,
    if (ttl != null) 'ttl': ttl!,
    if (content != null) 'content': content!,
    if (privateRouting != null) 'private_routing': privateRouting!,
    if (type_ != null) 'type': type_!,
    if (priority != null) 'priority': priority!,
    if (data != null) 'data': data!.toJson(),
    if (commentModifiedOn != null) 'comment_modified_on': commentModifiedOn!,
    if (createdOn != null) 'created_on': createdOn!,
    if (id != null) 'id': id!,
    if (meta != null) 'meta': meta!.toJson(),
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (proxiable != null) 'proxiable': proxiable!,
    if (tagsModifiedOn != null) 'tags_modified_on': tagsModifiedOn!,
  };

  DnsRecordResponse copyWith({
    String? comment,
    String? name,
    bool? proxied,
    Settings? settings,
    List<String>? tags,
    num? ttl,
    String? content,
    bool? privateRouting,
    String? type_,
    num? priority,
    DnsRecordResponseData? data,
    String? commentModifiedOn,
    String? createdOn,
    String? id,
    DnsRecordResponseMeta? meta,
    String? modifiedOn,
    bool? proxiable,
    String? tagsModifiedOn,
    Map<String, Object?>? extra,
  }) => DnsRecordResponse(
    comment: comment ?? this.comment,
    name: name ?? this.name,
    proxied: proxied ?? this.proxied,
    settings: settings ?? this.settings,
    tags: tags ?? this.tags,
    ttl: ttl ?? this.ttl,
    content: content ?? this.content,
    privateRouting: privateRouting ?? this.privateRouting,
    type_: type_ ?? this.type_,
    priority: priority ?? this.priority,
    data: data ?? this.data,
    commentModifiedOn: commentModifiedOn ?? this.commentModifiedOn,
    createdOn: createdOn ?? this.createdOn,
    id: id ?? this.id,
    meta: meta ?? this.meta,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    proxiable: proxiable ?? this.proxiable,
    tagsModifiedOn: tagsModifiedOn ?? this.tagsModifiedOn,
    extra: extra ?? this.extra,
  );
}

/// Components of a URI record.
class DnsRecordResponseData {
  const DnsRecordResponseData({
    this.target,
    this.weight,
    this.extra = const <String, Object?>{},
  });

  factory DnsRecordResponseData.fromJson(Map<String, Object?> json) =>
      DnsRecordResponseData(
        target: asString(json['target']),
        weight: asNum(json['weight']),
        extra: extraOf(json, _knownKeys),
      );

  /// The record content.
  final String? target;

  /// The record weight.
  final num? weight;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'target', 'weight'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (target != null) 'target': target!,
    if (weight != null) 'weight': weight!,
  };

  DnsRecordResponseData copyWith({
    String? target,
    num? weight,
    Map<String, Object?>? extra,
  }) => DnsRecordResponseData(
    target: target ?? this.target,
    weight: weight ?? this.weight,
    extra: extra ?? this.extra,
  );
}

/// Extra Cloudflare-specific metadata about the record.
class DnsRecordResponseMeta {
  const DnsRecordResponseMeta({
    this.deadGlue,
    this.isGlue,
    this.shadowedBy,
    this.shadowedRecordsCount,
    this.extra = const <String, Object?>{},
  });

  factory DnsRecordResponseMeta.fromJson(Map<String, Object?> json) =>
      DnsRecordResponseMeta(
        deadGlue: asBool(json['dead_glue']),
        isGlue: asBool(json['is_glue']),
        shadowedBy: asPrimitiveList<String>(json['shadowed_by'], asString),
        shadowedRecordsCount: asInt(json['shadowed_records_count']),
        extra: extraOf(json, _knownKeys),
      );

  /// Whether this glue record is not served because a shallower NS delegation
  /// takes precedence over the deeper delegation that needs it. Present only when
  /// true; reachable glue carries only `is_glue`. See [Unreachable glue
  /// records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records#unreachable-glue-records).
  final bool? deadGlue;

  /// Whether this A or AAAA record is glue for a subdomain NS delegation. See
  /// [Glue
  /// records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records#glue-records).
  final bool? isGlue;

  /// IDs of the NS records that shadow this record. See [Shadowed
  /// records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final List<String>? shadowedBy;

  /// Number of records shadowed by this NS delegation. See [Shadowed
  /// records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final int? shadowedRecordsCount;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'dead_glue',
    'is_glue',
    'shadowed_by',
    'shadowed_records_count',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (deadGlue != null) 'dead_glue': deadGlue!,
    if (isGlue != null) 'is_glue': isGlue!,
    if (shadowedBy != null) 'shadowed_by': shadowedBy!,
    if (shadowedRecordsCount != null)
      'shadowed_records_count': shadowedRecordsCount!,
  };

  DnsRecordResponseMeta copyWith({
    bool? deadGlue,
    bool? isGlue,
    List<String>? shadowedBy,
    int? shadowedRecordsCount,
    Map<String, Object?>? extra,
  }) => DnsRecordResponseMeta(
    deadGlue: deadGlue ?? this.deadGlue,
    isGlue: isGlue ?? this.isGlue,
    shadowedBy: shadowedBy ?? this.shadowedBy,
    shadowedRecordsCount: shadowedRecordsCount ?? this.shadowedRecordsCount,
    extra: extra ?? this.extra,
  );
}

class DnsRecordsForAZoneImportDnsRecordsResult {
  const DnsRecordsForAZoneImportDnsRecordsResult({
    this.recsAdded,
    this.totalRecordsParsed,
    this.extra = const <String, Object?>{},
  });

  factory DnsRecordsForAZoneImportDnsRecordsResult.fromJson(
    Map<String, Object?> json,
  ) => DnsRecordsForAZoneImportDnsRecordsResult(
    recsAdded: asNum(json['recs_added']),
    totalRecordsParsed: asNum(json['total_records_parsed']),
    extra: extraOf(json, _knownKeys),
  );

  /// Number of DNS records added.
  final num? recsAdded;

  /// Total number of DNS records parsed.
  final num? totalRecordsParsed;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'recs_added', 'total_records_parsed'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (recsAdded != null) 'recs_added': recsAdded!,
    if (totalRecordsParsed != null) 'total_records_parsed': totalRecordsParsed!,
  };

  DnsRecordsForAZoneImportDnsRecordsResult copyWith({
    num? recsAdded,
    num? totalRecordsParsed,
    Map<String, Object?>? extra,
  }) => DnsRecordsForAZoneImportDnsRecordsResult(
    recsAdded: recsAdded ?? this.recsAdded,
    totalRecordsParsed: totalRecordsParsed ?? this.totalRecordsParsed,
    extra: extra ?? this.extra,
  );
}

class DnsResolverSettingsV4 {
  const DnsResolverSettingsV4({
    this.ip,
    this.port,
    this.routeThroughPrivateNetwork,
    this.vnetId,
    this.extra = const <String, Object?>{},
  });

  factory DnsResolverSettingsV4.fromJson(Map<String, Object?> json) =>
      DnsResolverSettingsV4(
        ip: asString(json['ip']),
        port: asInt(json['port']),
        routeThroughPrivateNetwork: asBool(
          json['route_through_private_network'],
        ),
        vnetId: asString(json['vnet_id']),
        extra: extraOf(json, _knownKeys),
      );

  /// Specify the IPv4 address of the upstream resolver.
  final String? ip;

  /// Specify a port number to use for the upstream resolver. Defaults to 53 if
  /// unspecified.
  final int? port;

  /// Indicate whether to connect to this resolver over a private network. Must
  /// set when vnet_id set.
  final bool? routeThroughPrivateNetwork;

  /// Specify an optional virtual network for this resolver. Uses default virtual
  /// network id if omitted.
  final String? vnetId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'ip',
    'port',
    'route_through_private_network',
    'vnet_id',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (ip != null) 'ip': ip!,
    if (port != null) 'port': port!,
    if (routeThroughPrivateNetwork != null)
      'route_through_private_network': routeThroughPrivateNetwork!,
    if (vnetId != null) 'vnet_id': vnetId!,
  };

  DnsResolverSettingsV4 copyWith({
    String? ip,
    int? port,
    bool? routeThroughPrivateNetwork,
    String? vnetId,
    Map<String, Object?>? extra,
  }) => DnsResolverSettingsV4(
    ip: ip ?? this.ip,
    port: port ?? this.port,
    routeThroughPrivateNetwork:
        routeThroughPrivateNetwork ?? this.routeThroughPrivateNetwork,
    vnetId: vnetId ?? this.vnetId,
    extra: extra ?? this.extra,
  );
}

class DnsResolverSettingsV6 {
  const DnsResolverSettingsV6({
    this.ip,
    this.port,
    this.routeThroughPrivateNetwork,
    this.vnetId,
    this.extra = const <String, Object?>{},
  });

  factory DnsResolverSettingsV6.fromJson(Map<String, Object?> json) =>
      DnsResolverSettingsV6(
        ip: asString(json['ip']),
        port: asInt(json['port']),
        routeThroughPrivateNetwork: asBool(
          json['route_through_private_network'],
        ),
        vnetId: asString(json['vnet_id']),
        extra: extraOf(json, _knownKeys),
      );

  /// Specify the IPv6 address of the upstream resolver.
  final String? ip;

  /// Specify a port number to use for the upstream resolver. Defaults to 53 if
  /// unspecified.
  final int? port;

  /// Indicate whether to connect to this resolver over a private network. Must
  /// set when vnet_id set.
  final bool? routeThroughPrivateNetwork;

  /// Specify an optional virtual network for this resolver. Uses default virtual
  /// network id if omitted.
  final String? vnetId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'ip',
    'port',
    'route_through_private_network',
    'vnet_id',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (ip != null) 'ip': ip!,
    if (port != null) 'port': port!,
    if (routeThroughPrivateNetwork != null)
      'route_through_private_network': routeThroughPrivateNetwork!,
    if (vnetId != null) 'vnet_id': vnetId!,
  };

  DnsResolverSettingsV6 copyWith({
    String? ip,
    int? port,
    bool? routeThroughPrivateNetwork,
    String? vnetId,
    Map<String, Object?>? extra,
  }) => DnsResolverSettingsV6(
    ip: ip ?? this.ip,
    port: port ?? this.port,
    routeThroughPrivateNetwork:
        routeThroughPrivateNetwork ?? this.routeThroughPrivateNetwork,
    vnetId: vnetId ?? this.vnetId,
    extra: extra ?? this.extra,
  );
}

class Dnssec {
  const Dnssec({
    this.algorithm,
    this.digest,
    this.digestAlgorithm,
    this.digestType,
    this.dnssecMultiSigner,
    this.dnssecPresigned,
    this.dnssecUseNsec3,
    this.ds,
    this.flags,
    this.keyTag,
    this.keyType,
    this.modifiedOn,
    this.publicKey,
    this.status,
    this.extra = const <String, Object?>{},
  });

  factory Dnssec.fromJson(Map<String, Object?> json) => Dnssec(
    algorithm: asString(json['algorithm']),
    digest: asString(json['digest']),
    digestAlgorithm: asString(json['digest_algorithm']),
    digestType: asString(json['digest_type']),
    dnssecMultiSigner: asBool(json['dnssec_multi_signer']),
    dnssecPresigned: asBool(json['dnssec_presigned']),
    dnssecUseNsec3: asBool(json['dnssec_use_nsec3']),
    ds: asString(json['ds']),
    flags: asNum(json['flags']),
    keyTag: asNum(json['key_tag']),
    keyType: asString(json['key_type']),
    modifiedOn: asString(json['modified_on']),
    publicKey: asString(json['public_key']),
    status: json['status'],
    extra: extraOf(json, _knownKeys),
  );

  /// Algorithm key code.
  final String? algorithm;

  /// Digest hash.
  final String? digest;

  /// Type of digest algorithm.
  final String? digestAlgorithm;

  /// Coded type for digest algorithm.
  final String? digestType;

  /// If true, multi-signer DNSSEC is enabled on the zone, allowing multiple
  /// providers to serve a DNSSEC-signed zone at the same time. This is required
  /// for DNSKEY records (except those automatically generated by Cloudflare) to
  /// be added to the zone. See [Multi-signer
  /// DNSSEC](https://developers.cloudflare.com/dns/dnssec/multi-signer-dnssec/)
  /// for details.
  final bool? dnssecMultiSigner;

  /// If true, allows Cloudflare to transfer in a DNSSEC-signed zone including
  /// signatures from an external provider, without requiring Cloudflare to sign
  /// any records on the fly. Note that this feature has some limitations. See
  /// [Cloudflare as
  /// Secondary](https://developers.cloudflare.com/dns/zone-setups/zone-transfers/cloudflare-as-secondary/setup/#dnssec)
  /// for details.
  final bool? dnssecPresigned;

  /// If true, enables the use of NSEC3 together with DNSSEC on the zone. Combined
  /// with setting dnssec_presigned to true, this enables the use of NSEC3 records
  /// when transferring in from an external provider. If dnssec_presigned is
  /// instead set to false (default), NSEC3 records will be generated and signed
  /// at request time. See [DNSSEC with
  /// NSEC3](https://developers.cloudflare.com/dns/dnssec/enable-nsec3/) for
  /// details.
  final bool? dnssecUseNsec3;

  /// Full DS record.
  final String? ds;

  /// Flag for DNSSEC record.
  final num? flags;

  /// Code for key tag.
  final num? keyTag;

  /// Algorithm key type.
  final String? keyType;

  /// When DNSSEC was last modified.
  final String? modifiedOn;

  /// Public key for DS record.
  final String? publicKey;

  /// Status of DNSSEC, based on user-desired state and presence of necessary
  /// records. Allowed values: `active`, `pending`, `disabled`,
  /// `pending-disabled`, `error`.
  final Object? status;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'algorithm',
    'digest',
    'digest_algorithm',
    'digest_type',
    'dnssec_multi_signer',
    'dnssec_presigned',
    'dnssec_use_nsec3',
    'ds',
    'flags',
    'key_tag',
    'key_type',
    'modified_on',
    'public_key',
    'status',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (algorithm != null) 'algorithm': algorithm!,
    if (digest != null) 'digest': digest!,
    if (digestAlgorithm != null) 'digest_algorithm': digestAlgorithm!,
    if (digestType != null) 'digest_type': digestType!,
    if (dnssecMultiSigner != null) 'dnssec_multi_signer': dnssecMultiSigner!,
    if (dnssecPresigned != null) 'dnssec_presigned': dnssecPresigned!,
    if (dnssecUseNsec3 != null) 'dnssec_use_nsec3': dnssecUseNsec3!,
    if (ds != null) 'ds': ds!,
    if (flags != null) 'flags': flags!,
    if (keyTag != null) 'key_tag': keyTag!,
    if (keyType != null) 'key_type': keyType!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (publicKey != null) 'public_key': publicKey!,
    if (status != null) 'status': status!,
  };

  Dnssec copyWith({
    String? algorithm,
    String? digest,
    String? digestAlgorithm,
    String? digestType,
    bool? dnssecMultiSigner,
    bool? dnssecPresigned,
    bool? dnssecUseNsec3,
    String? ds,
    num? flags,
    num? keyTag,
    String? keyType,
    String? modifiedOn,
    String? publicKey,
    Object? status,
    Map<String, Object?>? extra,
  }) => Dnssec(
    algorithm: algorithm ?? this.algorithm,
    digest: digest ?? this.digest,
    digestAlgorithm: digestAlgorithm ?? this.digestAlgorithm,
    digestType: digestType ?? this.digestType,
    dnssecMultiSigner: dnssecMultiSigner ?? this.dnssecMultiSigner,
    dnssecPresigned: dnssecPresigned ?? this.dnssecPresigned,
    dnssecUseNsec3: dnssecUseNsec3 ?? this.dnssecUseNsec3,
    ds: ds ?? this.ds,
    flags: flags ?? this.flags,
    keyTag: keyTag ?? this.keyTag,
    keyType: keyType ?? this.keyType,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    publicKey: publicKey ?? this.publicKey,
    status: status ?? this.status,
    extra: extra ?? this.extra,
  );
}

class DnssecEditDnssecStatusBody {
  const DnssecEditDnssecStatusBody({
    this.dnssecMultiSigner,
    this.dnssecPresigned,
    this.dnssecUseNsec3,
    this.status,
    this.extra = const <String, Object?>{},
  });

  factory DnssecEditDnssecStatusBody.fromJson(Map<String, Object?> json) =>
      DnssecEditDnssecStatusBody(
        dnssecMultiSigner: asBool(json['dnssec_multi_signer']),
        dnssecPresigned: asBool(json['dnssec_presigned']),
        dnssecUseNsec3: asBool(json['dnssec_use_nsec3']),
        status: asString(json['status']),
        extra: extraOf(json, _knownKeys),
      );

  /// If true, multi-signer DNSSEC is enabled on the zone, allowing multiple
  /// providers to serve a DNSSEC-signed zone at the same time. This is required
  /// for DNSKEY records (except those automatically generated by Cloudflare) to
  /// be added to the zone. See [Multi-signer
  /// DNSSEC](https://developers.cloudflare.com/dns/dnssec/multi-signer-dnssec/)
  /// for details.
  final bool? dnssecMultiSigner;

  /// If true, allows Cloudflare to transfer in a DNSSEC-signed zone including
  /// signatures from an external provider, without requiring Cloudflare to sign
  /// any records on the fly. Note that this feature has some limitations. See
  /// [Cloudflare as
  /// Secondary](https://developers.cloudflare.com/dns/zone-setups/zone-transfers/cloudflare-as-secondary/setup/#dnssec)
  /// for details.
  final bool? dnssecPresigned;

  /// If true, enables the use of NSEC3 together with DNSSEC on the zone. Combined
  /// with setting dnssec_presigned to true, this enables the use of NSEC3 records
  /// when transferring in from an external provider. If dnssec_presigned is
  /// instead set to false (default), NSEC3 records will be generated and signed
  /// at request time. See [DNSSEC with
  /// NSEC3](https://developers.cloudflare.com/dns/dnssec/enable-nsec3/) for
  /// details.
  final bool? dnssecUseNsec3;

  /// Status of DNSSEC, based on user-desired state and presence of necessary
  /// records. Allowed values: `active`, `disabled`.
  final String? status;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'dnssec_multi_signer',
    'dnssec_presigned',
    'dnssec_use_nsec3',
    'status',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (dnssecMultiSigner != null) 'dnssec_multi_signer': dnssecMultiSigner!,
    if (dnssecPresigned != null) 'dnssec_presigned': dnssecPresigned!,
    if (dnssecUseNsec3 != null) 'dnssec_use_nsec3': dnssecUseNsec3!,
    if (status != null) 'status': status!,
  };

  DnssecEditDnssecStatusBody copyWith({
    bool? dnssecMultiSigner,
    bool? dnssecPresigned,
    bool? dnssecUseNsec3,
    String? status,
    Map<String, Object?>? extra,
  }) => DnssecEditDnssecStatusBody(
    dnssecMultiSigner: dnssecMultiSigner ?? this.dnssecMultiSigner,
    dnssecPresigned: dnssecPresigned ?? this.dnssecPresigned,
    dnssecUseNsec3: dnssecUseNsec3 ?? this.dnssecUseNsec3,
    status: status ?? this.status,
    extra: extra ?? this.extra,
  );
}

/// Defines the expiration time stamp and default duration of a DNS policy.
/// Takes precedence over the policy's `schedule` configuration, if any. This
/// does not apply to HTTP or network policies. Settable only for `dns` rules.
class Expiration {
  const Expiration({
    this.duration,
    this.expired,
    this.expiresAt,
    this.extra = const <String, Object?>{},
  });

  factory Expiration.fromJson(Map<String, Object?> json) => Expiration(
    duration: asInt(json['duration']),
    expired: asBool(json['expired']),
    expiresAt: json['expires_at'],
    extra: extraOf(json, _knownKeys),
  );

  /// Defines the default duration a policy active in minutes. Must set in order
  /// to use the `reset_expiration` endpoint on this rule.
  final int? duration;

  /// Indicates whether the policy is expired.
  final bool? expired;
  final Object? expiresAt;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'duration', 'expired', 'expires_at'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (duration != null) 'duration': duration!,
    if (expired != null) 'expired': expired!,
    if (expiresAt != null) 'expires_at': expiresAt!,
  };

  Expiration copyWith({
    int? duration,
    bool? expired,
    Object? expiresAt,
    Map<String, Object?>? extra,
  }) => Expiration(
    duration: duration ?? this.duration,
    expired: expired ?? this.expired,
    expiresAt: expiresAt ?? this.expiresAt,
    extra: extra ?? this.extra,
  );
}

/// A non-blocking reconciliation info entry. Emitted for stale tombstones (a
/// no-op on this deploy) and for tombstones applied with the source class still
/// in code (the supported zero-downtime rollout pattern).
class ExportsReconciliationInfo {
  const ExportsReconciliationInfo({
    this.class_,
    this.message,
    this.namespaceId,
    this.referencingScripts,
    this.scenario,
    this.extra = const <String, Object?>{},
  });

  factory ExportsReconciliationInfo.fromJson(Map<String, Object?> json) =>
      ExportsReconciliationInfo(
        class_: asString(json['class']),
        message: asString(json['message']),
        namespaceId: asString(json['namespace_id']),
        referencingScripts: asPrimitiveList<String>(
          json['referencing_scripts'],
          asString,
        ),
        scenario: asString(json['scenario']),
        extra: extraOf(json, _knownKeys),
      );

  /// The class name the info entry is about.
  final String? class_;

  /// Human-readable explanation.
  final String? message;

  /// The provisioned namespace the entry relates to, when applicable.
  final String? namespaceId;

  /// Other Workers in the account that still bind to the affected class.
  /// Advisory: while non-empty the tombstone is not yet safe to remove — redeploy
  /// these Workers with bindings re-pointed first.
  final List<String>? referencingScripts;

  /// Stable, machine-readable tag identifying which reconciliation scenario
  /// produced an error, warning, or info entry. Clients may branch on this value
  /// instead of parsing `message`. Allowed values: `code_class_not_in_exports`,
  /// `provisioned_class_missing_from_config`, `config_export_not_in_code`,
  /// `config_references_nonexistent_class`, `orphaned_provisioned_namespace`,
  /// `storage_type_mismatch`, `free_tier_requires_sqlite`, `invalid_export`,
  /// `tombstone_delete_class_still_in_code`,
  /// `tombstone_delete_blocked_by_external_bindings`,
  /// `tombstone_renamed_to_occupied`, `transferred_pending_not_found`,
  /// `transferred_target_missing`, `transferred_target_mismatch`,
  /// `phase_one_transfer_source_missing`,
  /// `phase_one_transfer_source_namespace_missing`,
  /// `phase_one_transfer_target_class_provisioned`,
  /// `phase_one_transfer_after_commit_mismatch`, `phase_one_transfer_duplicate`,
  /// `phase_one_transfer_target_in_dispatch_namespace`,
  /// `phase_one_transfer_source_in_dispatch_namespace`,
  /// `transferred_source_in_dispatch_namespace`,
  /// `transferred_target_in_dispatch_namespace`,
  /// `container_undeclared_reference`, `container_class_not_durable_object`,
  /// `container_wiring_inconsistent`, `container_multiple_durable_objects`,
  /// `transfer_container_parity_mismatch`,
  /// `transfer_container_parity_mismatch_on_commit`,
  /// `tombstone_class_still_in_code`, `stale_tombstone`,
  /// `transfer_receive_already_applied`, `transfer_receive_cleanup_complete`.
  final String? scenario;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'class',
    'message',
    'namespace_id',
    'referencing_scripts',
    'scenario',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (class_ != null) 'class': class_!,
    if (message != null) 'message': message!,
    if (namespaceId != null) 'namespace_id': namespaceId!,
    if (referencingScripts != null) 'referencing_scripts': referencingScripts!,
    if (scenario != null) 'scenario': scenario!,
  };

  ExportsReconciliationInfo copyWith({
    String? class_,
    String? message,
    String? namespaceId,
    List<String>? referencingScripts,
    String? scenario,
    Map<String, Object?>? extra,
  }) => ExportsReconciliationInfo(
    class_: class_ ?? this.class_,
    message: message ?? this.message,
    namespaceId: namespaceId ?? this.namespaceId,
    referencingScripts: referencingScripts ?? this.referencingScripts,
    scenario: scenario ?? this.scenario,
    extra: extra ?? this.extra,
  );
}

/// A single applied `renamed` tombstone.
class ExportsReconciliationRename {
  const ExportsReconciliationRename({
    this.from,
    this.to,
    this.extra = const <String, Object?>{},
  });

  factory ExportsReconciliationRename.fromJson(Map<String, Object?> json) =>
      ExportsReconciliationRename(
        from: asString(json['from']),
        to: asString(json['to']),
        extra: extraOf(json, _knownKeys),
      );

  /// The original (source) class name.
  final String? from;

  /// The new class name (`renamed_to`).
  final String? to;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'from', 'to'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (from != null) 'from': from!,
    if (to != null) 'to': to!,
  };

  ExportsReconciliationRename copyWith({
    String? from,
    String? to,
    Map<String, Object?>? extra,
  }) => ExportsReconciliationRename(
    from: from ?? this.from,
    to: to ?? this.to,
    extra: extra ?? this.extra,
  );
}

/// Summary of what the declarative exports reconciliation did on this upload.
/// Present only on uploads that included an `exports` block. Reconciliation
/// acts on Durable Object entries; `type: worker` entries in the same map do
/// not participate. Every array is always present (possibly empty) so clients
/// can iterate unconditionally. Clients should surface `warnings` prominently,
/// render `info` at lower visibility, and use `removable_entries` as the "safe
/// to delete from your config" hint.
class ExportsReconciliationResult {
  const ExportsReconciliationResult({
    this.created,
    this.deleted,
    this.info,
    this.removableEntries,
    this.renamed,
    this.transferPending,
    this.transferred,
    this.updated,
    this.warnings,
    this.extra = const <String, Object?>{},
  });

  factory ExportsReconciliationResult.fromJson(Map<String, Object?> json) =>
      ExportsReconciliationResult(
        created: asPrimitiveList<String>(json['created'], asString),
        deleted: asPrimitiveList<String>(json['deleted'], asString),
        info: asModelList(json['info'], ExportsReconciliationInfo.fromJson),
        removableEntries: asPrimitiveList<String>(
          json['removable_entries'],
          asString,
        ),
        renamed: asModelList(
          json['renamed'],
          ExportsReconciliationRename.fromJson,
        ),
        transferPending: asModelList(
          json['transfer_pending'],
          ExportsReconciliationTransferPending.fromJson,
        ),
        transferred: asModelList(
          json['transferred'],
          ExportsReconciliationTransfer.fromJson,
        ),
        updated: asPrimitiveList<String>(json['updated'], asString),
        warnings: asModelList(
          json['warnings'],
          ExportsReconciliationWarning.fromJson,
        ),
        extra: extraOf(json, _knownKeys),
      );

  /// Class names for which a new namespace was provisioned.
  final List<String>? created;

  /// Class names whose namespace was deleted by a `deleted` tombstone.
  final List<String>? deleted;

  /// Non-blocking info entries (stale tombstones, tombstone applied with class
  /// still in code). See `exports_reconciliation_info`.
  final List<ExportsReconciliationInfo>? info;

  /// Source class names whose tombstone entry is now stale and safe to delete
  /// from `exports` (no remaining referencing scripts).
  final List<String>? removableEntries;

  /// Applied `renamed` tombstones.
  final List<ExportsReconciliationRename>? renamed;

  /// Phase-1 transfer hints recorded on the target side.
  final List<ExportsReconciliationTransferPending>? transferPending;

  /// Committed `transferred` tombstones (phase-2).
  final List<ExportsReconciliationTransfer>? transferred;

  /// Class names whose provisioned namespace was mutated in place.
  final List<String>? updated;

  /// Non-blocking warnings. See `exports_reconciliation_warning`.
  final List<ExportsReconciliationWarning>? warnings;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'created',
    'deleted',
    'info',
    'removable_entries',
    'renamed',
    'transfer_pending',
    'transferred',
    'updated',
    'warnings',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (created != null) 'created': created!,
    if (deleted != null) 'deleted': deleted!,
    if (info != null) 'info': info!.map((e) => e.toJson()).toList(),
    if (removableEntries != null) 'removable_entries': removableEntries!,
    if (renamed != null) 'renamed': renamed!.map((e) => e.toJson()).toList(),
    if (transferPending != null)
      'transfer_pending': transferPending!.map((e) => e.toJson()).toList(),
    if (transferred != null)
      'transferred': transferred!.map((e) => e.toJson()).toList(),
    if (updated != null) 'updated': updated!,
    if (warnings != null) 'warnings': warnings!.map((e) => e.toJson()).toList(),
  };

  ExportsReconciliationResult copyWith({
    List<String>? created,
    List<String>? deleted,
    List<ExportsReconciliationInfo>? info,
    List<String>? removableEntries,
    List<ExportsReconciliationRename>? renamed,
    List<ExportsReconciliationTransferPending>? transferPending,
    List<ExportsReconciliationTransfer>? transferred,
    List<String>? updated,
    List<ExportsReconciliationWarning>? warnings,
    Map<String, Object?>? extra,
  }) => ExportsReconciliationResult(
    created: created ?? this.created,
    deleted: deleted ?? this.deleted,
    info: info ?? this.info,
    removableEntries: removableEntries ?? this.removableEntries,
    renamed: renamed ?? this.renamed,
    transferPending: transferPending ?? this.transferPending,
    transferred: transferred ?? this.transferred,
    updated: updated ?? this.updated,
    warnings: warnings ?? this.warnings,
    extra: extra ?? this.extra,
  );
}

/// A single committed `transferred` tombstone (phase-2 commit).
class ExportsReconciliationTransfer {
  const ExportsReconciliationTransfer({
    this.class_,
    this.phase,
    this.to,
    this.extra = const <String, Object?>{},
  });

  factory ExportsReconciliationTransfer.fromJson(Map<String, Object?> json) =>
      ExportsReconciliationTransfer(
        class_: asString(json['class']),
        phase: asString(json['phase']),
        to: asString(json['to']),
        extra: extraOf(json, _knownKeys),
      );

  /// The source class name that was transferred.
  final String? class_;

  /// The transfer phase. Currently always `committed`. Allowed values:
  /// `committed`.
  final String? phase;

  /// The destination script that now owns the namespace.
  final String? to;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'class', 'phase', 'to'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (class_ != null) 'class': class_!,
    if (phase != null) 'phase': phase!,
    if (to != null) 'to': to!,
  };

  ExportsReconciliationTransfer copyWith({
    String? class_,
    String? phase,
    String? to,
    Map<String, Object?>? extra,
  }) => ExportsReconciliationTransfer(
    class_: class_ ?? this.class_,
    phase: phase ?? this.phase,
    to: to ?? this.to,
    extra: extra ?? this.extra,
  );
}

/// A single phase-1 transfer hint recorded on the target side (a live
/// `expecting-transfer` entry).
class ExportsReconciliationTransferPending {
  const ExportsReconciliationTransferPending({
    this.class_,
    this.from,
    this.extra = const <String, Object?>{},
  });

  factory ExportsReconciliationTransferPending.fromJson(
    Map<String, Object?> json,
  ) => ExportsReconciliationTransferPending(
    class_: asString(json['class']),
    from: asString(json['from']),
    extra: extraOf(json, _knownKeys),
  );

  /// The target-side class name awaiting transfer.
  final String? class_;

  /// The source script the namespace will be transferred from.
  final String? from;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'class', 'from'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (class_ != null) 'class': class_!,
    if (from != null) 'from': from!,
  };

  ExportsReconciliationTransferPending copyWith({
    String? class_,
    String? from,
    Map<String, Object?>? extra,
  }) => ExportsReconciliationTransferPending(
    class_: class_ ?? this.class_,
    from: from ?? this.from,
    extra: extra ?? this.extra,
  );
}

/// A non-blocking reconciliation warning. Reserved: no scenario populates this
/// array today (`code_class_not_in_exports` is surfaced as info and
/// `provisioned_class_missing_from_config` is a hard error). Clients should
/// still surface any entries that appear.
class ExportsReconciliationWarning {
  const ExportsReconciliationWarning({
    this.class_,
    this.message,
    this.namespaceId,
    this.scenario,
    this.extra = const <String, Object?>{},
  });

  factory ExportsReconciliationWarning.fromJson(Map<String, Object?> json) =>
      ExportsReconciliationWarning(
        class_: asString(json['class']),
        message: asString(json['message']),
        namespaceId: asString(json['namespace_id']),
        scenario: asString(json['scenario']),
        extra: extraOf(json, _knownKeys),
      );

  /// The class name the warning is about.
  final String? class_;

  /// Human-readable explanation of the warning.
  final String? message;

  /// The provisioned namespace the warning relates to, when applicable.
  final String? namespaceId;

  /// Stable, machine-readable tag identifying which reconciliation scenario
  /// produced an error, warning, or info entry. Clients may branch on this value
  /// instead of parsing `message`. Allowed values: `code_class_not_in_exports`,
  /// `provisioned_class_missing_from_config`, `config_export_not_in_code`,
  /// `config_references_nonexistent_class`, `orphaned_provisioned_namespace`,
  /// `storage_type_mismatch`, `free_tier_requires_sqlite`, `invalid_export`,
  /// `tombstone_delete_class_still_in_code`,
  /// `tombstone_delete_blocked_by_external_bindings`,
  /// `tombstone_renamed_to_occupied`, `transferred_pending_not_found`,
  /// `transferred_target_missing`, `transferred_target_mismatch`,
  /// `phase_one_transfer_source_missing`,
  /// `phase_one_transfer_source_namespace_missing`,
  /// `phase_one_transfer_target_class_provisioned`,
  /// `phase_one_transfer_after_commit_mismatch`, `phase_one_transfer_duplicate`,
  /// `phase_one_transfer_target_in_dispatch_namespace`,
  /// `phase_one_transfer_source_in_dispatch_namespace`,
  /// `transferred_source_in_dispatch_namespace`,
  /// `transferred_target_in_dispatch_namespace`,
  /// `container_undeclared_reference`, `container_class_not_durable_object`,
  /// `container_wiring_inconsistent`, `container_multiple_durable_objects`,
  /// `transfer_container_parity_mismatch`,
  /// `transfer_container_parity_mismatch_on_commit`,
  /// `tombstone_class_still_in_code`, `stale_tombstone`,
  /// `transfer_receive_already_applied`, `transfer_receive_cleanup_complete`.
  final String? scenario;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'class',
    'message',
    'namespace_id',
    'scenario',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (class_ != null) 'class': class_!,
    if (message != null) 'message': message!,
    if (namespaceId != null) 'namespace_id': namespaceId!,
    if (scenario != null) 'scenario': scenario!,
  };

  ExportsReconciliationWarning copyWith({
    String? class_,
    String? message,
    String? namespaceId,
    String? scenario,
    Map<String, Object?>? extra,
  }) => ExportsReconciliationWarning(
    class_: class_ ?? this.class_,
    message: message ?? this.message,
    namespaceId: namespaceId ?? this.namespaceId,
    scenario: scenario ?? this.scenario,
    extra: extra ?? this.extra,
  );
}

/// Filter options for a particular resource type (pool or origin). Use null to
/// reset.
class FilterOptions {
  const FilterOptions({
    this.disable,
    this.healthy,
    this.extra = const <String, Object?>{},
  });

  factory FilterOptions.fromJson(Map<String, Object?> json) => FilterOptions(
    disable: asBool(json['disable']),
    healthy: asBool(json['healthy']),
    extra: extraOf(json, _knownKeys),
  );

  /// If set true, disable notifications for this type of resource (pool or
  /// origin).
  final bool? disable;

  /// If present, send notifications only for this health status (e.g. false for
  /// only DOWN events). Use null to reset (all events).
  final bool? healthy;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'disable', 'healthy'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (disable != null) 'disable': disable!,
    if (healthy != null) 'healthy': healthy!,
  };

  FilterOptions copyWith({
    bool? disable,
    bool? healthy,
    Map<String, Object?>? extra,
  }) => FilterOptions(
    disable: disable ?? this.disable,
    healthy: healthy ?? this.healthy,
    extra: extra ?? this.extra,
  );
}

/// Optional filters that allow you to be alerted only on a subset of events for
/// that alert type based on some criteria. This is only available for select
/// alert types. See alert type documentation for more details.
class Filters {
  const Filters({
    this.actions,
    this.affectedAsns,
    this.affectedComponents,
    this.affectedLocations,
    this.airportCode,
    this.alertTriggerPreferences,
    this.alertTriggerPreferencesLongWindow,
    this.alertTriggerPreferencesMinimumThreshold,
    this.alertTriggerPreferencesOperator,
    this.alertTriggerPreferencesShortWindow,
    this.alertTriggerPreferencesValue,
    this.checkId,
    this.enabled,
    this.environment,
    this.event,
    this.eventSource,
    this.eventType,
    this.executionInterval,
    this.groupBy,
    this.healthCheckId,
    this.incidentImpact,
    this.inputId,
    this.insightClass,
    this.limit,
    this.logoTag,
    this.megabitsPerSecond,
    this.newHealth,
    this.newStatus,
    this.packetsPerSecond,
    this.poolId,
    this.popNames,
    this.product,
    this.projectId,
    this.protocol,
    this.queryId,
    this.queryTag,
    this.requestsPerSecond,
    this.selectors,
    this.services,
    this.slo,
    this.source,
    this.status,
    this.targetHostname,
    this.targetIp,
    this.targetZoneName,
    this.tokenId,
    this.totalSpendDollars,
    this.trafficExclusions,
    this.tunnelId,
    this.tunnelName,
    this.type_,
    this.where,
    this.zones,
    this.extra = const <String, Object?>{},
  });

  factory Filters.fromJson(Map<String, Object?> json) => Filters(
    actions: asPrimitiveList<String>(json['actions'], asString),
    affectedAsns: asPrimitiveList<String>(json['affected_asns'], asString),
    affectedComponents: asPrimitiveList<String>(
      json['affected_components'],
      asString,
    ),
    affectedLocations: asPrimitiveList<String>(
      json['affected_locations'],
      asString,
    ),
    airportCode: asPrimitiveList<String>(json['airport_code'], asString),
    alertTriggerPreferences: asPrimitiveList<String>(
      json['alert_trigger_preferences'],
      asString,
    ),
    alertTriggerPreferencesLongWindow: asPrimitiveList<String>(
      json['alert_trigger_preferences_long_window'],
      asString,
    ),
    alertTriggerPreferencesMinimumThreshold: asPrimitiveList<String>(
      json['alert_trigger_preferences_minimum_threshold'],
      asString,
    ),
    alertTriggerPreferencesOperator: asPrimitiveList<String>(
      json['alert_trigger_preferences_operator'],
      asString,
    ),
    alertTriggerPreferencesShortWindow: asPrimitiveList<String>(
      json['alert_trigger_preferences_short_window'],
      asString,
    ),
    alertTriggerPreferencesValue: asPrimitiveList<String>(
      json['alert_trigger_preferences_value'],
      asString,
    ),
    checkId: asPrimitiveList<String>(json['check_id'], asString),
    enabled: asPrimitiveList<String>(json['enabled'], asString),
    environment: asPrimitiveList<String>(json['environment'], asString),
    event: asPrimitiveList<String>(json['event'], asString),
    eventSource: asPrimitiveList<String>(json['event_source'], asString),
    eventType: asPrimitiveList<String>(json['event_type'], asString),
    executionInterval: asPrimitiveList<String>(
      json['execution_interval'],
      asString,
    ),
    groupBy: asPrimitiveList<String>(json['group_by'], asString),
    healthCheckId: asPrimitiveList<String>(json['health_check_id'], asString),
    incidentImpact: asPrimitiveList<String>(json['incident_impact'], asString),
    inputId: asPrimitiveList<String>(json['input_id'], asString),
    insightClass: asPrimitiveList<String>(json['insight_class'], asString),
    limit: asPrimitiveList<String>(json['limit'], asString),
    logoTag: asPrimitiveList<String>(json['logo_tag'], asString),
    megabitsPerSecond: asPrimitiveList<String>(
      json['megabits_per_second'],
      asString,
    ),
    newHealth: asPrimitiveList<String>(json['new_health'], asString),
    newStatus: asPrimitiveList<String>(json['new_status'], asString),
    packetsPerSecond: asPrimitiveList<String>(
      json['packets_per_second'],
      asString,
    ),
    poolId: asPrimitiveList<String>(json['pool_id'], asString),
    popNames: asPrimitiveList<String>(json['pop_names'], asString),
    product: asPrimitiveList<String>(json['product'], asString),
    projectId: asPrimitiveList<String>(json['project_id'], asString),
    protocol: asPrimitiveList<String>(json['protocol'], asString),
    queryId: asPrimitiveList<String>(json['query_id'], asString),
    queryTag: asPrimitiveList<String>(json['query_tag'], asString),
    requestsPerSecond: asPrimitiveList<String>(
      json['requests_per_second'],
      asString,
    ),
    selectors: asPrimitiveList<String>(json['selectors'], asString),
    services: asPrimitiveList<String>(json['services'], asString),
    slo: asPrimitiveList<String>(json['slo'], asString),
    source: asPrimitiveList<String>(json['source'], asString),
    status: asPrimitiveList<String>(json['status'], asString),
    targetHostname: asPrimitiveList<String>(json['target_hostname'], asString),
    targetIp: asPrimitiveList<String>(json['target_ip'], asString),
    targetZoneName: asPrimitiveList<String>(json['target_zone_name'], asString),
    tokenId: asPrimitiveList<String>(json['token_id'], asString),
    totalSpendDollars: asPrimitiveList<String>(
      json['total_spend_dollars'],
      asString,
    ),
    trafficExclusions: asPrimitiveList<String>(
      json['traffic_exclusions'],
      asString,
    ),
    tunnelId: asPrimitiveList<String>(json['tunnel_id'], asString),
    tunnelName: asPrimitiveList<String>(json['tunnel_name'], asString),
    type_: asPrimitiveList<String>(json['type'], asString),
    where: asPrimitiveList<String>(json['where'], asString),
    zones: asPrimitiveList<String>(json['zones'], asString),
    extra: extraOf(json, _knownKeys),
  );

  /// Usage depends on specific alert type
  final List<String>? actions;

  /// Used for configuring radar_notification
  final List<String>? affectedAsns;

  /// Used for configuring incident_alert
  final List<String>? affectedComponents;

  /// Used for configuring radar_notification
  final List<String>? affectedLocations;

  /// Used for configuring maintenance_event_notification
  final List<String>? airportCode;

  /// Usage depends on specific alert type
  final List<String>? alertTriggerPreferences;

  /// Usage depends on specific alert type. Takes at most one value, a duration
  /// such as `4h`. custom_analytics requires it when alert_trigger_preferences is
  /// slo, zscore_spike, zscore_drop or zscore_spike_and_drop. There it must be at
  /// most 24h, and for the z-score types at least six times
  /// alert_trigger_preferences_short_window.
  final List<String>? alertTriggerPreferencesLongWindow;

  /// Usage depends on specific alert type. Takes at most one value, a number as a
  /// string.
  final List<String>? alertTriggerPreferencesMinimumThreshold;

  /// Used for configuring custom_analytics, which requires it. Takes exactly one
  /// value, the operator that compares the result with
  /// alert_trigger_preferences_value. It must be `<` unless
  /// alert_trigger_preferences is threshold.
  final List<String>? alertTriggerPreferencesOperator;

  /// Usage depends on specific alert type. Takes at most one value, a duration
  /// such as `5m`. custom_analytics requires it, and it must be at least 1m
  /// there. queues_lag_alert requires it, at least 5m.
  final List<String>? alertTriggerPreferencesShortWindow;

  /// Usage depends on specific alert type
  final List<String>? alertTriggerPreferencesValue;

  /// Used for configuring magic_endpoint_healthcheck_alert. Takes one or more
  /// health check IDs, each a UUID. That alert type requires check_id together
  /// with alert_trigger_preferences set to slo, a numeric
  /// alert_trigger_preferences_value, and selectors set to failures.
  final List<String>? checkId;

  /// Used for configuring load_balancing_pool_enablement_alert
  final List<String>? enabled;

  /// Used for configuring pages_event_alert
  final List<String>? environment;

  /// Used for configuring pages_event_alert
  final List<String>? event;

  /// Used for configuring load_balancing_health_alert
  final List<String>? eventSource;

  /// Usage depends on specific alert type
  final List<String>? eventType;

  /// Used for configuring custom_analytics when source is sql_api. Other sources
  /// reject it. Takes at most one value, how often the query runs, as a duration
  /// in whole seconds such as `5m`. It can't be shorter than the minimum for the
  /// query, which is 1m, or 10m for Log Explorer datasets. If it's omitted, the
  /// API sets it to that minimum.
  final List<String>? executionInterval;

  /// Usage depends on specific alert type
  final List<String>? groupBy;

  /// Used for configuring health_check_status_notification
  final List<String>? healthCheckId;

  /// Used for configuring incident_alert
  final List<String>? incidentImpact;

  /// Used for configuring stream_live_notifications
  final List<String>? inputId;

  /// Used for configuring security_insights_alert
  final List<String>? insightClass;

  /// Used for configuring billing_usage_alert
  final List<String>? limit;

  /// Used for configuring logo_match_alert
  final List<String>? logoTag;

  /// Used for configuring advanced_ddos_attack_l4_alert
  final List<String>? megabitsPerSecond;

  /// Used for configuring load_balancing_health_alert
  final List<String>? newHealth;

  /// Used for configuring tunnel_health_event
  final List<String>? newStatus;

  /// Used for configuring advanced_ddos_attack_l4_alert
  final List<String>? packetsPerSecond;

  /// Usage depends on specific alert type
  final List<String>? poolId;

  /// Usage depends on specific alert type
  final List<String>? popNames;

  /// Used for configuring billing_usage_alert
  final List<String>? product;

  /// Used for configuring pages_event_alert
  final List<String>? projectId;

  /// Used for configuring advanced_ddos_attack_l4_alert
  final List<String>? protocol;

  /// Used for configuring stakeout_saved_query_daily_digest_alert and
  /// stakeout_saved_query_immediate_alert, which require it. Takes exactly one
  /// value, the saved query ID.
  final List<String>? queryId;

  /// Usage depends on specific alert type
  final List<String>? queryTag;

  /// Used for configuring advanced_ddos_attack_l7_alert
  final List<String>? requestsPerSecond;

  /// Usage depends on specific alert type
  final List<String>? selectors;

  /// Used for configuring clickhouse_alert_fw_ent_anomaly
  final List<String>? services;

  /// Usage depends on specific alert type
  final List<String>? slo;

  /// Used for configuring custom_analytics, which requires it. Takes exactly one
  /// value, the dataset the alert queries.
  final List<String>? source;

  /// Used for configuring health_check_status_notification
  final List<String>? status;

  /// Used for configuring advanced_ddos_attack_l7_alert
  final List<String>? targetHostname;

  /// Used for configuring advanced_ddos_attack_l4_alert
  final List<String>? targetIp;

  /// Used for configuring advanced_ddos_attack_l7_alert
  final List<String>? targetZoneName;

  /// Access service token IDs to include for expiring_service_token_alert. Omit
  /// this property to include all current and future service tokens.
  final List<String>? tokenId;

  /// Used for configuring billing_budget_alert. Takes exactly one value, the
  /// budget threshold in US dollars, as a string greater than zero.
  final List<String>? totalSpendDollars;

  /// Used for configuring traffic_anomalies_alert
  final List<String>? trafficExclusions;

  /// Used for configuring tunnel_health_event
  final List<String>? tunnelId;

  /// Usage depends on specific alert type
  final List<String>? tunnelName;

  /// Usage depends on specific alert type
  final List<String>? type_;

  /// Usage depends on specific alert type
  final List<String>? where;

  /// Usage depends on specific alert type
  final List<String>? zones;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'actions',
    'affected_asns',
    'affected_components',
    'affected_locations',
    'airport_code',
    'alert_trigger_preferences',
    'alert_trigger_preferences_long_window',
    'alert_trigger_preferences_minimum_threshold',
    'alert_trigger_preferences_operator',
    'alert_trigger_preferences_short_window',
    'alert_trigger_preferences_value',
    'check_id',
    'enabled',
    'environment',
    'event',
    'event_source',
    'event_type',
    'execution_interval',
    'group_by',
    'health_check_id',
    'incident_impact',
    'input_id',
    'insight_class',
    'limit',
    'logo_tag',
    'megabits_per_second',
    'new_health',
    'new_status',
    'packets_per_second',
    'pool_id',
    'pop_names',
    'product',
    'project_id',
    'protocol',
    'query_id',
    'query_tag',
    'requests_per_second',
    'selectors',
    'services',
    'slo',
    'source',
    'status',
    'target_hostname',
    'target_ip',
    'target_zone_name',
    'token_id',
    'total_spend_dollars',
    'traffic_exclusions',
    'tunnel_id',
    'tunnel_name',
    'type',
    'where',
    'zones',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (actions != null) 'actions': actions!,
    if (affectedAsns != null) 'affected_asns': affectedAsns!,
    if (affectedComponents != null) 'affected_components': affectedComponents!,
    if (affectedLocations != null) 'affected_locations': affectedLocations!,
    if (airportCode != null) 'airport_code': airportCode!,
    if (alertTriggerPreferences != null)
      'alert_trigger_preferences': alertTriggerPreferences!,
    if (alertTriggerPreferencesLongWindow != null)
      'alert_trigger_preferences_long_window':
          alertTriggerPreferencesLongWindow!,
    if (alertTriggerPreferencesMinimumThreshold != null)
      'alert_trigger_preferences_minimum_threshold':
          alertTriggerPreferencesMinimumThreshold!,
    if (alertTriggerPreferencesOperator != null)
      'alert_trigger_preferences_operator': alertTriggerPreferencesOperator!,
    if (alertTriggerPreferencesShortWindow != null)
      'alert_trigger_preferences_short_window':
          alertTriggerPreferencesShortWindow!,
    if (alertTriggerPreferencesValue != null)
      'alert_trigger_preferences_value': alertTriggerPreferencesValue!,
    if (checkId != null) 'check_id': checkId!,
    if (enabled != null) 'enabled': enabled!,
    if (environment != null) 'environment': environment!,
    if (event != null) 'event': event!,
    if (eventSource != null) 'event_source': eventSource!,
    if (eventType != null) 'event_type': eventType!,
    if (executionInterval != null) 'execution_interval': executionInterval!,
    if (groupBy != null) 'group_by': groupBy!,
    if (healthCheckId != null) 'health_check_id': healthCheckId!,
    if (incidentImpact != null) 'incident_impact': incidentImpact!,
    if (inputId != null) 'input_id': inputId!,
    if (insightClass != null) 'insight_class': insightClass!,
    if (limit != null) 'limit': limit!,
    if (logoTag != null) 'logo_tag': logoTag!,
    if (megabitsPerSecond != null) 'megabits_per_second': megabitsPerSecond!,
    if (newHealth != null) 'new_health': newHealth!,
    if (newStatus != null) 'new_status': newStatus!,
    if (packetsPerSecond != null) 'packets_per_second': packetsPerSecond!,
    if (poolId != null) 'pool_id': poolId!,
    if (popNames != null) 'pop_names': popNames!,
    if (product != null) 'product': product!,
    if (projectId != null) 'project_id': projectId!,
    if (protocol != null) 'protocol': protocol!,
    if (queryId != null) 'query_id': queryId!,
    if (queryTag != null) 'query_tag': queryTag!,
    if (requestsPerSecond != null) 'requests_per_second': requestsPerSecond!,
    if (selectors != null) 'selectors': selectors!,
    if (services != null) 'services': services!,
    if (slo != null) 'slo': slo!,
    if (source != null) 'source': source!,
    if (status != null) 'status': status!,
    if (targetHostname != null) 'target_hostname': targetHostname!,
    if (targetIp != null) 'target_ip': targetIp!,
    if (targetZoneName != null) 'target_zone_name': targetZoneName!,
    if (tokenId != null) 'token_id': tokenId!,
    if (totalSpendDollars != null) 'total_spend_dollars': totalSpendDollars!,
    if (trafficExclusions != null) 'traffic_exclusions': trafficExclusions!,
    if (tunnelId != null) 'tunnel_id': tunnelId!,
    if (tunnelName != null) 'tunnel_name': tunnelName!,
    if (type_ != null) 'type': type_!,
    if (where != null) 'where': where!,
    if (zones != null) 'zones': zones!,
  };

  Filters copyWith({
    List<String>? actions,
    List<String>? affectedAsns,
    List<String>? affectedComponents,
    List<String>? affectedLocations,
    List<String>? airportCode,
    List<String>? alertTriggerPreferences,
    List<String>? alertTriggerPreferencesLongWindow,
    List<String>? alertTriggerPreferencesMinimumThreshold,
    List<String>? alertTriggerPreferencesOperator,
    List<String>? alertTriggerPreferencesShortWindow,
    List<String>? alertTriggerPreferencesValue,
    List<String>? checkId,
    List<String>? enabled,
    List<String>? environment,
    List<String>? event,
    List<String>? eventSource,
    List<String>? eventType,
    List<String>? executionInterval,
    List<String>? groupBy,
    List<String>? healthCheckId,
    List<String>? incidentImpact,
    List<String>? inputId,
    List<String>? insightClass,
    List<String>? limit,
    List<String>? logoTag,
    List<String>? megabitsPerSecond,
    List<String>? newHealth,
    List<String>? newStatus,
    List<String>? packetsPerSecond,
    List<String>? poolId,
    List<String>? popNames,
    List<String>? product,
    List<String>? projectId,
    List<String>? protocol,
    List<String>? queryId,
    List<String>? queryTag,
    List<String>? requestsPerSecond,
    List<String>? selectors,
    List<String>? services,
    List<String>? slo,
    List<String>? source,
    List<String>? status,
    List<String>? targetHostname,
    List<String>? targetIp,
    List<String>? targetZoneName,
    List<String>? tokenId,
    List<String>? totalSpendDollars,
    List<String>? trafficExclusions,
    List<String>? tunnelId,
    List<String>? tunnelName,
    List<String>? type_,
    List<String>? where,
    List<String>? zones,
    Map<String, Object?>? extra,
  }) => Filters(
    actions: actions ?? this.actions,
    affectedAsns: affectedAsns ?? this.affectedAsns,
    affectedComponents: affectedComponents ?? this.affectedComponents,
    affectedLocations: affectedLocations ?? this.affectedLocations,
    airportCode: airportCode ?? this.airportCode,
    alertTriggerPreferences:
        alertTriggerPreferences ?? this.alertTriggerPreferences,
    alertTriggerPreferencesLongWindow:
        alertTriggerPreferencesLongWindow ??
        this.alertTriggerPreferencesLongWindow,
    alertTriggerPreferencesMinimumThreshold:
        alertTriggerPreferencesMinimumThreshold ??
        this.alertTriggerPreferencesMinimumThreshold,
    alertTriggerPreferencesOperator:
        alertTriggerPreferencesOperator ?? this.alertTriggerPreferencesOperator,
    alertTriggerPreferencesShortWindow:
        alertTriggerPreferencesShortWindow ??
        this.alertTriggerPreferencesShortWindow,
    alertTriggerPreferencesValue:
        alertTriggerPreferencesValue ?? this.alertTriggerPreferencesValue,
    checkId: checkId ?? this.checkId,
    enabled: enabled ?? this.enabled,
    environment: environment ?? this.environment,
    event: event ?? this.event,
    eventSource: eventSource ?? this.eventSource,
    eventType: eventType ?? this.eventType,
    executionInterval: executionInterval ?? this.executionInterval,
    groupBy: groupBy ?? this.groupBy,
    healthCheckId: healthCheckId ?? this.healthCheckId,
    incidentImpact: incidentImpact ?? this.incidentImpact,
    inputId: inputId ?? this.inputId,
    insightClass: insightClass ?? this.insightClass,
    limit: limit ?? this.limit,
    logoTag: logoTag ?? this.logoTag,
    megabitsPerSecond: megabitsPerSecond ?? this.megabitsPerSecond,
    newHealth: newHealth ?? this.newHealth,
    newStatus: newStatus ?? this.newStatus,
    packetsPerSecond: packetsPerSecond ?? this.packetsPerSecond,
    poolId: poolId ?? this.poolId,
    popNames: popNames ?? this.popNames,
    product: product ?? this.product,
    projectId: projectId ?? this.projectId,
    protocol: protocol ?? this.protocol,
    queryId: queryId ?? this.queryId,
    queryTag: queryTag ?? this.queryTag,
    requestsPerSecond: requestsPerSecond ?? this.requestsPerSecond,
    selectors: selectors ?? this.selectors,
    services: services ?? this.services,
    slo: slo ?? this.slo,
    source: source ?? this.source,
    status: status ?? this.status,
    targetHostname: targetHostname ?? this.targetHostname,
    targetIp: targetIp ?? this.targetIp,
    targetZoneName: targetZoneName ?? this.targetZoneName,
    tokenId: tokenId ?? this.tokenId,
    totalSpendDollars: totalSpendDollars ?? this.totalSpendDollars,
    trafficExclusions: trafficExclusions ?? this.trafficExclusions,
    tunnelId: tunnelId ?? this.tunnelId,
    tunnelName: tunnelName ?? this.tunnelName,
    type_: type_ ?? this.type_,
    where: where ?? this.where,
    zones: zones ?? this.zones,
    extra: extra ?? this.extra,
  );
}

/// A collection of fields used to directly respond to the client instead of
/// routing to a pool. When supplied on a rule, that rule stops further rule
/// evaluation.
class FixedResponse {
  const FixedResponse({
    this.contentType,
    this.location,
    this.messageBody,
    this.statusCode,
    this.extra = const <String, Object?>{},
  });

  factory FixedResponse.fromJson(Map<String, Object?> json) => FixedResponse(
    contentType: asString(json['content_type']),
    location: asString(json['location']),
    messageBody: asString(json['message_body']),
    statusCode: asInt(json['status_code']),
    extra: extraOf(json, _knownKeys),
  );

  /// The http 'Content-Type' header to include in the response.
  final String? contentType;

  /// The http 'Location' header to include in the response.
  final String? location;

  /// Text to include as the http body.
  final String? messageBody;

  /// The http status code to respond with.
  final int? statusCode;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'content_type',
    'location',
    'message_body',
    'status_code',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (contentType != null) 'content_type': contentType!,
    if (location != null) 'location': location!,
    if (messageBody != null) 'message_body': messageBody!,
    if (statusCode != null) 'status_code': statusCode!,
  };

  FixedResponse copyWith({
    String? contentType,
    String? location,
    String? messageBody,
    int? statusCode,
    Map<String, Object?>? extra,
  }) => FixedResponse(
    contentType: contentType ?? this.contentType,
    location: location ?? this.location,
    messageBody: messageBody ?? this.messageBody,
    statusCode: statusCode ?? this.statusCode,
    extra: extra ?? this.extra,
  );
}

class GetZoneEntrypointRulesetResult {
  const GetZoneEntrypointRulesetResult({
    this.description,
    this.id,
    this.lastUpdated,
    this.name,
    this.version,
    this.kind,
    this.phase,
    this.rules,
    this.extra = const <String, Object?>{},
  });

  factory GetZoneEntrypointRulesetResult.fromJson(Map<String, Object?> json) =>
      GetZoneEntrypointRulesetResult(
        description: asString(json['description']),
        id: json['id'],
        lastUpdated: asString(json['last_updated']),
        name: asString(json['name']),
        version: json['version'],
        kind: asString(json['kind']),
        phase: asString(json['phase']),
        rules: asModelList(json['rules'], ResponseRule.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// An informative description of the ruleset.
  final String? description;
  final Object? id;

  /// The timestamp of when the ruleset was last modified.
  final String? lastUpdated;
  final String? name;
  final Object? version;

  /// The kind of the ruleset. Allowed values: `managed`, `custom`, `root`,
  /// `zone`.
  final String? kind;

  /// The phase of the ruleset. Allowed values: `ddos_l4`, `ddos_l7`,
  /// `http_config_settings`, `http_custom_errors`, `http_log_custom_fields`,
  /// `http_ratelimit`, `http_request_cache_settings`,
  /// `http_request_dynamic_redirect`, `http_request_firewall_custom`,
  /// `http_request_firewall_managed`, `http_request_late_transform`,
  /// `http_request_origin`, `http_request_redirect`, `http_request_sanitize`,
  /// `http_request_sbfm`, `http_request_transform`,
  /// `http_response_cache_settings`, `http_response_compression`,
  /// `http_response_firewall_custom`, `http_response_firewall_managed`,
  /// `http_response_headers_transform`, `magic_transit`,
  /// `magic_transit_ids_managed`, `magic_transit_managed`,
  /// `magic_transit_ratelimit`.
  final String? phase;

  /// The list of rules in the ruleset.
  final List<ResponseRule>? rules;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'description',
    'id',
    'last_updated',
    'name',
    'version',
    'kind',
    'phase',
    'rules',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (description != null) 'description': description!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (name != null) 'name': name!,
    if (version != null) 'version': version!,
    if (kind != null) 'kind': kind!,
    if (phase != null) 'phase': phase!,
    if (rules != null) 'rules': rules!.map((e) => e.toJson()).toList(),
  };

  GetZoneEntrypointRulesetResult copyWith({
    String? description,
    Object? id,
    String? lastUpdated,
    String? name,
    Object? version,
    String? kind,
    String? phase,
    List<ResponseRule>? rules,
    Map<String, Object?>? extra,
  }) => GetZoneEntrypointRulesetResult(
    description: description ?? this.description,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    name: name ?? this.name,
    version: version ?? this.version,
    kind: kind ?? this.kind,
    phase: phase ?? this.phase,
    rules: rules ?? this.rules,
    extra: extra ?? this.extra,
  );
}

class GetZoneRulesetResult {
  const GetZoneRulesetResult({
    this.description,
    this.id,
    this.lastUpdated,
    this.name,
    this.version,
    this.kind,
    this.phase,
    this.rules,
    this.extra = const <String, Object?>{},
  });

  factory GetZoneRulesetResult.fromJson(Map<String, Object?> json) =>
      GetZoneRulesetResult(
        description: asString(json['description']),
        id: json['id'],
        lastUpdated: asString(json['last_updated']),
        name: asString(json['name']),
        version: json['version'],
        kind: asString(json['kind']),
        phase: asString(json['phase']),
        rules: asModelList(json['rules'], ResponseRule.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// An informative description of the ruleset.
  final String? description;
  final Object? id;

  /// The timestamp of when the ruleset was last modified.
  final String? lastUpdated;
  final String? name;
  final Object? version;

  /// The kind of the ruleset. Allowed values: `managed`, `custom`, `root`,
  /// `zone`.
  final String? kind;

  /// The phase of the ruleset. Allowed values: `ddos_l4`, `ddos_l7`,
  /// `http_config_settings`, `http_custom_errors`, `http_log_custom_fields`,
  /// `http_ratelimit`, `http_request_cache_settings`,
  /// `http_request_dynamic_redirect`, `http_request_firewall_custom`,
  /// `http_request_firewall_managed`, `http_request_late_transform`,
  /// `http_request_origin`, `http_request_redirect`, `http_request_sanitize`,
  /// `http_request_sbfm`, `http_request_transform`,
  /// `http_response_cache_settings`, `http_response_compression`,
  /// `http_response_firewall_custom`, `http_response_firewall_managed`,
  /// `http_response_headers_transform`, `magic_transit`,
  /// `magic_transit_ids_managed`, `magic_transit_managed`,
  /// `magic_transit_ratelimit`.
  final String? phase;

  /// The list of rules in the ruleset.
  final List<ResponseRule>? rules;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'description',
    'id',
    'last_updated',
    'name',
    'version',
    'kind',
    'phase',
    'rules',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (description != null) 'description': description!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (name != null) 'name': name!,
    if (version != null) 'version': version!,
    if (kind != null) 'kind': kind!,
    if (phase != null) 'phase': phase!,
    if (rules != null) 'rules': rules!.map((e) => e.toJson()).toList(),
  };

  GetZoneRulesetResult copyWith({
    String? description,
    Object? id,
    String? lastUpdated,
    String? name,
    Object? version,
    String? kind,
    String? phase,
    List<ResponseRule>? rules,
    Map<String, Object?>? extra,
  }) => GetZoneRulesetResult(
    description: description ?? this.description,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    name: name ?? this.name,
    version: version ?? this.version,
    kind: kind ?? this.kind,
    phase: phase ?? this.phase,
    rules: rules ?? this.rules,
    extra: extra ?? this.extra,
  );
}

class History {
  const History({
    this.alertBody,
    this.alertType,
    this.description,
    this.id,
    this.mechanism,
    this.mechanismType,
    this.name,
    this.policyId,
    this.sent,
    this.extra = const <String, Object?>{},
  });

  factory History.fromJson(Map<String, Object?> json) => History(
    alertBody: asString(json['alert_body']),
    alertType: asString(json['alert_type']),
    description: asString(json['description']),
    id: asString(json['id']),
    mechanism: asString(json['mechanism']),
    mechanismType: asString(json['mechanism_type']),
    name: asString(json['name']),
    policyId: asString(json['policy_id']),
    sent: asString(json['sent']),
    extra: extraOf(json, _knownKeys),
  );

  /// Message body included in the notification sent.
  final String? alertBody;

  /// Type of notification that has been dispatched.
  final String? alertType;

  /// Description of the notification policy (if present).
  final String? description;

  /// UUID
  final String? id;

  /// The mechanism to which the notification has been dispatched.
  final String? mechanism;

  /// The type of mechanism to which the notification has been dispatched. This
  /// can be email/pagerduty/webhook based on the mechanism configured. Allowed
  /// values: `email`, `pagerduty`, `webhook`.
  final String? mechanismType;

  /// Name of the policy.
  final String? name;

  /// The unique identifier of a notification policy
  final String? policyId;

  /// Timestamp of when the notification was dispatched in ISO 8601 format.
  final String? sent;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'alert_body',
    'alert_type',
    'description',
    'id',
    'mechanism',
    'mechanism_type',
    'name',
    'policy_id',
    'sent',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (alertBody != null) 'alert_body': alertBody!,
    if (alertType != null) 'alert_type': alertType!,
    if (description != null) 'description': description!,
    if (id != null) 'id': id!,
    if (mechanism != null) 'mechanism': mechanism!,
    if (mechanismType != null) 'mechanism_type': mechanismType!,
    if (name != null) 'name': name!,
    if (policyId != null) 'policy_id': policyId!,
    if (sent != null) 'sent': sent!,
  };

  History copyWith({
    String? alertBody,
    String? alertType,
    String? description,
    String? id,
    String? mechanism,
    String? mechanismType,
    String? name,
    String? policyId,
    String? sent,
    Map<String, Object?>? extra,
  }) => History(
    alertBody: alertBody ?? this.alertBody,
    alertType: alertType ?? this.alertType,
    description: description ?? this.description,
    id: id ?? this.id,
    mechanism: mechanism ?? this.mechanism,
    mechanismType: mechanismType ?? this.mechanismType,
    name: name ?? this.name,
    policyId: policyId ?? this.policyId,
    sent: sent ?? this.sent,
    extra: extra ?? this.extra,
  );
}

/// Configures multi-factor authentication (MFA) settings for infrastructure
/// applications.
class InfraMfaConfig {
  const InfraMfaConfig({
    this.allowedAuthenticators,
    this.mfaDisabled,
    this.sessionDuration,
    this.extra = const <String, Object?>{},
  });

  factory InfraMfaConfig.fromJson(Map<String, Object?> json) => InfraMfaConfig(
    allowedAuthenticators: asPrimitiveList<String>(
      json['allowed_authenticators'],
      asString,
    ),
    mfaDisabled: asBool(json['mfa_disabled']),
    sessionDuration: asString(json['session_duration']),
    extra: extraOf(json, _knownKeys),
  );

  /// Lists the MFA methods that users can authenticate with. For infrastructure
  /// applications, supported values are `piv_key` and `ssh_fido2_key`.
  final List<String>? allowedAuthenticators;

  /// Indicates whether to disable MFA for this resource. This option is available
  /// at the application and policy level.
  final bool? mfaDisabled;

  /// Defines the duration of an MFA session. Must be in minutes (m) or hours (h).
  /// Minimum: 0m. Maximum: 720h (30 days). Examples: `5m` or `24h`.
  final String? sessionDuration;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'allowed_authenticators',
    'mfa_disabled',
    'session_duration',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (allowedAuthenticators != null)
      'allowed_authenticators': allowedAuthenticators!,
    if (mfaDisabled != null) 'mfa_disabled': mfaDisabled!,
    if (sessionDuration != null) 'session_duration': sessionDuration!,
  };

  InfraMfaConfig copyWith({
    List<String>? allowedAuthenticators,
    bool? mfaDisabled,
    String? sessionDuration,
    Map<String, Object?>? extra,
  }) => InfraMfaConfig(
    allowedAuthenticators: allowedAuthenticators ?? this.allowedAuthenticators,
    mfaDisabled: mfaDisabled ?? this.mfaDisabled,
    sessionDuration: sessionDuration ?? this.sessionDuration,
    extra: extra ?? this.extra,
  );
}

class IpAccessRulesForAZoneCreateAnIpAccessRuleBody {
  const IpAccessRulesForAZoneCreateAnIpAccessRuleBody({
    this.configuration,
    this.mode,
    this.notes,
    this.extra = const <String, Object?>{},
  });

  factory IpAccessRulesForAZoneCreateAnIpAccessRuleBody.fromJson(
    Map<String, Object?> json,
  ) => IpAccessRulesForAZoneCreateAnIpAccessRuleBody(
    configuration: asModel(json['configuration'], Configuration.fromJson),
    mode: asString(json['mode']),
    notes: json['notes'],
    extra: extraOf(json, _knownKeys),
  );

  /// The rule configuration.
  final Configuration? configuration;

  /// The action to apply to a matched request. Allowed values: `block`,
  /// `challenge`, `whitelist`, `js_challenge`, `managed_challenge`.
  final String? mode;
  final Object? notes;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'configuration', 'mode', 'notes'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (configuration != null) 'configuration': configuration!.toJson(),
    if (mode != null) 'mode': mode!,
    if (notes != null) 'notes': notes!,
  };

  IpAccessRulesForAZoneCreateAnIpAccessRuleBody copyWith({
    Configuration? configuration,
    String? mode,
    Object? notes,
    Map<String, Object?>? extra,
  }) => IpAccessRulesForAZoneCreateAnIpAccessRuleBody(
    configuration: configuration ?? this.configuration,
    mode: mode ?? this.mode,
    notes: notes ?? this.notes,
    extra: extra ?? this.extra,
  );
}

class IpAccessRulesForAZoneDeleteAnIpAccessRuleBody {
  const IpAccessRulesForAZoneDeleteAnIpAccessRuleBody({
    this.cascade,
    this.extra = const <String, Object?>{},
  });

  factory IpAccessRulesForAZoneDeleteAnIpAccessRuleBody.fromJson(
    Map<String, Object?> json,
  ) => IpAccessRulesForAZoneDeleteAnIpAccessRuleBody(
    cascade: asString(json['cascade']),
    extra: extraOf(json, _knownKeys),
  );

  /// The level to attempt to delete similar rules defined for other zones with
  /// the same owner. The default value is `none`, which will only delete the
  /// current rule. Using `basic` will delete rules that match the same action
  /// (mode) and configuration, while using `aggressive` will delete rules that
  /// match the same configuration. Allowed values: `none`, `basic`, `aggressive`.
  final String? cascade;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'cascade'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (cascade != null) 'cascade': cascade!,
  };

  IpAccessRulesForAZoneDeleteAnIpAccessRuleBody copyWith({
    String? cascade,
    Map<String, Object?>? extra,
  }) => IpAccessRulesForAZoneDeleteAnIpAccessRuleBody(
    cascade: cascade ?? this.cascade,
    extra: extra ?? this.extra,
  );
}

class IpAccessRulesForAZoneDeleteAnIpAccessRuleResult {
  const IpAccessRulesForAZoneDeleteAnIpAccessRuleResult({
    this.id,
    this.extra = const <String, Object?>{},
  });

  factory IpAccessRulesForAZoneDeleteAnIpAccessRuleResult.fromJson(
    Map<String, Object?> json,
  ) => IpAccessRulesForAZoneDeleteAnIpAccessRuleResult(
    id: asString(json['id']),
    extra: extraOf(json, _knownKeys),
  );

  /// The unique identifier of the IP Access rule.
  final String? id;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
  };

  IpAccessRulesForAZoneDeleteAnIpAccessRuleResult copyWith({
    String? id,
    Map<String, Object?>? extra,
  }) => IpAccessRulesForAZoneDeleteAnIpAccessRuleResult(
    id: id ?? this.id,
    extra: extra ?? this.extra,
  );
}

/// A name for a value. A value stored under a given key may be retrieved via
/// the same key.
class Key {
  const Key({
    this.expiration,
    this.metadata,
    this.name,
    this.extra = const <String, Object?>{},
  });

  factory Key.fromJson(Map<String, Object?> json) => Key(
    expiration: asNum(json['expiration']),
    metadata: asMap(json['metadata']),
    name: asString(json['name']),
    extra: extraOf(json, _knownKeys),
  );

  /// The time, measured in number of seconds since the UNIX epoch, at which the
  /// key will expire. This property is omitted for keys that will not expire.
  final num? expiration;

  /// Arbitrary JSON that is associated with a key.
  final Map<String, Object?>? metadata;

  /// A key's name. The name may be at most 512 bytes. All printable,
  /// non-whitespace characters are valid. Use percent-encoding to define key
  /// names as part of a URL.
  final String? name;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'expiration', 'metadata', 'name'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (expiration != null) 'expiration': expiration!,
    if (metadata != null) 'metadata': metadata!,
    if (name != null) 'name': name!,
  };

  Key copyWith({
    num? expiration,
    Map<String, Object?>? metadata,
    String? name,
    Map<String, Object?>? extra,
  }) => Key(
    expiration: expiration ?? this.expiration,
    metadata: metadata ?? this.metadata,
    name: name ?? this.name,
    extra: extra ?? this.extra,
  );
}

/// The design of the App Launcher landing page shown to users when they log in.
class LandingPageDesign {
  const LandingPageDesign({
    this.buttonColor,
    this.buttonTextColor,
    this.imageUrl,
    this.message,
    this.title,
    this.extra = const <String, Object?>{},
  });

  factory LandingPageDesign.fromJson(Map<String, Object?> json) =>
      LandingPageDesign(
        buttonColor: asString(json['button_color']),
        buttonTextColor: asString(json['button_text_color']),
        imageUrl: asString(json['image_url']),
        message: asString(json['message']),
        title: asString(json['title']),
        extra: extraOf(json, _knownKeys),
      );

  /// The background color of the log in button on the landing page.
  final String? buttonColor;

  /// The color of the text in the log in button on the landing page.
  final String? buttonTextColor;

  /// The URL of the image shown on the landing page.
  final String? imageUrl;

  /// The message shown on the landing page.
  final String? message;

  /// The title shown on the landing page.
  final String? title;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'button_color',
    'button_text_color',
    'image_url',
    'message',
    'title',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (buttonColor != null) 'button_color': buttonColor!,
    if (buttonTextColor != null) 'button_text_color': buttonTextColor!,
    if (imageUrl != null) 'image_url': imageUrl!,
    if (message != null) 'message': message!,
    if (title != null) 'title': title!,
  };

  LandingPageDesign copyWith({
    String? buttonColor,
    String? buttonTextColor,
    String? imageUrl,
    String? message,
    String? title,
    Map<String, Object?>? extra,
  }) => LandingPageDesign(
    buttonColor: buttonColor ?? this.buttonColor,
    buttonTextColor: buttonTextColor ?? this.buttonTextColor,
    imageUrl: imageUrl ?? this.imageUrl,
    message: message ?? this.message,
    title: title ?? this.title,
    extra: extra ?? this.extra,
  );
}

/// Limits to apply for this Worker.
class Limits {
  const Limits({
    this.cpuMs,
    this.subrequests,
    this.extra = const <String, Object?>{},
  });

  factory Limits.fromJson(Map<String, Object?> json) => Limits(
    cpuMs: asInt(json['cpu_ms']),
    subrequests: asInt(json['subrequests']),
    extra: extraOf(json, _knownKeys),
  );

  /// The amount of CPU time this Worker can use in milliseconds.
  final int? cpuMs;

  /// The number of subrequests this Worker can make per request.
  final int? subrequests;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'cpu_ms', 'subrequests'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (cpuMs != null) 'cpu_ms': cpuMs!,
    if (subrequests != null) 'subrequests': subrequests!,
  };

  Limits copyWith({
    int? cpuMs,
    int? subrequests,
    Map<String, Object?>? extra,
  }) => Limits(
    cpuMs: cpuMs ?? this.cpuMs,
    subrequests: subrequests ?? this.subrequests,
    extra: extra ?? this.extra,
  );
}

class ListZoneRulesetsItem {
  const ListZoneRulesetsItem({
    this.description,
    this.id,
    this.lastUpdated,
    this.name,
    this.version,
    this.kind,
    this.phase,
    this.extra = const <String, Object?>{},
  });

  factory ListZoneRulesetsItem.fromJson(Map<String, Object?> json) =>
      ListZoneRulesetsItem(
        description: asString(json['description']),
        id: json['id'],
        lastUpdated: asString(json['last_updated']),
        name: asString(json['name']),
        version: json['version'],
        kind: asString(json['kind']),
        phase: asString(json['phase']),
        extra: extraOf(json, _knownKeys),
      );

  /// An informative description of the ruleset.
  final String? description;
  final Object? id;

  /// The timestamp of when the ruleset was last modified.
  final String? lastUpdated;
  final String? name;
  final Object? version;

  /// The kind of the ruleset. Allowed values: `managed`, `custom`, `root`,
  /// `zone`.
  final String? kind;

  /// The phase of the ruleset. Allowed values: `ddos_l4`, `ddos_l7`,
  /// `http_config_settings`, `http_custom_errors`, `http_log_custom_fields`,
  /// `http_ratelimit`, `http_request_cache_settings`,
  /// `http_request_dynamic_redirect`, `http_request_firewall_custom`,
  /// `http_request_firewall_managed`, `http_request_late_transform`,
  /// `http_request_origin`, `http_request_redirect`, `http_request_sanitize`,
  /// `http_request_sbfm`, `http_request_transform`,
  /// `http_response_cache_settings`, `http_response_compression`,
  /// `http_response_firewall_custom`, `http_response_firewall_managed`,
  /// `http_response_headers_transform`, `magic_transit`,
  /// `magic_transit_ids_managed`, `magic_transit_managed`,
  /// `magic_transit_ratelimit`.
  final String? phase;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'description',
    'id',
    'last_updated',
    'name',
    'version',
    'kind',
    'phase',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (description != null) 'description': description!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (name != null) 'name': name!,
    if (version != null) 'version': version!,
    if (kind != null) 'kind': kind!,
    if (phase != null) 'phase': phase!,
  };

  ListZoneRulesetsItem copyWith({
    String? description,
    Object? id,
    String? lastUpdated,
    String? name,
    Object? version,
    String? kind,
    String? phase,
    Map<String, Object?>? extra,
  }) => ListZoneRulesetsItem(
    description: description ?? this.description,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    name: name ?? this.name,
    version: version ?? this.version,
    kind: kind ?? this.kind,
    phase: phase ?? this.phase,
    extra: extra ?? this.extra,
  );
}

class LoadBalancer {
  const LoadBalancer({
    this.adaptiveRouting,
    this.countryPools,
    this.createdOn,
    this.defaultPools,
    this.description,
    this.enabled,
    this.fallbackPool,
    this.id,
    this.locationStrategy,
    this.modifiedOn,
    this.name,
    this.networks,
    this.poolSets,
    this.popPools,
    this.proxied,
    this.randomSteering,
    this.regionPools,
    this.rules,
    this.sessionAffinity,
    this.sessionAffinityAttributes,
    this.sessionAffinityTtl,
    this.steeringPolicy,
    this.ttl,
    this.zoneName,
    this.extra = const <String, Object?>{},
  });

  factory LoadBalancer.fromJson(Map<String, Object?> json) => LoadBalancer(
    adaptiveRouting: asModel(
      json['adaptive_routing'],
      AdaptiveRouting.fromJson,
    ),
    countryPools: asMap(json['country_pools']),
    createdOn: asString(json['created_on']),
    defaultPools: asPrimitiveList<String>(json['default_pools'], asString),
    description: asString(json['description']),
    enabled: asBool(json['enabled']),
    fallbackPool: asString(json['fallback_pool']),
    id: asString(json['id']),
    locationStrategy: asModel(
      json['location_strategy'],
      LocationStrategy.fromJson,
    ),
    modifiedOn: asString(json['modified_on']),
    name: asString(json['name']),
    networks: asPrimitiveList<String>(json['networks'], asString),
    poolSets: asModelList(json['pool_sets'], PoolSet.fromJson),
    popPools: asMap(json['pop_pools']),
    proxied: asBool(json['proxied']),
    randomSteering: asModel(json['random_steering'], RandomSteering.fromJson),
    regionPools: asMap(json['region_pools']),
    rules: asModelList(json['rules'], LoadBalancerRulesItem.fromJson),
    sessionAffinity: asString(json['session_affinity']),
    sessionAffinityAttributes: asModel(
      json['session_affinity_attributes'],
      SessionAffinityAttributes.fromJson,
    ),
    sessionAffinityTtl: asNum(json['session_affinity_ttl']),
    steeringPolicy: asString(json['steering_policy']),
    ttl: asNum(json['ttl']),
    zoneName: asString(json['zone_name']),
    extra: extraOf(json, _knownKeys),
  );

  /// Controls features that modify the routing of requests to pools and origins
  /// in response to dynamic conditions, such as during the interval between
  /// active health monitoring requests. For example, zero-downtime failover
  /// occurs immediately when an origin becomes unavailable due to HTTP 521, 522,
  /// or 523 response codes. If there is another healthy origin in the same pool,
  /// the request is retried once against this alternate origin.
  final AdaptiveRouting? adaptiveRouting;

  /// A mapping of country codes to a list of pool IDs (ordered by their failover
  /// priority) for the given country. Any country not explicitly defined will
  /// fall back to using the corresponding region_pool mapping if it exists else
  /// to default_pools.
  final Map<String, Object?>? countryPools;
  final String? createdOn;

  /// A list of pool IDs ordered by their failover priority. Pools defined here
  /// are used by default, or when region_pools are not configured for a given
  /// region.
  final List<String>? defaultPools;

  /// Object description.
  final String? description;

  /// Whether to enable (the default) this load balancer.
  final bool? enabled;

  /// The pool ID to use when all other pools are detected as unhealthy.
  final String? fallbackPool;
  final String? id;

  /// Controls location-based steering for non-proxied requests. See
  /// `steering_policy` to learn how steering is affected.
  final LocationStrategy? locationStrategy;
  final String? modifiedOn;

  /// The DNS hostname to associate with your Load Balancer. If this hostname
  /// already exists as a DNS record in Cloudflare's DNS, the Load Balancer will
  /// take precedence and the DNS record will not be used.
  final String? name;

  /// List of networks where Load Balancer or Pool is enabled.
  final List<String>? networks;

  /// An optional list of pool sets, evaluated in array order with first match
  /// wins. Pool sets are independent from the standard steering fields
  /// (`region_pools` / `country_pools` / `pop_pools` / `default_pools` /
  /// `steering_policy` / `random_steering` / `fallback_pool` / `rules`). On a
  /// PATCH, an empty array (`pool_sets: []`) clears all pool sets, while omitting
  /// the field leaves existing pool sets unchanged.
  final List<PoolSet>? poolSets;

  /// Enterprise only: A mapping of Cloudflare PoP identifiers to a list of pool
  /// IDs (ordered by their failover priority) for the PoP (datacenter). Any PoPs
  /// not explicitly defined will fall back to using the corresponding
  /// country_pool, then region_pool mapping if it exists else to default_pools.
  final Map<String, Object?>? popPools;

  /// Whether the hostname should be gray clouded (false) or orange clouded
  /// (true).
  final bool? proxied;

  /// Configures pool weights. - `steering_policy="random"`: A random pool is
  /// selected with probability proportional to pool weights. -
  /// `steering_policy="least_outstanding_requests"`: Use pool weights to scale
  /// each pool's outstanding requests. - `steering_policy="least_connections"`:
  /// Use pool weights to scale each pool's open connections.
  final RandomSteering? randomSteering;

  /// A mapping of region codes to a list of pool IDs (ordered by their failover
  /// priority) for the given region. Any regions not explicitly defined will fall
  /// back to using default_pools.
  final Map<String, Object?>? regionPools;

  /// BETA Field Not General Access: A list of rules for this load balancer to
  /// execute.
  final List<LoadBalancerRulesItem>? rules;

  /// Specifies the type of session affinity the load balancer should use unless
  /// specified as `"none"`. The supported types are: - `"cookie"`: On the first
  /// request to a proxied load balancer, a cookie is generated, encoding
  /// information of which origin the request will be forwarded to. Subsequent
  /// requests, by the same client to the same load balancer, will be sent to the
  /// origin server the cookie encodes, for the duration of the cookie and as long
  /// as the origin server remains healthy. If the cookie has expired or the
  /// origin server is unhealthy, then a new origin server is calculated and used.
  /// - `"ip_cookie"`: Behaves the same as `"cookie"` except the initial origin
  /// selection is stable and based on the client's ip address. - `"header"`: On
  /// the first request to a proxied load balancer, a session key based on the
  /// configured HTTP headers (see `session_affinity_attributes.headers`) is
  /// generated, encoding the request headers used for storing in the load
  /// balancer session state which origin the request will be forwarded to.
  /// Subsequent requests to the load balancer with the same headers will be sent
  /// to the same origin server, for the duration of the session and as long as
  /// the origin server remains healthy. If the session has been idle for the
  /// duration of `session_affinity_ttl` seconds or the origin server is
  /// unhealthy, then a new origin server is calculated and used. See `headers` in
  /// `session_affinity_attributes` for additional required configuration. Allowed
  /// values: `none`, `cookie`, `ip_cookie`, `header`.
  final String? sessionAffinity;

  /// Configures attributes for session affinity.
  final SessionAffinityAttributes? sessionAffinityAttributes;

  /// Time, in seconds, until a client's session expires after being created. Once
  /// the expiry time has been reached, subsequent requests may get sent to a
  /// different origin server. The accepted ranges per `session_affinity` policy
  /// are: - `"cookie"` / `"ip_cookie"`: The current default of 23 hours will be
  /// used unless explicitly set. The accepted range of values is between [1800,
  /// 604800]. - `"header"`: The current default of 1800 seconds will be used
  /// unless explicitly set. The accepted range of values is between [30, 3600].
  /// Note: With session affinity by header, sessions only expire after they
  /// haven't been used for the number of seconds specified.
  final num? sessionAffinityTtl;

  /// Steering Policy for this load balancer. - `"off"`: Use `default_pools`. -
  /// `"geo"`: Use `region_pools`/`country_pools`/`pop_pools`. For non-proxied
  /// requests, the country for `country_pools` is determined by
  /// `location_strategy`. - `"random"`: Select a pool randomly. -
  /// `"dynamic_latency"`: Use round trip time to select the closest pool in
  /// default_pools (requires pool health checks). - `"proximity"`: Use the pools'
  /// latitude and longitude to select the closest pool using the Cloudflare PoP
  /// location for proxied requests or the location determined by
  /// `location_strategy` for non-proxied requests. -
  /// `"least_outstanding_requests"`: Select a pool by taking into consideration
  /// `random_steering` weights, as well as each pool's number of outstanding
  /// requests. Pools with more pending requests are weighted proportionately less
  /// relative to others. - `"least_connections"`: Select a pool by taking into
  /// consideration `random_steering` weights, as well as each pool's number of
  /// open connections. Pools with more open connections are weighted
  /// proportionately less relative to others. Supported for HTTP/1 and HTTP/2
  /// connections. - `""`: Will map to `"geo"` if you use
  /// `region_pools`/`country_pools`/`pop_pools` otherwise `"off"`. Allowed
  /// values: `off`, `geo`, `random`, `dynamic_latency`, `proximity`,
  /// `least_outstanding_requests`, `least_connections`, ``.
  final String? steeringPolicy;

  /// Time to live (TTL) of the DNS entry for the IP address returned by this load
  /// balancer. This only applies to gray-clouded (unproxied) load balancers.
  final num? ttl;
  final String? zoneName;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'adaptive_routing',
    'country_pools',
    'created_on',
    'default_pools',
    'description',
    'enabled',
    'fallback_pool',
    'id',
    'location_strategy',
    'modified_on',
    'name',
    'networks',
    'pool_sets',
    'pop_pools',
    'proxied',
    'random_steering',
    'region_pools',
    'rules',
    'session_affinity',
    'session_affinity_attributes',
    'session_affinity_ttl',
    'steering_policy',
    'ttl',
    'zone_name',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (adaptiveRouting != null) 'adaptive_routing': adaptiveRouting!.toJson(),
    if (countryPools != null) 'country_pools': countryPools!,
    if (createdOn != null) 'created_on': createdOn!,
    if (defaultPools != null) 'default_pools': defaultPools!,
    if (description != null) 'description': description!,
    if (enabled != null) 'enabled': enabled!,
    if (fallbackPool != null) 'fallback_pool': fallbackPool!,
    if (id != null) 'id': id!,
    if (locationStrategy != null)
      'location_strategy': locationStrategy!.toJson(),
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (name != null) 'name': name!,
    if (networks != null) 'networks': networks!,
    if (poolSets != null)
      'pool_sets': poolSets!.map((e) => e.toJson()).toList(),
    if (popPools != null) 'pop_pools': popPools!,
    if (proxied != null) 'proxied': proxied!,
    if (randomSteering != null) 'random_steering': randomSteering!.toJson(),
    if (regionPools != null) 'region_pools': regionPools!,
    if (rules != null) 'rules': rules!.map((e) => e.toJson()).toList(),
    if (sessionAffinity != null) 'session_affinity': sessionAffinity!,
    if (sessionAffinityAttributes != null)
      'session_affinity_attributes': sessionAffinityAttributes!.toJson(),
    if (sessionAffinityTtl != null) 'session_affinity_ttl': sessionAffinityTtl!,
    if (steeringPolicy != null) 'steering_policy': steeringPolicy!,
    if (ttl != null) 'ttl': ttl!,
    if (zoneName != null) 'zone_name': zoneName!,
  };

  LoadBalancer copyWith({
    AdaptiveRouting? adaptiveRouting,
    Map<String, Object?>? countryPools,
    String? createdOn,
    List<String>? defaultPools,
    String? description,
    bool? enabled,
    String? fallbackPool,
    String? id,
    LocationStrategy? locationStrategy,
    String? modifiedOn,
    String? name,
    List<String>? networks,
    List<PoolSet>? poolSets,
    Map<String, Object?>? popPools,
    bool? proxied,
    RandomSteering? randomSteering,
    Map<String, Object?>? regionPools,
    List<LoadBalancerRulesItem>? rules,
    String? sessionAffinity,
    SessionAffinityAttributes? sessionAffinityAttributes,
    num? sessionAffinityTtl,
    String? steeringPolicy,
    num? ttl,
    String? zoneName,
    Map<String, Object?>? extra,
  }) => LoadBalancer(
    adaptiveRouting: adaptiveRouting ?? this.adaptiveRouting,
    countryPools: countryPools ?? this.countryPools,
    createdOn: createdOn ?? this.createdOn,
    defaultPools: defaultPools ?? this.defaultPools,
    description: description ?? this.description,
    enabled: enabled ?? this.enabled,
    fallbackPool: fallbackPool ?? this.fallbackPool,
    id: id ?? this.id,
    locationStrategy: locationStrategy ?? this.locationStrategy,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    name: name ?? this.name,
    networks: networks ?? this.networks,
    poolSets: poolSets ?? this.poolSets,
    popPools: popPools ?? this.popPools,
    proxied: proxied ?? this.proxied,
    randomSteering: randomSteering ?? this.randomSteering,
    regionPools: regionPools ?? this.regionPools,
    rules: rules ?? this.rules,
    sessionAffinity: sessionAffinity ?? this.sessionAffinity,
    sessionAffinityAttributes:
        sessionAffinityAttributes ?? this.sessionAffinityAttributes,
    sessionAffinityTtl: sessionAffinityTtl ?? this.sessionAffinityTtl,
    steeringPolicy: steeringPolicy ?? this.steeringPolicy,
    ttl: ttl ?? this.ttl,
    zoneName: zoneName ?? this.zoneName,
    extra: extra ?? this.extra,
  );
}

/// A rule object containing conditions and overrides for this load balancer to
/// evaluate.
class LoadBalancerRulesItem {
  const LoadBalancerRulesItem({
    this.condition,
    this.disabled,
    this.fixedResponse,
    this.name,
    this.overrides,
    this.priority,
    this.terminates,
    this.extra = const <String, Object?>{},
  });

  factory LoadBalancerRulesItem.fromJson(Map<String, Object?> json) =>
      LoadBalancerRulesItem(
        condition: asString(json['condition']),
        disabled: asBool(json['disabled']),
        fixedResponse: asModel(json['fixed_response'], FixedResponse.fromJson),
        name: asString(json['name']),
        overrides: asModel(json['overrides'], RuleOverrides.fromJson),
        priority: asInt(json['priority']),
        terminates: asBool(json['terminates']),
        extra: extraOf(json, _knownKeys),
      );

  /// The condition expressions to evaluate. If the condition evaluates to true,
  /// the overrides or fixed_response in this rule will be applied. An empty
  /// condition is always true. For more details on condition expressions, please
  /// see
  /// https://developers.cloudflare.com/load-balancing/understand-basics/load-balancing-rules/expressions.
  final String? condition;

  /// Disable this specific rule. It will no longer be evaluated by this load
  /// balancer.
  final bool? disabled;

  /// A collection of fields used to directly respond to the client instead of
  /// routing to a pool. When supplied on a rule, that rule stops further rule
  /// evaluation.
  final FixedResponse? fixedResponse;

  /// Name of this rule. Only used for human readability.
  final String? name;

  /// A collection of overrides to apply when this rule's condition (or a pool
  /// set's `match`) is true. All fields are optional.
  final RuleOverrides? overrides;

  /// The order in which rules should be executed in relation to each other. Lower
  /// values are executed first. Values do not need to be sequential. If all
  /// priorities are omitted or zero, the API assigns priorities based on the
  /// array order of the rules field.
  final int? priority;

  /// If this rule's condition is true, this causes rule evaluation to stop after
  /// processing this rule.
  final bool? terminates;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'condition',
    'disabled',
    'fixed_response',
    'name',
    'overrides',
    'priority',
    'terminates',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (condition != null) 'condition': condition!,
    if (disabled != null) 'disabled': disabled!,
    if (fixedResponse != null) 'fixed_response': fixedResponse!.toJson(),
    if (name != null) 'name': name!,
    if (overrides != null) 'overrides': overrides!.toJson(),
    if (priority != null) 'priority': priority!,
    if (terminates != null) 'terminates': terminates!,
  };

  LoadBalancerRulesItem copyWith({
    String? condition,
    bool? disabled,
    FixedResponse? fixedResponse,
    String? name,
    RuleOverrides? overrides,
    int? priority,
    bool? terminates,
    Map<String, Object?>? extra,
  }) => LoadBalancerRulesItem(
    condition: condition ?? this.condition,
    disabled: disabled ?? this.disabled,
    fixedResponse: fixedResponse ?? this.fixedResponse,
    name: name ?? this.name,
    overrides: overrides ?? this.overrides,
    priority: priority ?? this.priority,
    terminates: terminates ?? this.terminates,
    extra: extra ?? this.extra,
  );
}

/// Configures load shedding policies and percentages for the pool. When mode is
/// omitted, default_percent and session_percent set a fixed percentage of
/// traffic to shed, and target_load and scaling_factor cannot be set. When mode
/// is dynamic, traffic is shed based on load reported by the pool's origins,
/// using target_load and scaling_factor. In that case default_percent and
/// session_percent must be 0 or omitted, session_policy cannot be set, and
/// default_policy must be random or omitted.
class LoadShedding {
  const LoadShedding({
    this.defaultPercent,
    this.defaultPolicy,
    this.mode,
    this.scalingFactor,
    this.sessionPercent,
    this.sessionPolicy,
    this.targetLoad,
    this.extra = const <String, Object?>{},
  });

  factory LoadShedding.fromJson(Map<String, Object?> json) => LoadShedding(
    defaultPercent: asNum(json['default_percent']),
    defaultPolicy: asString(json['default_policy']),
    mode: asString(json['mode']),
    scalingFactor: asNum(json['scaling_factor']),
    sessionPercent: asNum(json['session_percent']),
    sessionPolicy: asString(json['session_policy']),
    targetLoad: asNum(json['target_load']),
    extra: extraOf(json, _knownKeys),
  );

  /// The percent of traffic to shed from the pool, according to the default
  /// policy. Applies to new sessions and traffic without session affinity. Must
  /// be 0 or omitted when mode is dynamic.
  final num? defaultPercent;

  /// The default policy to use when load shedding. A random policy randomly sheds
  /// a given percent of requests. A hash policy computes a hash over the
  /// CF-Connecting-IP address and sheds all requests originating from a percent
  /// of IPs. When mode is dynamic, only random is supported. Allowed values:
  /// `random`, `hash`.
  final String? defaultPolicy;

  /// How the amount of traffic to shed is determined. Omit to shed a fixed
  /// percentage of traffic set by default_percent and session_percent. Set to
  /// dynamic to shed traffic automatically when the load reported by the pool's
  /// origins exceeds target_load. Dynamic load shedding only applies to new
  /// sessions and traffic without session affinity. Dynamic load shedding is
  /// currently in beta. Allowed values: `dynamic`.
  final String? mode;

  /// Controls how aggressively traffic is shed once the pool load exceeds
  /// target_load. Higher values shed more traffic for the same amount of excess
  /// load. Must be greater than 0. Required when mode is dynamic, and cannot be
  /// set otherwise.
  final num? scalingFactor;

  /// The percent of existing sessions to shed from the pool, according to the
  /// session policy. Must be 0 or omitted when mode is dynamic.
  final num? sessionPercent;

  /// Only the hash policy is supported for existing sessions (to avoid
  /// exponential decay). If omitted, hash is used when session_percent is greater
  /// than 0. Cannot be set when mode is dynamic. Allowed values: `hash`.
  final String? sessionPolicy;

  /// The load threshold for the pool. Only used in dynamic mode, and cannot be
  /// set otherwise. Defaults to 0 if omitted, which sheds traffic as soon as the
  /// pool load is above 0, so set it explicitly. Origins report their load as a
  /// non-negative number in the CF-Origin-Load-Factor header of their responses
  /// to HTTP and HTTPS health monitor requests. Cloudflare smooths these values
  /// over time into a pool load and starts shedding traffic when the pool load
  /// exceeds target_load. Use the same units your origins report in the header.
  final num? targetLoad;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'default_percent',
    'default_policy',
    'mode',
    'scaling_factor',
    'session_percent',
    'session_policy',
    'target_load',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (defaultPercent != null) 'default_percent': defaultPercent!,
    if (defaultPolicy != null) 'default_policy': defaultPolicy!,
    if (mode != null) 'mode': mode!,
    if (scalingFactor != null) 'scaling_factor': scalingFactor!,
    if (sessionPercent != null) 'session_percent': sessionPercent!,
    if (sessionPolicy != null) 'session_policy': sessionPolicy!,
    if (targetLoad != null) 'target_load': targetLoad!,
  };

  LoadShedding copyWith({
    num? defaultPercent,
    String? defaultPolicy,
    String? mode,
    num? scalingFactor,
    num? sessionPercent,
    String? sessionPolicy,
    num? targetLoad,
    Map<String, Object?>? extra,
  }) => LoadShedding(
    defaultPercent: defaultPercent ?? this.defaultPercent,
    defaultPolicy: defaultPolicy ?? this.defaultPolicy,
    mode: mode ?? this.mode,
    scalingFactor: scalingFactor ?? this.scalingFactor,
    sessionPercent: sessionPercent ?? this.sessionPercent,
    sessionPolicy: sessionPolicy ?? this.sessionPolicy,
    targetLoad: targetLoad ?? this.targetLoad,
    extra: extra ?? this.extra,
  );
}

/// Controls location-based steering for non-proxied requests. See
/// `steering_policy` to learn how steering is affected.
class LocationStrategy {
  const LocationStrategy({
    this.mode,
    this.preferEcs,
    this.extra = const <String, Object?>{},
  });

  factory LocationStrategy.fromJson(Map<String, Object?> json) =>
      LocationStrategy(
        mode: asString(json['mode']),
        preferEcs: asString(json['prefer_ecs']),
        extra: extraOf(json, _knownKeys),
      );

  /// Determines the authoritative location when ECS is not preferred, does not
  /// exist in the request, or its GeoIP lookup is unsuccessful. - `"pop"`: Use
  /// the Cloudflare PoP location. - `"resolver_ip"`: Use the DNS resolver GeoIP
  /// location. If the GeoIP lookup is unsuccessful, use the Cloudflare PoP
  /// location. Allowed values: `pop`, `resolver_ip`.
  final String? mode;

  /// Whether the EDNS Client Subnet (ECS) GeoIP should be preferred as the
  /// authoritative location. - `"always"`: Always prefer ECS. - `"never"`: Never
  /// prefer ECS. - `"proximity"`: Prefer ECS only when
  /// `steering_policy="proximity"`. - `"geo"`: Prefer ECS only when
  /// `steering_policy="geo"`. Allowed values: `always`, `never`, `proximity`,
  /// `geo`.
  final String? preferEcs;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'mode', 'prefer_ecs'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (mode != null) 'mode': mode!,
    if (preferEcs != null) 'prefer_ecs': preferEcs!,
  };

  LocationStrategy copyWith({
    String? mode,
    String? preferEcs,
    Map<String, Object?>? extra,
  }) => LocationStrategy(
    mode: mode ?? this.mode,
    preferEcs: preferEcs ?? this.preferEcs,
    extra: extra ?? this.extra,
  );
}

/// Determines which requests a pool set applies to. Set `topology` to match by
/// location or `default: true` to match all requests; the two are mutually
/// exclusive. A pool set with no `match` matches all requests.
class Match {
  const Match({
    this.default_,
    this.topology,
    this.extra = const <String, Object?>{},
  });

  factory Match.fromJson(Map<String, Object?> json) => Match(
    default_: asBool(json['default']),
    topology: asModel(json['topology'], TopologyMatch.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// When true, matches every request. Cannot be combined with `topology`.
  final bool? default_;

  /// Matches requests by location. Set any combination of `pops`, `countries`,
  /// and `regions` (at least one is required); a request matches when its value
  /// appears in any populated list (e.g. `regions: ["WNAM"]` with `countries:
  /// ["US"]` matches a request in either WNAM or the US).
  final TopologyMatch? topology;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'default', 'topology'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (default_ != null) 'default': default_!,
    if (topology != null) 'topology': topology!.toJson(),
  };

  Match copyWith({
    bool? default_,
    TopologyMatch? topology,
    Map<String, Object?>? extra,
  }) => Match(
    default_: default_ ?? this.default_,
    topology: topology ?? this.topology,
    extra: extra ?? this.extra,
  );
}

/// List of IDs that will be used when dispatching a notification. IDs for email
/// type will be the email address.
class Mechanisms {
  const Mechanisms({
    this.email,
    this.pagerduty,
    this.webhooks,
    this.extra = const <String, Object?>{},
  });

  factory Mechanisms.fromJson(Map<String, Object?> json) => Mechanisms(
    email: asModelList(json['email'], MechanismsEmailItem.fromJson),
    pagerduty: asModelList(json['pagerduty'], MechanismsPagerdutyItem.fromJson),
    webhooks: asModelList(json['webhooks'], MechanismsWebhooksItem.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  final List<MechanismsEmailItem>? email;
  final List<MechanismsPagerdutyItem>? pagerduty;
  final List<MechanismsWebhooksItem>? webhooks;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'email', 'pagerduty', 'webhooks'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (email != null) 'email': email!.map((e) => e.toJson()).toList(),
    if (pagerduty != null)
      'pagerduty': pagerduty!.map((e) => e.toJson()).toList(),
    if (webhooks != null) 'webhooks': webhooks!.map((e) => e.toJson()).toList(),
  };

  Mechanisms copyWith({
    List<MechanismsEmailItem>? email,
    List<MechanismsPagerdutyItem>? pagerduty,
    List<MechanismsWebhooksItem>? webhooks,
    Map<String, Object?>? extra,
  }) => Mechanisms(
    email: email ?? this.email,
    pagerduty: pagerduty ?? this.pagerduty,
    webhooks: webhooks ?? this.webhooks,
    extra: extra ?? this.extra,
  );
}

class MechanismsEmailItem {
  const MechanismsEmailItem({this.id, this.extra = const <String, Object?>{}});

  factory MechanismsEmailItem.fromJson(Map<String, Object?> json) =>
      MechanismsEmailItem(
        id: asString(json['id']),
        extra: extraOf(json, _knownKeys),
      );

  /// The email address
  final String? id;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
  };

  MechanismsEmailItem copyWith({String? id, Map<String, Object?>? extra}) =>
      MechanismsEmailItem(id: id ?? this.id, extra: extra ?? this.extra);
}

class MechanismsPagerdutyItem {
  const MechanismsPagerdutyItem({
    this.id,
    this.extra = const <String, Object?>{},
  });

  factory MechanismsPagerdutyItem.fromJson(Map<String, Object?> json) =>
      MechanismsPagerdutyItem(
        id: asString(json['id']),
        extra: extraOf(json, _knownKeys),
      );

  /// UUID
  final String? id;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
  };

  MechanismsPagerdutyItem copyWith({String? id, Map<String, Object?>? extra}) =>
      MechanismsPagerdutyItem(id: id ?? this.id, extra: extra ?? this.extra);
}

class MechanismsWebhooksItem {
  const MechanismsWebhooksItem({
    this.id,
    this.extra = const <String, Object?>{},
  });

  factory MechanismsWebhooksItem.fromJson(Map<String, Object?> json) =>
      MechanismsWebhooksItem(
        id: asString(json['id']),
        extra: extraOf(json, _knownKeys),
      );

  /// UUID
  final String? id;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
  };

  MechanismsWebhooksItem copyWith({String? id, Map<String, Object?>? extra}) =>
      MechanismsWebhooksItem(id: id ?? this.id, extra: extra ?? this.extra);
}

/// Configures multi-factor authentication (MFA) settings.
class MfaConfig {
  const MfaConfig({
    this.allowedAuthenticators,
    this.mfaDisabled,
    this.sessionDuration,
    this.extra = const <String, Object?>{},
  });

  factory MfaConfig.fromJson(Map<String, Object?> json) => MfaConfig(
    allowedAuthenticators: asPrimitiveList<String>(
      json['allowed_authenticators'],
      asString,
    ),
    mfaDisabled: asBool(json['mfa_disabled']),
    sessionDuration: asString(json['session_duration']),
    extra: extraOf(json, _knownKeys),
  );

  /// Lists the MFA methods that users can authenticate with.
  final List<String>? allowedAuthenticators;

  /// Indicates whether to disable MFA for this resource. This option is available
  /// at the application and policy level.
  final bool? mfaDisabled;

  /// Defines the duration of an MFA session. Must be in minutes (m) or hours (h).
  /// Minimum: 0m. Maximum: 720h (30 days). Examples:`5m` or `24h`.
  final String? sessionDuration;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'allowed_authenticators',
    'mfa_disabled',
    'session_duration',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (allowedAuthenticators != null)
      'allowed_authenticators': allowedAuthenticators!,
    if (mfaDisabled != null) 'mfa_disabled': mfaDisabled!,
    if (sessionDuration != null) 'session_duration': sessionDuration!,
  };

  MfaConfig copyWith({
    List<String>? allowedAuthenticators,
    bool? mfaDisabled,
    String? sessionDuration,
    Map<String, Object?>? extra,
  }) => MfaConfig(
    allowedAuthenticators: allowedAuthenticators ?? this.allowedAuthenticators,
    mfaDisabled: mfaDisabled ?? this.mfaDisabled,
    sessionDuration: sessionDuration ?? this.sessionDuration,
    extra: extra ?? this.extra,
  );
}

class MigrationStep {
  const MigrationStep({
    this.deletedClasses,
    this.newClasses,
    this.newSqliteClasses,
    this.renamedClasses,
    this.transferredClasses,
    this.extra = const <String, Object?>{},
  });

  factory MigrationStep.fromJson(Map<String, Object?> json) => MigrationStep(
    deletedClasses: asPrimitiveList<String>(json['deleted_classes'], asString),
    newClasses: asPrimitiveList<String>(json['new_classes'], asString),
    newSqliteClasses: asPrimitiveList<String>(
      json['new_sqlite_classes'],
      asString,
    ),
    renamedClasses: asModelList(
      json['renamed_classes'],
      MigrationStepRenamedClassesItem.fromJson,
    ),
    transferredClasses: asModelList(
      json['transferred_classes'],
      MigrationStepTransferredClassesItem.fromJson,
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// A list of classes to delete Durable Object namespaces from.
  final List<String>? deletedClasses;

  /// A list of classes to create Durable Object namespaces from.
  final List<String>? newClasses;

  /// A list of classes to create Durable Object namespaces with SQLite from.
  final List<String>? newSqliteClasses;

  /// A list of classes with Durable Object namespaces that were renamed.
  final List<MigrationStepRenamedClassesItem>? renamedClasses;

  /// A list of transfers for Durable Object namespaces from a different Worker
  /// and class to a class defined in this Worker.
  final List<MigrationStepTransferredClassesItem>? transferredClasses;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'deleted_classes',
    'new_classes',
    'new_sqlite_classes',
    'renamed_classes',
    'transferred_classes',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (deletedClasses != null) 'deleted_classes': deletedClasses!,
    if (newClasses != null) 'new_classes': newClasses!,
    if (newSqliteClasses != null) 'new_sqlite_classes': newSqliteClasses!,
    if (renamedClasses != null)
      'renamed_classes': renamedClasses!.map((e) => e.toJson()).toList(),
    if (transferredClasses != null)
      'transferred_classes': transferredClasses!
          .map((e) => e.toJson())
          .toList(),
  };

  MigrationStep copyWith({
    List<String>? deletedClasses,
    List<String>? newClasses,
    List<String>? newSqliteClasses,
    List<MigrationStepRenamedClassesItem>? renamedClasses,
    List<MigrationStepTransferredClassesItem>? transferredClasses,
    Map<String, Object?>? extra,
  }) => MigrationStep(
    deletedClasses: deletedClasses ?? this.deletedClasses,
    newClasses: newClasses ?? this.newClasses,
    newSqliteClasses: newSqliteClasses ?? this.newSqliteClasses,
    renamedClasses: renamedClasses ?? this.renamedClasses,
    transferredClasses: transferredClasses ?? this.transferredClasses,
    extra: extra ?? this.extra,
  );
}

class MigrationStepRenamedClassesItem {
  const MigrationStepRenamedClassesItem({
    this.from,
    this.to,
    this.extra = const <String, Object?>{},
  });

  factory MigrationStepRenamedClassesItem.fromJson(Map<String, Object?> json) =>
      MigrationStepRenamedClassesItem(
        from: asString(json['from']),
        to: asString(json['to']),
        extra: extraOf(json, _knownKeys),
      );

  final String? from;
  final String? to;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'from', 'to'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (from != null) 'from': from!,
    if (to != null) 'to': to!,
  };

  MigrationStepRenamedClassesItem copyWith({
    String? from,
    String? to,
    Map<String, Object?>? extra,
  }) => MigrationStepRenamedClassesItem(
    from: from ?? this.from,
    to: to ?? this.to,
    extra: extra ?? this.extra,
  );
}

class MigrationStepTransferredClassesItem {
  const MigrationStepTransferredClassesItem({
    this.from,
    this.fromScript,
    this.to,
    this.extra = const <String, Object?>{},
  });

  factory MigrationStepTransferredClassesItem.fromJson(
    Map<String, Object?> json,
  ) => MigrationStepTransferredClassesItem(
    from: asString(json['from']),
    fromScript: asString(json['from_script']),
    to: asString(json['to']),
    extra: extraOf(json, _knownKeys),
  );

  final String? from;
  final String? fromScript;
  final String? to;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'from', 'from_script', 'to'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (from != null) 'from': from!,
    if (fromScript != null) 'from_script': fromScript!,
    if (to != null) 'to': to!,
  };

  MigrationStepTransferredClassesItem copyWith({
    String? from,
    String? fromScript,
    String? to,
    Map<String, Object?>? extra,
  }) => MigrationStepTransferredClassesItem(
    from: from ?? this.from,
    fromScript: fromScript ?? this.fromScript,
    to: to ?? this.to,
    extra: extra ?? this.extra,
  );
}

class Monitor {
  const Monitor({
    this.allowInsecure,
    this.consecutiveDown,
    this.consecutiveUp,
    this.description,
    this.expectedBody,
    this.expectedCodes,
    this.followRedirects,
    this.header,
    this.interval,
    this.method,
    this.path,
    this.port,
    this.probeZone,
    this.retries,
    this.timeout,
    this.type_,
    this.createdOn,
    this.id,
    this.modifiedOn,
    this.extra = const <String, Object?>{},
  });

  factory Monitor.fromJson(Map<String, Object?> json) => Monitor(
    allowInsecure: asBool(json['allow_insecure']),
    consecutiveDown: asInt(json['consecutive_down']),
    consecutiveUp: asInt(json['consecutive_up']),
    description: asString(json['description']),
    expectedBody: asString(json['expected_body']),
    expectedCodes: asString(json['expected_codes']),
    followRedirects: asBool(json['follow_redirects']),
    header: asMap(json['header']),
    interval: asInt(json['interval']),
    method: asString(json['method']),
    path: asString(json['path']),
    port: asInt(json['port']),
    probeZone: asString(json['probe_zone']),
    retries: asInt(json['retries']),
    timeout: asInt(json['timeout']),
    type_: asString(json['type']),
    createdOn: asString(json['created_on']),
    id: asString(json['id']),
    modifiedOn: asString(json['modified_on']),
    extra: extraOf(json, _knownKeys),
  );

  /// Do not validate the certificate when monitor use HTTPS. This parameter is
  /// currently only valid for HTTP and HTTPS monitors.
  final bool? allowInsecure;

  /// To be marked unhealthy the monitored origin must fail this healthcheck N
  /// consecutive times.
  final int? consecutiveDown;

  /// To be marked healthy the monitored origin must pass this healthcheck N
  /// consecutive times.
  final int? consecutiveUp;

  /// Object description.
  final String? description;

  /// A case-insensitive sub-string to look for in the response body. If this
  /// string is not found, the origin will be marked as unhealthy. This parameter
  /// is only valid for HTTP and HTTPS monitors.
  final String? expectedBody;

  /// The expected HTTP response code or code range of the health check. This
  /// parameter is only valid for HTTP and HTTPS monitors.
  final String? expectedCodes;

  /// Follow redirects if returned by the origin. This parameter is only valid for
  /// HTTP and HTTPS monitors.
  final bool? followRedirects;

  /// The HTTP request headers to send in the health check. It is recommended you
  /// set a Host header by default. The User-Agent header cannot be overridden.
  /// This parameter is only valid for HTTP and HTTPS monitors.
  final Map<String, Object?>? header;

  /// The interval between each health check. Shorter intervals may improve
  /// failover time, but will increase load on the origins as we check from
  /// multiple locations.
  final int? interval;

  /// The method to use for the health check. This defaults to 'GET' for
  /// HTTP/HTTPS based checks and 'connection_established' for TCP based health
  /// checks.
  final String? method;

  /// The endpoint path you want to conduct a health check against. This parameter
  /// is only valid for HTTP and HTTPS monitors.
  final String? path;

  /// The port number to connect to for the health check. Required for TCP, UDP,
  /// and SMTP checks. HTTP and HTTPS checks should only define the port when
  /// using a non-standard port (HTTP: default 80, HTTPS: default 443).
  final int? port;

  /// Assign this monitor to emulate the specified zone while probing. This
  /// parameter is only valid for HTTP and HTTPS monitors.
  final String? probeZone;

  /// The number of retries to attempt in case of a timeout before marking the
  /// origin as unhealthy. Retries are attempted immediately.
  final int? retries;

  /// The timeout (in seconds) before marking the health check as failed.
  final int? timeout;

  /// The protocol to use for the health check. Currently supported protocols are
  /// 'HTTP','HTTPS', 'TCP', 'ICMP-PING', 'UDP-ICMP', and 'SMTP'. Allowed values:
  /// `http`, `https`, `tcp`, `udp_icmp`, `icmp_ping`, `smtp`.
  final String? type_;
  final String? createdOn;
  final String? id;
  final String? modifiedOn;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'allow_insecure',
    'consecutive_down',
    'consecutive_up',
    'description',
    'expected_body',
    'expected_codes',
    'follow_redirects',
    'header',
    'interval',
    'method',
    'path',
    'port',
    'probe_zone',
    'retries',
    'timeout',
    'type',
    'created_on',
    'id',
    'modified_on',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (allowInsecure != null) 'allow_insecure': allowInsecure!,
    if (consecutiveDown != null) 'consecutive_down': consecutiveDown!,
    if (consecutiveUp != null) 'consecutive_up': consecutiveUp!,
    if (description != null) 'description': description!,
    if (expectedBody != null) 'expected_body': expectedBody!,
    if (expectedCodes != null) 'expected_codes': expectedCodes!,
    if (followRedirects != null) 'follow_redirects': followRedirects!,
    if (header != null) 'header': header!,
    if (interval != null) 'interval': interval!,
    if (method != null) 'method': method!,
    if (path != null) 'path': path!,
    if (port != null) 'port': port!,
    if (probeZone != null) 'probe_zone': probeZone!,
    if (retries != null) 'retries': retries!,
    if (timeout != null) 'timeout': timeout!,
    if (type_ != null) 'type': type_!,
    if (createdOn != null) 'created_on': createdOn!,
    if (id != null) 'id': id!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
  };

  Monitor copyWith({
    bool? allowInsecure,
    int? consecutiveDown,
    int? consecutiveUp,
    String? description,
    String? expectedBody,
    String? expectedCodes,
    bool? followRedirects,
    Map<String, Object?>? header,
    int? interval,
    String? method,
    String? path,
    int? port,
    String? probeZone,
    int? retries,
    int? timeout,
    String? type_,
    String? createdOn,
    String? id,
    String? modifiedOn,
    Map<String, Object?>? extra,
  }) => Monitor(
    allowInsecure: allowInsecure ?? this.allowInsecure,
    consecutiveDown: consecutiveDown ?? this.consecutiveDown,
    consecutiveUp: consecutiveUp ?? this.consecutiveUp,
    description: description ?? this.description,
    expectedBody: expectedBody ?? this.expectedBody,
    expectedCodes: expectedCodes ?? this.expectedCodes,
    followRedirects: followRedirects ?? this.followRedirects,
    header: header ?? this.header,
    interval: interval ?? this.interval,
    method: method ?? this.method,
    path: path ?? this.path,
    port: port ?? this.port,
    probeZone: probeZone ?? this.probeZone,
    retries: retries ?? this.retries,
    timeout: timeout ?? this.timeout,
    type_: type_ ?? this.type_,
    createdOn: createdOn ?? this.createdOn,
    id: id ?? this.id,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    extra: extra ?? this.extra,
  );
}

class Namespace {
  const Namespace({
    this.id,
    this.jurisdiction,
    this.mode,
    this.supportsUrlEncoding,
    this.title,
    this.extra = const <String, Object?>{},
  });

  factory Namespace.fromJson(Map<String, Object?> json) => Namespace(
    id: asString(json['id']),
    jurisdiction: asString(json['jurisdiction']),
    mode: asString(json['mode']),
    supportsUrlEncoding: asBool(json['supports_url_encoding']),
    title: asString(json['title']),
    extra: extraOf(json, _knownKeys),
  );

  /// ID of the Workers KV namespace.
  final String? id;

  /// Specify the jurisdiction to restrict the KV namespace to durably store data
  /// within. Can only be set at namespace creation time. Allowed values: `eu`,
  /// `fedramp`, `us`.
  final String? jurisdiction;

  /// The mode of the Workers KV namespace. Specify `instant` when creating a
  /// namespace to create a KV Instant namespace. Omit this field when creating a
  /// namespace to create a classic namespace. Currently, `instant` is the only
  /// supported explicit value. Allowed values: `instant`.
  final String? mode;

  /// True if keys written on the URL will be URL-decoded before storing. For
  /// example, if set to "true", a key written on the URL as "%3F" will be stored
  /// as "?".
  final bool? supportsUrlEncoding;

  /// Human-readable string name for a Workers KV namespace.
  final String? title;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'id',
    'jurisdiction',
    'mode',
    'supports_url_encoding',
    'title',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
    if (jurisdiction != null) 'jurisdiction': jurisdiction!,
    if (mode != null) 'mode': mode!,
    if (supportsUrlEncoding != null)
      'supports_url_encoding': supportsUrlEncoding!,
    if (title != null) 'title': title!,
  };

  Namespace copyWith({
    String? id,
    String? jurisdiction,
    String? mode,
    bool? supportsUrlEncoding,
    String? title,
    Map<String, Object?>? extra,
  }) => Namespace(
    id: id ?? this.id,
    jurisdiction: jurisdiction ?? this.jurisdiction,
    mode: mode ?? this.mode,
    supportsUrlEncoding: supportsUrlEncoding ?? this.supportsUrlEncoding,
    title: title ?? this.title,
    extra: extra ?? this.extra,
  );
}

/// Filter pool and origin health notifications by resource type or health
/// status. Use null to reset.
class NotificationFilter {
  const NotificationFilter({
    this.origin,
    this.pool,
    this.extra = const <String, Object?>{},
  });

  factory NotificationFilter.fromJson(Map<String, Object?> json) =>
      NotificationFilter(
        origin: asModel(json['origin'], FilterOptions.fromJson),
        pool: asModel(json['pool'], FilterOptions.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// Filter options for a particular resource type (pool or origin). Use null to
  /// reset.
  final FilterOptions? origin;

  /// Filter options for a particular resource type (pool or origin). Use null to
  /// reset.
  final FilterOptions? pool;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'origin', 'pool'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (origin != null) 'origin': origin!.toJson(),
    if (pool != null) 'pool': pool!.toJson(),
  };

  NotificationFilter copyWith({
    FilterOptions? origin,
    FilterOptions? pool,
    Map<String, Object?>? extra,
  }) => NotificationFilter(
    origin: origin ?? this.origin,
    pool: pool ?? this.pool,
    extra: extra ?? this.extra,
  );
}

/// **Beta:** Optional configuration for managing an OAuth authorization flow
/// controlled by Access. When set, Access will act as the OAuth authorization
/// server for this application. Only compatible with OAuth clients that support
/// [RFC 8707](https://datatracker.ietf.org/doc/html/rfc8707) (Resource
/// Indicators for OAuth 2.0). This feature is currently in beta.
class OauthConfiguration {
  const OauthConfiguration({
    this.deviceAuthorization,
    this.dynamicClientRegistration,
    this.enabled,
    this.grant,
    this.extra = const <String, Object?>{},
  });

  factory OauthConfiguration.fromJson(Map<String, Object?> json) =>
      OauthConfiguration(
        deviceAuthorization: asModel(
          json['device_authorization'],
          OauthConfigurationDeviceAuthorization.fromJson,
        ),
        dynamicClientRegistration: asModel(
          json['dynamic_client_registration'],
          OauthConfigurationDynamicClientRegistration.fromJson,
        ),
        enabled: asBool(json['enabled']),
        grant: asModel(json['grant'], OauthConfigurationGrant.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// Settings for the OAuth 2.0 Device Authorization Grant ([RFC
  /// 8628](https://datatracker.ietf.org/doc/html/rfc8628)), which lets
  /// input-constrained devices and command-line tools obtain tokens by having the
  /// user approve the request on another device.
  final OauthConfigurationDeviceAuthorization? deviceAuthorization;

  /// Settings for OAuth dynamic client registration.
  final OauthConfigurationDynamicClientRegistration? dynamicClientRegistration;

  /// Whether the OAuth configuration is enabled for this application. When set to
  /// `false`, Access will not handle OAuth for this application. Defaults to
  /// `true` if omitted.
  final bool? enabled;

  /// Settings for OAuth grant behavior.
  final OauthConfigurationGrant? grant;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'device_authorization',
    'dynamic_client_registration',
    'enabled',
    'grant',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (deviceAuthorization != null)
      'device_authorization': deviceAuthorization!.toJson(),
    if (dynamicClientRegistration != null)
      'dynamic_client_registration': dynamicClientRegistration!.toJson(),
    if (enabled != null) 'enabled': enabled!,
    if (grant != null) 'grant': grant!.toJson(),
  };

  OauthConfiguration copyWith({
    OauthConfigurationDeviceAuthorization? deviceAuthorization,
    OauthConfigurationDynamicClientRegistration? dynamicClientRegistration,
    bool? enabled,
    OauthConfigurationGrant? grant,
    Map<String, Object?>? extra,
  }) => OauthConfiguration(
    deviceAuthorization: deviceAuthorization ?? this.deviceAuthorization,
    dynamicClientRegistration:
        dynamicClientRegistration ?? this.dynamicClientRegistration,
    enabled: enabled ?? this.enabled,
    grant: grant ?? this.grant,
    extra: extra ?? this.extra,
  );
}

/// Settings for the OAuth 2.0 Device Authorization Grant ([RFC
/// 8628](https://datatracker.ietf.org/doc/html/rfc8628)), which lets
/// input-constrained devices and command-line tools obtain tokens by having the
/// user approve the request on another device.
class OauthConfigurationDeviceAuthorization {
  const OauthConfigurationDeviceAuthorization({
    this.enabled,
    this.extra = const <String, Object?>{},
  });

  factory OauthConfigurationDeviceAuthorization.fromJson(
    Map<String, Object?> json,
  ) => OauthConfigurationDeviceAuthorization(
    enabled: asBool(json['enabled']),
    extra: extraOf(json, _knownKeys),
  );

  /// Whether clients can use the device authorization grant for this application.
  /// Has no effect when the OAuth configuration is disabled. Defaults to `false`
  /// if omitted.
  final bool? enabled;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'enabled'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
  };

  OauthConfigurationDeviceAuthorization copyWith({
    bool? enabled,
    Map<String, Object?>? extra,
  }) => OauthConfigurationDeviceAuthorization(
    enabled: enabled ?? this.enabled,
    extra: extra ?? this.extra,
  );
}

/// Settings for OAuth dynamic client registration.
class OauthConfigurationDynamicClientRegistration {
  const OauthConfigurationDynamicClientRegistration({
    this.allowAnyOnLocalhost,
    this.allowAnyOnLoopback,
    this.allowedUris,
    this.enabled,
    this.extra = const <String, Object?>{},
  });

  factory OauthConfigurationDynamicClientRegistration.fromJson(
    Map<String, Object?> json,
  ) => OauthConfigurationDynamicClientRegistration(
    allowAnyOnLocalhost: asBool(json['allow_any_on_localhost']),
    allowAnyOnLoopback: asBool(json['allow_any_on_loopback']),
    allowedUris: asPrimitiveList<String>(json['allowed_uris'], asString),
    enabled: asBool(json['enabled']),
    extra: extraOf(json, _knownKeys),
  );

  /// Allows any client with redirect URIs on localhost.
  final bool? allowAnyOnLocalhost;

  /// Allows any client with redirect URIs on 127.0.0.1.
  final bool? allowAnyOnLoopback;

  /// The URIs that are allowed as redirect URIs for dynamically registered
  /// clients. HTTP and HTTPS paths may end in `/*` to match all sub-paths.
  /// Custom-scheme URIs must be explicitly configured and match exactly.
  final List<String>? allowedUris;

  /// Whether dynamic client registration is enabled.
  final bool? enabled;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'allow_any_on_localhost',
    'allow_any_on_loopback',
    'allowed_uris',
    'enabled',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (allowAnyOnLocalhost != null)
      'allow_any_on_localhost': allowAnyOnLocalhost!,
    if (allowAnyOnLoopback != null)
      'allow_any_on_loopback': allowAnyOnLoopback!,
    if (allowedUris != null) 'allowed_uris': allowedUris!,
    if (enabled != null) 'enabled': enabled!,
  };

  OauthConfigurationDynamicClientRegistration copyWith({
    bool? allowAnyOnLocalhost,
    bool? allowAnyOnLoopback,
    List<String>? allowedUris,
    bool? enabled,
    Map<String, Object?>? extra,
  }) => OauthConfigurationDynamicClientRegistration(
    allowAnyOnLocalhost: allowAnyOnLocalhost ?? this.allowAnyOnLocalhost,
    allowAnyOnLoopback: allowAnyOnLoopback ?? this.allowAnyOnLoopback,
    allowedUris: allowedUris ?? this.allowedUris,
    enabled: enabled ?? this.enabled,
    extra: extra ?? this.extra,
  );
}

/// Settings for OAuth grant behavior.
class OauthConfigurationGrant {
  const OauthConfigurationGrant({
    this.accessTokenLifetime,
    this.sessionDuration,
    this.extra = const <String, Object?>{},
  });

  factory OauthConfigurationGrant.fromJson(Map<String, Object?> json) =>
      OauthConfigurationGrant(
        accessTokenLifetime: asString(json['access_token_lifetime']),
        sessionDuration: asString(json['session_duration']),
        extra: extraOf(json, _knownKeys),
      );

  /// The lifetime of the access token. Must be in the format `300ms` or `2h45m`.
  /// Valid time units are ns, us (or µs), ms, s, m, h.
  final String? accessTokenLifetime;

  /// The duration of the OAuth session. Must be in the format `300ms` or `2h45m`.
  /// Valid time units are ns, us (or µs), ms, s, m, h.
  final String? sessionDuration;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'access_token_lifetime',
    'session_duration',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (accessTokenLifetime != null)
      'access_token_lifetime': accessTokenLifetime!,
    if (sessionDuration != null) 'session_duration': sessionDuration!,
  };

  OauthConfigurationGrant copyWith({
    String? accessTokenLifetime,
    String? sessionDuration,
    Map<String, Object?>? extra,
  }) => OauthConfigurationGrant(
    accessTokenLifetime: accessTokenLifetime ?? this.accessTokenLifetime,
    sessionDuration: sessionDuration ?? this.sessionDuration,
    extra: extra ?? this.extra,
  );
}

/// Observability settings for the Worker.
class Observability2 {
  const Observability2({
    this.enabled,
    this.headSamplingRate,
    this.issues,
    this.logs,
    this.redactQueryString,
    this.traces,
    this.extra = const <String, Object?>{},
  });

  factory Observability2.fromJson(Map<String, Object?> json) => Observability2(
    enabled: asBool(json['enabled']),
    headSamplingRate: asNum(json['head_sampling_rate']),
    issues: asModel(json['issues'], Observability2Issues.fromJson),
    logs: asModel(json['logs'], Observability2Logs.fromJson),
    redactQueryString: asBool(json['redact_query_string']),
    traces: asModel(json['traces'], Observability2Traces.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// Whether observability is enabled for the Worker.
  final bool? enabled;

  /// The sampling rate for incoming requests. From 0 to 1 (1 = 100%, 0.1 = 10%).
  /// Default is 1.
  final num? headSamplingRate;

  /// Real-time Issues settings for the Worker.
  final Observability2Issues? issues;

  /// Log settings for the Worker.
  final Observability2Logs? logs;

  /// Whether query strings are removed from request URLs in logs and traces.
  final bool? redactQueryString;

  /// Trace settings for the Worker.
  final Observability2Traces? traces;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'enabled',
    'head_sampling_rate',
    'issues',
    'logs',
    'redact_query_string',
    'traces',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
    if (headSamplingRate != null) 'head_sampling_rate': headSamplingRate!,
    if (issues != null) 'issues': issues!.toJson(),
    if (logs != null) 'logs': logs!.toJson(),
    if (redactQueryString != null) 'redact_query_string': redactQueryString!,
    if (traces != null) 'traces': traces!.toJson(),
  };

  Observability2 copyWith({
    bool? enabled,
    num? headSamplingRate,
    Observability2Issues? issues,
    Observability2Logs? logs,
    bool? redactQueryString,
    Observability2Traces? traces,
    Map<String, Object?>? extra,
  }) => Observability2(
    enabled: enabled ?? this.enabled,
    headSamplingRate: headSamplingRate ?? this.headSamplingRate,
    issues: issues ?? this.issues,
    logs: logs ?? this.logs,
    redactQueryString: redactQueryString ?? this.redactQueryString,
    traces: traces ?? this.traces,
    extra: extra ?? this.extra,
  );
}

/// Real-time Issues settings for the Worker.
class Observability2Issues {
  const Observability2Issues({
    this.enabled,
    this.extra = const <String, Object?>{},
  });

  factory Observability2Issues.fromJson(Map<String, Object?> json) =>
      Observability2Issues(
        enabled: asBool(json['enabled']),
        extra: extraOf(json, _knownKeys),
      );

  /// Whether real-time Issues are enabled for the Worker.
  final bool? enabled;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'enabled'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
  };

  Observability2Issues copyWith({bool? enabled, Map<String, Object?>? extra}) =>
      Observability2Issues(
        enabled: enabled ?? this.enabled,
        extra: extra ?? this.extra,
      );
}

/// Log settings for the Worker.
class Observability2Logs {
  const Observability2Logs({
    this.destinations,
    this.enabled,
    this.headSamplingRate,
    this.invocationLogs,
    this.persist,
    this.extra = const <String, Object?>{},
  });

  factory Observability2Logs.fromJson(Map<String, Object?> json) =>
      Observability2Logs(
        destinations: asPrimitiveList<String>(json['destinations'], asString),
        enabled: asBool(json['enabled']),
        headSamplingRate: asNum(json['head_sampling_rate']),
        invocationLogs: asBool(json['invocation_logs']),
        persist: asBool(json['persist']),
        extra: extraOf(json, _knownKeys),
      );

  /// A list of destinations where logs will be exported to.
  final List<String>? destinations;

  /// Whether logs are enabled for the Worker.
  final bool? enabled;

  /// The sampling rate for logs. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is 1.
  final num? headSamplingRate;

  /// Whether [invocation
  /// logs](https://developers.cloudflare.com/workers/observability/logs/workers-logs/#invocation-logs)
  /// are enabled for the Worker.
  final bool? invocationLogs;

  /// Whether log persistence is enabled for the Worker.
  final bool? persist;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'destinations',
    'enabled',
    'head_sampling_rate',
    'invocation_logs',
    'persist',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (destinations != null) 'destinations': destinations!,
    if (enabled != null) 'enabled': enabled!,
    if (headSamplingRate != null) 'head_sampling_rate': headSamplingRate!,
    if (invocationLogs != null) 'invocation_logs': invocationLogs!,
    if (persist != null) 'persist': persist!,
  };

  Observability2Logs copyWith({
    List<String>? destinations,
    bool? enabled,
    num? headSamplingRate,
    bool? invocationLogs,
    bool? persist,
    Map<String, Object?>? extra,
  }) => Observability2Logs(
    destinations: destinations ?? this.destinations,
    enabled: enabled ?? this.enabled,
    headSamplingRate: headSamplingRate ?? this.headSamplingRate,
    invocationLogs: invocationLogs ?? this.invocationLogs,
    persist: persist ?? this.persist,
    extra: extra ?? this.extra,
  );
}

/// Trace settings for the Worker.
class Observability2Traces {
  const Observability2Traces({
    this.destinations,
    this.enabled,
    this.headSamplingRate,
    this.persist,
    this.propagationPolicy,
    this.extra = const <String, Object?>{},
  });

  factory Observability2Traces.fromJson(Map<String, Object?> json) =>
      Observability2Traces(
        destinations: asPrimitiveList<String>(json['destinations'], asString),
        enabled: asBool(json['enabled']),
        headSamplingRate: asNum(json['head_sampling_rate']),
        persist: asBool(json['persist']),
        propagationPolicy: asString(json['propagation_policy']),
        extra: extraOf(json, _knownKeys),
      );

  /// A list of destinations where traces will be exported to.
  final List<String>? destinations;

  /// Whether traces are enabled for the Worker.
  final bool? enabled;

  /// The sampling rate for traces. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is
  /// 1.
  final num? headSamplingRate;

  /// Whether trace persistence is enabled for the Worker.
  final bool? persist;

  /// Controls how inbound trace context (traceparent/tracestate) headers on
  /// incoming requests are handled. "authenticated" honors inbound trace context
  /// only when accompanied by a valid trace auth token. "accept" unconditionally
  /// accepts inbound trace context. Requires the trace propagation feature to be
  /// enabled. Returns null when the trace propagation feature is not enabled for
  /// the account. Allowed values: `authenticated`, `accept`, `null`.
  final String? propagationPolicy;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'destinations',
    'enabled',
    'head_sampling_rate',
    'persist',
    'propagation_policy',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (destinations != null) 'destinations': destinations!,
    if (enabled != null) 'enabled': enabled!,
    if (headSamplingRate != null) 'head_sampling_rate': headSamplingRate!,
    if (persist != null) 'persist': persist!,
    if (propagationPolicy != null) 'propagation_policy': propagationPolicy!,
  };

  Observability2Traces copyWith({
    List<String>? destinations,
    bool? enabled,
    num? headSamplingRate,
    bool? persist,
    String? propagationPolicy,
    Map<String, Object?>? extra,
  }) => Observability2Traces(
    destinations: destinations ?? this.destinations,
    enabled: enabled ?? this.enabled,
    headSamplingRate: headSamplingRate ?? this.headSamplingRate,
    persist: persist ?? this.persist,
    propagationPolicy: propagationPolicy ?? this.propagationPolicy,
    extra: extra ?? this.extra,
  );
}

class Organization {
  const Organization({
    this.id,
    this.name,
    this.permissions,
    this.roles,
    this.status,
    this.extra = const <String, Object?>{},
  });

  factory Organization.fromJson(Map<String, Object?> json) => Organization(
    id: asString(json['id']),
    name: asString(json['name']),
    permissions: asPrimitiveList<String>(json['permissions'], asString),
    roles: asPrimitiveList<String>(json['roles'], asString),
    status: asString(json['status']),
    extra: extraOf(json, _knownKeys),
  );

  /// Identifier
  final String? id;

  /// Organization name.
  final String? name;

  /// Access permissions for this User.
  final List<String>? permissions;

  /// List of roles that a user has within an organization.
  final List<String>? roles;

  /// Whether the user is a member of the organization or has an invitation
  /// pending. Allowed values: `member`, `invited`.
  final String? status;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'id',
    'name',
    'permissions',
    'roles',
    'status',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
    if (name != null) 'name': name!,
    if (permissions != null) 'permissions': permissions!,
    if (roles != null) 'roles': roles!,
    if (status != null) 'status': status!,
  };

  Organization copyWith({
    String? id,
    String? name,
    List<String>? permissions,
    List<String>? roles,
    String? status,
    Map<String, Object?>? extra,
  }) => Organization(
    id: id ?? this.id,
    name: name ?? this.name,
    permissions: permissions ?? this.permissions,
    roles: roles ?? this.roles,
    status: status ?? this.status,
    extra: extra ?? this.extra,
  );
}

class Origin {
  const Origin({
    this.address,
    this.disabledAt,
    this.enabled,
    this.flattenCname,
    this.header,
    this.name,
    this.port,
    this.virtualNetworkId,
    this.weight,
    this.extra = const <String, Object?>{},
  });

  factory Origin.fromJson(Map<String, Object?> json) => Origin(
    address: asString(json['address']),
    disabledAt: asString(json['disabled_at']),
    enabled: asBool(json['enabled']),
    flattenCname: asBool(json['flatten_cname']),
    header: asModel(json['header'], SchemasHeader.fromJson),
    name: asString(json['name']),
    port: asInt(json['port']),
    virtualNetworkId: asString(json['virtual_network_id']),
    weight: asNum(json['weight']),
    extra: extraOf(json, _knownKeys),
  );

  /// The IP address (IPv4 or IPv6) of the origin, or its publicly addressable
  /// hostname. Hostnames entered here should resolve directly to the origin, and
  /// not be a hostname proxied by Cloudflare. To set an internal/reserved
  /// address, virtual_network_id must also be set.
  final String? address;

  /// This field shows up only if the origin is disabled. This field is set with
  /// the time the origin was disabled.
  final String? disabledAt;

  /// Whether to enable (the default) this origin within the pool. Disabled
  /// origins will not receive traffic and are excluded from health checks. The
  /// origin will only be disabled for the current pool.
  final bool? enabled;

  /// Whether to flatten CNAME records for this origin, resolving them to A/AAAA
  /// records before returning to the client. When true (the default), the
  /// director resolves CNAME addresses to their underlying A/AAAA records. When
  /// false, the origin address is returned as a raw CNAME record without
  /// resolution. This setting mirrors the DNS API record flatten_cname setting.
  final bool? flattenCname;

  /// The request header is used to pass additional information with an HTTP
  /// request. Currently supported header is 'Host'.
  final SchemasHeader? header;

  /// A human-identifiable name for the origin.
  final String? name;

  /// The port for upstream connections. A value of 0 means the default port for
  /// the protocol will be used.
  final int? port;

  /// The virtual network subnet ID the origin belongs in. Virtual network must
  /// also belong to the account.
  final String? virtualNetworkId;

  /// The weight of this origin relative to other origins in the pool. Based on
  /// the configured weight the total traffic is distributed among origins within
  /// the pool. - `origin_steering.policy="least_outstanding_requests"`: Use
  /// weight to scale the origin's outstanding requests. -
  /// `origin_steering.policy="least_connections"`: Use weight to scale the
  /// origin's open connections.
  final num? weight;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'address',
    'disabled_at',
    'enabled',
    'flatten_cname',
    'header',
    'name',
    'port',
    'virtual_network_id',
    'weight',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (address != null) 'address': address!,
    if (disabledAt != null) 'disabled_at': disabledAt!,
    if (enabled != null) 'enabled': enabled!,
    if (flattenCname != null) 'flatten_cname': flattenCname!,
    if (header != null) 'header': header!.toJson(),
    if (name != null) 'name': name!,
    if (port != null) 'port': port!,
    if (virtualNetworkId != null) 'virtual_network_id': virtualNetworkId!,
    if (weight != null) 'weight': weight!,
  };

  Origin copyWith({
    String? address,
    String? disabledAt,
    bool? enabled,
    bool? flattenCname,
    SchemasHeader? header,
    String? name,
    int? port,
    String? virtualNetworkId,
    num? weight,
    Map<String, Object?>? extra,
  }) => Origin(
    address: address ?? this.address,
    disabledAt: disabledAt ?? this.disabledAt,
    enabled: enabled ?? this.enabled,
    flattenCname: flattenCname ?? this.flattenCname,
    header: header ?? this.header,
    name: name ?? this.name,
    port: port ?? this.port,
    virtualNetworkId: virtualNetworkId ?? this.virtualNetworkId,
    weight: weight ?? this.weight,
    extra: extra ?? this.extra,
  );
}

/// Configures origin steering for the pool. Controls how origins are selected
/// for new sessions and traffic without session affinity.
class OriginSteering {
  const OriginSteering({this.policy, this.extra = const <String, Object?>{}});

  factory OriginSteering.fromJson(Map<String, Object?> json) => OriginSteering(
    policy: asString(json['policy']),
    extra: extraOf(json, _knownKeys),
  );

  /// The type of origin steering policy to use. - `"random"`: Select an origin
  /// randomly. - `"hash"`: Select an origin by computing a hash over the
  /// CF-Connecting-IP address. - `"least_outstanding_requests"`: Select an origin
  /// by taking into consideration origin weights, as well as each origin's number
  /// of outstanding requests. Origins with more pending requests are weighted
  /// proportionately less relative to others. - `"least_connections"`: Select an
  /// origin by taking into consideration origin weights, as well as each origin's
  /// number of open connections. Origins with more open connections are weighted
  /// proportionately less relative to others. Supported for HTTP/1 and HTTP/2
  /// connections. Allowed values: `random`, `hash`, `least_outstanding_requests`,
  /// `least_connections`.
  final String? policy;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'policy'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (policy != null) 'policy': policy!,
  };

  OriginSteering copyWith({String? policy, Map<String, Object?>? extra}) =>
      OriginSteering(policy: policy ?? this.policy, extra: extra ?? this.extra);
}

/// This is a record which can be placed to activate a hostname.
class OwnershipVerification {
  const OwnershipVerification({
    this.name,
    this.type_,
    this.value,
    this.extra = const <String, Object?>{},
  });

  factory OwnershipVerification.fromJson(Map<String, Object?> json) =>
      OwnershipVerification(
        name: asString(json['name']),
        type_: asString(json['type']),
        value: asString(json['value']),
        extra: extraOf(json, _knownKeys),
      );

  /// DNS Name for record.
  final String? name;

  /// DNS Record type. Allowed values: `txt`.
  final String? type_;

  /// Content for the record.
  final String? value;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'name', 'type', 'value'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (name != null) 'name': name!,
    if (type_ != null) 'type': type_!,
    if (value != null) 'value': value!,
  };

  OwnershipVerification copyWith({
    String? name,
    String? type_,
    String? value,
    Map<String, Object?>? extra,
  }) => OwnershipVerification(
    name: name ?? this.name,
    type_: type_ ?? this.type_,
    value: value ?? this.value,
    extra: extra ?? this.extra,
  );
}

/// This presents the token to be served by the given http url to activate a
/// hostname.
class OwnershipVerificationHttp {
  const OwnershipVerificationHttp({
    this.httpBody,
    this.httpUrl,
    this.extra = const <String, Object?>{},
  });

  factory OwnershipVerificationHttp.fromJson(Map<String, Object?> json) =>
      OwnershipVerificationHttp(
        httpBody: asString(json['http_body']),
        httpUrl: asString(json['http_url']),
        extra: extraOf(json, _knownKeys),
      );

  /// Token to be served.
  final String? httpBody;

  /// The HTTP URL that will be checked during custom hostname verification and
  /// where the customer should host the token.
  final String? httpUrl;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'http_body', 'http_url'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (httpBody != null) 'http_body': httpBody!,
    if (httpUrl != null) 'http_url': httpUrl!,
  };

  OwnershipVerificationHttp copyWith({
    String? httpBody,
    String? httpUrl,
    Map<String, Object?>? extra,
  }) => OwnershipVerificationHttp(
    httpBody: httpBody ?? this.httpBody,
    httpUrl: httpUrl ?? this.httpUrl,
    extra: extra ?? this.extra,
  );
}

class PageRule {
  const PageRule({
    this.actions,
    this.createdOn,
    this.id,
    this.modifiedOn,
    this.priority,
    this.status,
    this.targets,
    this.extra = const <String, Object?>{},
  });

  factory PageRule.fromJson(Map<String, Object?> json) => PageRule(
    actions: asModelList(json['actions'], PageRuleActionsItem.fromJson),
    createdOn: asString(json['created_on']),
    id: asString(json['id']),
    modifiedOn: asString(json['modified_on']),
    priority: asInt(json['priority']),
    status: asString(json['status']),
    targets: asModelList(json['targets'], Target.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// The set of actions to perform if the targets of this rule match the request.
  /// Actions can redirect to another URL or override settings, but not both.
  final List<PageRuleActionsItem>? actions;

  /// The timestamp of when the Page Rule was created.
  final String? createdOn;

  /// Identifier.
  final String? id;

  /// The timestamp of when the Page Rule was last modified.
  final String? modifiedOn;

  /// The priority of the rule, used to define which Page Rule is processed over
  /// another. A higher number indicates a higher priority. For example, if you
  /// have a catch-all Page Rule (rule A: `/images/*`) but want a more specific
  /// Page Rule to take precedence (rule B: `/images/special/*`), specify a higher
  /// priority for rule B so it overrides rule A.
  final int? priority;

  /// The status of the Page Rule. Allowed values: `active`, `disabled`.
  final String? status;

  /// The rule targets to evaluate on each request.
  final List<Target>? targets;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'actions',
    'created_on',
    'id',
    'modified_on',
    'priority',
    'status',
    'targets',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (actions != null) 'actions': actions!.map((e) => e.toJson()).toList(),
    if (createdOn != null) 'created_on': createdOn!,
    if (id != null) 'id': id!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (priority != null) 'priority': priority!,
    if (status != null) 'status': status!,
    if (targets != null) 'targets': targets!.map((e) => e.toJson()).toList(),
  };

  PageRule copyWith({
    List<PageRuleActionsItem>? actions,
    String? createdOn,
    String? id,
    String? modifiedOn,
    int? priority,
    String? status,
    List<Target>? targets,
    Map<String, Object?>? extra,
  }) => PageRule(
    actions: actions ?? this.actions,
    createdOn: createdOn ?? this.createdOn,
    id: id ?? this.id,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    priority: priority ?? this.priority,
    status: status ?? this.status,
    targets: targets ?? this.targets,
    extra: extra ?? this.extra,
  );
}

class PageRuleActionsItem {
  const PageRuleActionsItem({
    this.id,
    this.value,
    this.extra = const <String, Object?>{},
  });

  factory PageRuleActionsItem.fromJson(Map<String, Object?> json) =>
      PageRuleActionsItem(
        id: asString(json['id']),
        value: asString(json['value']),
        extra: extraOf(json, _knownKeys),
      );

  /// Turn on or off [WAF managed rules (previous version,
  /// deprecated)](https://developers.cloudflare.com/waf/reference/legacy/old-waf-managed-rules/).
  /// You cannot enable or disable individual WAF managed rules via Page Rules.
  /// Allowed values: `waf`.
  final String? id;

  /// The status of WAF managed rules (previous version). Allowed values: `on`,
  /// `off`.
  final String? value;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id', 'value'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
    if (value != null) 'value': value!,
  };

  PageRuleActionsItem copyWith({
    String? id,
    String? value,
    Map<String, Object?>? extra,
  }) => PageRuleActionsItem(
    id: id ?? this.id,
    value: value ?? this.value,
    extra: extra ?? this.extra,
  );
}

class PageRulesDeleteAPageRuleResult {
  const PageRulesDeleteAPageRuleResult({
    this.id,
    this.extra = const <String, Object?>{},
  });

  factory PageRulesDeleteAPageRuleResult.fromJson(Map<String, Object?> json) =>
      PageRulesDeleteAPageRuleResult(
        id: asString(json['id']),
        extra: extraOf(json, _knownKeys),
      );

  /// Identifier.
  final String? id;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
  };

  PageRulesDeleteAPageRuleResult copyWith({
    String? id,
    Map<String, Object?>? extra,
  }) => PageRulesDeleteAPageRuleResult(
    id: id ?? this.id,
    extra: extra ?? this.extra,
  );
}

class PageRulesEditAPageRuleBody {
  const PageRulesEditAPageRuleBody({
    this.actions,
    this.priority,
    this.status,
    this.targets,
    this.extra = const <String, Object?>{},
  });

  factory PageRulesEditAPageRuleBody.fromJson(Map<String, Object?> json) =>
      PageRulesEditAPageRuleBody(
        actions: asModelList(
          json['actions'],
          PageRulesEditAPageRuleBodyActionsItem.fromJson,
        ),
        priority: asInt(json['priority']),
        status: asString(json['status']),
        targets: asModelList(json['targets'], Target.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// The set of actions to perform if the targets of this rule match the request.
  /// Actions can redirect to another URL or override settings, but not both.
  final List<PageRulesEditAPageRuleBodyActionsItem>? actions;

  /// The priority of the rule, used to define which Page Rule is processed over
  /// another. A higher number indicates a higher priority. For example, if you
  /// have a catch-all Page Rule (rule A: `/images/*`) but want a more specific
  /// Page Rule to take precedence (rule B: `/images/special/*`), specify a higher
  /// priority for rule B so it overrides rule A.
  final int? priority;

  /// The status of the Page Rule. Allowed values: `active`, `disabled`.
  final String? status;

  /// The rule targets to evaluate on each request.
  final List<Target>? targets;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'actions',
    'priority',
    'status',
    'targets',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (actions != null) 'actions': actions!.map((e) => e.toJson()).toList(),
    if (priority != null) 'priority': priority!,
    if (status != null) 'status': status!,
    if (targets != null) 'targets': targets!.map((e) => e.toJson()).toList(),
  };

  PageRulesEditAPageRuleBody copyWith({
    List<PageRulesEditAPageRuleBodyActionsItem>? actions,
    int? priority,
    String? status,
    List<Target>? targets,
    Map<String, Object?>? extra,
  }) => PageRulesEditAPageRuleBody(
    actions: actions ?? this.actions,
    priority: priority ?? this.priority,
    status: status ?? this.status,
    targets: targets ?? this.targets,
    extra: extra ?? this.extra,
  );
}

class PageRulesEditAPageRuleBodyActionsItem {
  const PageRulesEditAPageRuleBodyActionsItem({
    this.id,
    this.value,
    this.extra = const <String, Object?>{},
  });

  factory PageRulesEditAPageRuleBodyActionsItem.fromJson(
    Map<String, Object?> json,
  ) => PageRulesEditAPageRuleBodyActionsItem(
    id: asString(json['id']),
    value: asString(json['value']),
    extra: extraOf(json, _knownKeys),
  );

  /// Turn on or off [WAF managed rules (previous version,
  /// deprecated)](https://developers.cloudflare.com/waf/reference/legacy/old-waf-managed-rules/).
  /// You cannot enable or disable individual WAF managed rules via Page Rules.
  /// Allowed values: `waf`.
  final String? id;

  /// The status of WAF managed rules (previous version). Allowed values: `on`,
  /// `off`.
  final String? value;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id', 'value'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
    if (value != null) 'value': value!,
  };

  PageRulesEditAPageRuleBodyActionsItem copyWith({
    String? id,
    String? value,
    Map<String, Object?>? extra,
  }) => PageRulesEditAPageRuleBodyActionsItem(
    id: id ?? this.id,
    value: value ?? this.value,
    extra: extra ?? this.extra,
  );
}

class PermissionGroupsListPermissionGroupsItem {
  const PermissionGroupsListPermissionGroupsItem({
    this.category,
    this.id,
    this.isSelectable,
    this.name,
    this.scopes,
    this.extra = const <String, Object?>{},
  });

  factory PermissionGroupsListPermissionGroupsItem.fromJson(
    Map<String, Object?> json,
  ) => PermissionGroupsListPermissionGroupsItem(
    category: asString(json['category']),
    id: asString(json['id']),
    isSelectable: asBool(json['is_selectable']),
    name: asString(json['name']),
    scopes: asPrimitiveList<String>(json['scopes'], asString),
    extra: extraOf(json, _knownKeys),
  );

  /// Product category that this permission group belongs to. Allowed values:
  /// `developer_platform`, `ai_and_machine_learning`, `dns_and_zones`,
  /// `app_security`, `rules_and_configuration`, `cloudflare_one_and_zero_trust`,
  /// `analytics_and_logs`, `network_services`, `media`, `email_and_messaging`,
  /// `cache_and_performance`, `account_and_billing`, `other`.
  final String? category;

  /// Public ID.
  final String? id;

  /// Whether the caller can select this permission group when creating a token.
  final bool? isSelectable;

  /// Permission Group Name
  final String? name;

  /// Resources to which the Permission Group is scoped
  final List<String>? scopes;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'category',
    'id',
    'is_selectable',
    'name',
    'scopes',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (category != null) 'category': category!,
    if (id != null) 'id': id!,
    if (isSelectable != null) 'is_selectable': isSelectable!,
    if (name != null) 'name': name!,
    if (scopes != null) 'scopes': scopes!,
  };

  PermissionGroupsListPermissionGroupsItem copyWith({
    String? category,
    String? id,
    bool? isSelectable,
    String? name,
    List<String>? scopes,
    Map<String, Object?>? extra,
  }) => PermissionGroupsListPermissionGroupsItem(
    category: category ?? this.category,
    id: id ?? this.id,
    isSelectable: isSelectable ?? this.isSelectable,
    name: name ?? this.name,
    scopes: scopes ?? this.scopes,
    extra: extra ?? this.extra,
  );
}

/// Configuration for [Smart
/// Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
/// Specify mode='smart' for Smart Placement, or one of region/hostname/host.
class PlacementInfo {
  const PlacementInfo({
    this.mode,
    this.region,
    this.hostname,
    this.host,
    this.target,
    this.lastAnalyzedAt,
    this.status,
    this.extra = const <String, Object?>{},
  });

  factory PlacementInfo.fromJson(Map<String, Object?> json) => PlacementInfo(
    mode: asString(json['mode']),
    region: asString(json['region']),
    hostname: asString(json['hostname']),
    host: asString(json['host']),
    target: asModelList(json['target'], PlacementTarget.fromJson),
    lastAnalyzedAt: asString(json['last_analyzed_at']),
    status: asString(json['status']),
    extra: extraOf(json, _knownKeys),
  );

  /// Targeted placement mode. Allowed values: `targeted`.
  final String? mode;

  /// Cloud region for targeted placement in format 'provider:region'.
  final String? region;

  /// HTTP hostname for targeted placement.
  final String? hostname;

  /// TCP host and port for targeted placement.
  final String? host;

  /// Array of placement targets (currently limited to single target).
  final List<PlacementTarget>? target;

  /// The last time the script was analyzed for [Smart
  /// Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
  final String? lastAnalyzedAt;

  /// Status of [Smart
  /// Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
  /// Allowed values: `SUCCESS`, `UNSUPPORTED_APPLICATION`,
  /// `INSUFFICIENT_INVOCATIONS`.
  final String? status;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'mode',
    'region',
    'hostname',
    'host',
    'target',
    'last_analyzed_at',
    'status',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (mode != null) 'mode': mode!,
    if (region != null) 'region': region!,
    if (hostname != null) 'hostname': hostname!,
    if (host != null) 'host': host!,
    if (target != null) 'target': target!.map((e) => e.toJson()).toList(),
    if (lastAnalyzedAt != null) 'last_analyzed_at': lastAnalyzedAt!,
    if (status != null) 'status': status!,
  };

  PlacementInfo copyWith({
    String? mode,
    String? region,
    String? hostname,
    String? host,
    List<PlacementTarget>? target,
    String? lastAnalyzedAt,
    String? status,
    Map<String, Object?>? extra,
  }) => PlacementInfo(
    mode: mode ?? this.mode,
    region: region ?? this.region,
    hostname: hostname ?? this.hostname,
    host: host ?? this.host,
    target: target ?? this.target,
    lastAnalyzedAt: lastAnalyzedAt ?? this.lastAnalyzedAt,
    status: status ?? this.status,
    extra: extra ?? this.extra,
  );
}

/// A target to run your Worker near.
class PlacementTarget {
  const PlacementTarget({
    this.region,
    this.hostname,
    this.host,
    this.extra = const <String, Object?>{},
  });

  factory PlacementTarget.fromJson(Map<String, Object?> json) =>
      PlacementTarget(
        region: asString(json['region']),
        hostname: asString(json['hostname']),
        host: asString(json['host']),
        extra: extraOf(json, _knownKeys),
      );

  /// Cloud region in format 'provider:region'.
  final String? region;

  /// HTTP hostname for targeted placement.
  final String? hostname;

  /// TCP host:port for targeted placement.
  final String? host;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'region', 'hostname', 'host'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (region != null) 'region': region!,
    if (hostname != null) 'hostname': hostname!,
    if (host != null) 'host': host!,
  };

  PlacementTarget copyWith({
    String? region,
    String? hostname,
    String? host,
    Map<String, Object?>? extra,
  }) => PlacementTarget(
    region: region ?? this.region,
    hostname: hostname ?? this.hostname,
    host: host ?? this.host,
    extra: extra ?? this.extra,
  );
}

class Policies {
  const Policies({
    this.alertInterval,
    this.alertType,
    this.created,
    this.description,
    this.enabled,
    this.filters,
    this.id,
    this.mechanisms,
    this.modified,
    this.name,
    this.extra = const <String, Object?>{},
  });

  factory Policies.fromJson(Map<String, Object?> json) => Policies(
    alertInterval: asString(json['alert_interval']),
    alertType: asString(json['alert_type']),
    created: asString(json['created']),
    description: asString(json['description']),
    enabled: asBool(json['enabled']),
    filters: asModel(json['filters'], Filters.fromJson),
    id: asString(json['id']),
    mechanisms: asModel(json['mechanisms'], Mechanisms.fromJson),
    modified: asString(json['modified']),
    name: asString(json['name']),
    extra: extraOf(json, _knownKeys),
  );

  /// Optional specification of how often to re-alert from the same incident, not
  /// support on all alert types.
  final String? alertInterval;

  /// Refers to which event will trigger a Notification dispatch. You can use the
  /// endpoint to get available alert types which then will give you a list of
  /// possible values. This enum lists every alert type, not the ones a given
  /// account can create, since some types depend on entitlements or account type.
  /// To get the alert types an account can create, call `GET
  /// /accounts/{account_id}/alerting/v3/available_alerts`. Allowed values:
  /// `abuse_report_alert`, `access_custom_certificate_expiration_type`,
  /// `advanced_ddos_attack_l4_alert`, `advanced_ddos_attack_l7_alert`,
  /// `advanced_http_alert_error`, `attack_lifecycle`, `bgp_advertisement_change`,
  /// `bgp_hijack_notification`, `billing_budget_alert`, `billing_usage_alert`,
  /// `block_notification_block_removed`, `block_notification_new_block`,
  /// `block_notification_review_rejected`, `bot_traffic_basic_alert`,
  /// `brand_protection_alert`, `brand_protection_digest`, `casb_weekly_digest`,
  /// `clickhouse_alert_fw_anomaly`, `clickhouse_alert_fw_ent_anomaly`,
  /// `closed_port_scan_alert`, `cloudforce_one_request_notification`,
  /// `cmd_managed_defense_notification`, `cni_maintenance_notification`,
  /// `containers_security_alert`, `custom_analytics`,
  /// `custom_bot_detection_alert`, `custom_ssl_certificate_event_type`,
  /// `dedicated_ssl_certificate_event_type`, `device_connectivity_anomaly_alert`,
  /// `dex_device_connectivity_alert`, `dex_synthetic_test_availability_alert`,
  /// `dex_synthetic_test_latency_alert`, `dos_attack_l4`, `dos_attack_l7`,
  /// `executive_communications`, `expiring_service_token_alert`,
  /// `failing_logpush_job_disabled_alert`, `fbm_auto_advertisement`,
  /// `fbm_dosd_attack`, `fbm_volumetric_attack`,
  /// `health_check_status_notification`,
  /// `hostname_aop_custom_certificate_expiration_type`, `http_alert_edge_error`,
  /// `http_alert_origin_error`, `image_notification`,
  /// `image_resizing_notification`, `incident_alert`,
  /// `leaked_service_token_alert`, `load_balancing_health_alert`,
  /// `load_balancing_pool_enablement_alert`, `log_explorer_ingest_rate_limit`,
  /// `log_explorer_scheduled_query_results_alert`, `logo_match_alert`,
  /// `magic_endpoint_healthcheck_alert`, `magic_tunnel_health_check_event`,
  /// `magic_wan_tunnel_health`, `maintenance_event_notification`,
  /// `mtls_certificate_store_certificate_expiration_type`,
  /// `open_port_scan_alert`, `pages_event_alert`, `radar_notification`,
  /// `real_origin_monitoring`, `scriptmonitor_alert_new_code_change_detections`,
  /// `scriptmonitor_alert_new_hosts`, `scriptmonitor_alert_new_malicious_hosts`,
  /// `scriptmonitor_alert_new_malicious_scripts`,
  /// `scriptmonitor_alert_new_malicious_url`,
  /// `scriptmonitor_alert_new_max_length_resource_url`,
  /// `scriptmonitor_alert_new_resources`, `secondary_dns_all_primaries_failing`,
  /// `secondary_dns_primaries_failing`, `secondary_dns_warning`,
  /// `secondary_dns_zone_successfully_updated`,
  /// `secondary_dns_zone_validation_warning`, `security_insights_alert`,
  /// `sentinel_alert`, `stakeout_credential_leak_alert`,
  /// `stakeout_saved_query_daily_digest_alert`,
  /// `stakeout_saved_query_immediate_alert`, `stream_live_notifications`,
  /// `synthetic_test_latency_alert`, `synthetic_test_low_availability_alert`,
  /// `traffic_anomalies_alert`, `tunnel_health_event`, `tunnel_update_event`,
  /// `universal_ssl_event_type`, `web_analytics_metrics_update`,
  /// `workers_for_platforms_security_alert`, `workers_observability_alert`,
  /// `workers_observability_real_time_issue`,
  /// `zone_aop_custom_certificate_expiration_type`.
  final String? alertType;
  final String? created;

  /// Optional description for the Notification policy.
  final String? description;

  /// Whether or not the Notification policy is enabled.
  final bool? enabled;

  /// Optional filters that allow you to be alerted only on a subset of events for
  /// that alert type based on some criteria. This is only available for select
  /// alert types. See alert type documentation for more details.
  final Filters? filters;

  /// The unique identifier of a notification policy
  final String? id;

  /// List of IDs that will be used when dispatching a notification. IDs for email
  /// type will be the email address.
  final Mechanisms? mechanisms;
  final String? modified;

  /// Name of the policy.
  final String? name;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'alert_interval',
    'alert_type',
    'created',
    'description',
    'enabled',
    'filters',
    'id',
    'mechanisms',
    'modified',
    'name',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (alertInterval != null) 'alert_interval': alertInterval!,
    if (alertType != null) 'alert_type': alertType!,
    if (created != null) 'created': created!,
    if (description != null) 'description': description!,
    if (enabled != null) 'enabled': enabled!,
    if (filters != null) 'filters': filters!.toJson(),
    if (id != null) 'id': id!,
    if (mechanisms != null) 'mechanisms': mechanisms!.toJson(),
    if (modified != null) 'modified': modified!,
    if (name != null) 'name': name!,
  };

  Policies copyWith({
    String? alertInterval,
    String? alertType,
    String? created,
    String? description,
    bool? enabled,
    Filters? filters,
    String? id,
    Mechanisms? mechanisms,
    String? modified,
    String? name,
    Map<String, Object?>? extra,
  }) => Policies(
    alertInterval: alertInterval ?? this.alertInterval,
    alertType: alertType ?? this.alertType,
    created: created ?? this.created,
    description: description ?? this.description,
    enabled: enabled ?? this.enabled,
    filters: filters ?? this.filters,
    id: id ?? this.id,
    mechanisms: mechanisms ?? this.mechanisms,
    modified: modified ?? this.modified,
    name: name ?? this.name,
    extra: extra ?? this.extra,
  );
}

class Pool {
  const Pool({
    this.checkRegions,
    this.createdOn,
    this.description,
    this.disabledAt,
    this.enabled,
    this.healthSources,
    this.id,
    this.latitude,
    this.loadShedding,
    this.longitude,
    this.minimumOrigins,
    this.modifiedOn,
    this.monitor,
    this.monitorGroup,
    this.name,
    this.networks,
    this.notificationEmail,
    this.notificationFilter,
    this.originSteering,
    this.origins,
    this.extra = const <String, Object?>{},
  });

  factory Pool.fromJson(Map<String, Object?> json) => Pool(
    checkRegions: asPrimitiveList<String>(json['check_regions'], asString),
    createdOn: asString(json['created_on']),
    description: asString(json['description']),
    disabledAt: asString(json['disabled_at']),
    enabled: asBool(json['enabled']),
    healthSources: asPrimitiveList<String>(json['health_sources'], asString),
    id: asString(json['id']),
    latitude: asNum(json['latitude']),
    loadShedding: asModel(json['load_shedding'], LoadShedding.fromJson),
    longitude: asNum(json['longitude']),
    minimumOrigins: asInt(json['minimum_origins']),
    modifiedOn: asString(json['modified_on']),
    monitor: asString(json['monitor']),
    monitorGroup: asString(json['monitor_group']),
    name: asString(json['name']),
    networks: asPrimitiveList<String>(json['networks'], asString),
    notificationEmail: asString(json['notification_email']),
    notificationFilter: asModel(
      json['notification_filter'],
      NotificationFilter.fromJson,
    ),
    originSteering: asModel(json['origin_steering'], OriginSteering.fromJson),
    origins: asModelList(json['origins'], Origin.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// A list of regions from which to run health checks. Null means every
  /// Cloudflare data center.
  final List<String>? checkRegions;
  final String? createdOn;

  /// A human-readable description of the pool.
  final String? description;

  /// This field shows up only if the pool is disabled. This field is set with the
  /// time the pool was disabled at.
  final String? disabledAt;

  /// Whether to enable (the default) or disable this pool. Disabled pools will
  /// not receive traffic and are excluded from health checks. Disabling a pool
  /// will cause any load balancers using it to failover to the next pool (if
  /// any).
  final bool? enabled;

  /// A list of health sources, ordered from highest to lowest priority, used to
  /// evaluate individual origin health and overall pool health. The load balancer
  /// uses the first source that has data and falls back to the next. Currently
  /// accepted values are null or the exact array ["regional", "global"]; any
  /// other combination is rejected. Null (the default) behaves like ["local",
  /// "global"]. ["regional", "global"] makes each region steer on its own health,
  /// falling back to the global decision when a region has no fresh data. Setting
  /// regional requires at least one region in check_regions.
  final List<String>? healthSources;
  final String? id;

  /// The latitude of the data center containing the origins used in this pool in
  /// decimal degrees. If this is set, longitude must also be set.
  final num? latitude;

  /// Configures load shedding policies and percentages for the pool. When mode is
  /// omitted, default_percent and session_percent set a fixed percentage of
  /// traffic to shed, and target_load and scaling_factor cannot be set. When mode
  /// is dynamic, traffic is shed based on load reported by the pool's origins,
  /// using target_load and scaling_factor. In that case default_percent and
  /// session_percent must be 0 or omitted, session_policy cannot be set, and
  /// default_policy must be random or omitted.
  final LoadShedding? loadShedding;

  /// The longitude of the data center containing the origins used in this pool in
  /// decimal degrees. If this is set, latitude must also be set.
  final num? longitude;

  /// The minimum number of origins that must be healthy for this pool to serve
  /// traffic. If the number of healthy origins falls below this number, the pool
  /// will be marked unhealthy and will failover to the next available pool.
  final int? minimumOrigins;
  final String? modifiedOn;

  /// The ID of the Monitor to use for checking the health of origins within this
  /// pool.
  final String? monitor;

  /// The ID of the Monitor Group to use for checking the health of origins within
  /// this pool.
  final String? monitorGroup;

  /// A short name (tag) for the pool. Only alphanumeric characters, hyphens, and
  /// underscores are allowed.
  final String? name;

  /// List of networks where Load Balancer or Pool is enabled.
  final List<String>? networks;

  /// This field is now deprecated. It has been moved to Cloudflare's Centralized
  /// Notification service
  /// https://developers.cloudflare.com/fundamentals/notifications/. The email
  /// address to send health status notifications to. This can be an individual
  /// mailbox or a mailing list. Multiple emails can be supplied as a comma
  /// delimited list.
  final String? notificationEmail;

  /// Filter pool and origin health notifications by resource type or health
  /// status. Use null to reset.
  final NotificationFilter? notificationFilter;

  /// Configures origin steering for the pool. Controls how origins are selected
  /// for new sessions and traffic without session affinity.
  final OriginSteering? originSteering;

  /// The list of origins within this pool. Traffic directed at this pool is
  /// balanced across all currently healthy origins, provided the pool itself is
  /// healthy.
  final List<Origin>? origins;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'check_regions',
    'created_on',
    'description',
    'disabled_at',
    'enabled',
    'health_sources',
    'id',
    'latitude',
    'load_shedding',
    'longitude',
    'minimum_origins',
    'modified_on',
    'monitor',
    'monitor_group',
    'name',
    'networks',
    'notification_email',
    'notification_filter',
    'origin_steering',
    'origins',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (checkRegions != null) 'check_regions': checkRegions!,
    if (createdOn != null) 'created_on': createdOn!,
    if (description != null) 'description': description!,
    if (disabledAt != null) 'disabled_at': disabledAt!,
    if (enabled != null) 'enabled': enabled!,
    if (healthSources != null) 'health_sources': healthSources!,
    if (id != null) 'id': id!,
    if (latitude != null) 'latitude': latitude!,
    if (loadShedding != null) 'load_shedding': loadShedding!.toJson(),
    if (longitude != null) 'longitude': longitude!,
    if (minimumOrigins != null) 'minimum_origins': minimumOrigins!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (monitor != null) 'monitor': monitor!,
    if (monitorGroup != null) 'monitor_group': monitorGroup!,
    if (name != null) 'name': name!,
    if (networks != null) 'networks': networks!,
    if (notificationEmail != null) 'notification_email': notificationEmail!,
    if (notificationFilter != null)
      'notification_filter': notificationFilter!.toJson(),
    if (originSteering != null) 'origin_steering': originSteering!.toJson(),
    if (origins != null) 'origins': origins!.map((e) => e.toJson()).toList(),
  };

  Pool copyWith({
    List<String>? checkRegions,
    String? createdOn,
    String? description,
    String? disabledAt,
    bool? enabled,
    List<String>? healthSources,
    String? id,
    num? latitude,
    LoadShedding? loadShedding,
    num? longitude,
    int? minimumOrigins,
    String? modifiedOn,
    String? monitor,
    String? monitorGroup,
    String? name,
    List<String>? networks,
    String? notificationEmail,
    NotificationFilter? notificationFilter,
    OriginSteering? originSteering,
    List<Origin>? origins,
    Map<String, Object?>? extra,
  }) => Pool(
    checkRegions: checkRegions ?? this.checkRegions,
    createdOn: createdOn ?? this.createdOn,
    description: description ?? this.description,
    disabledAt: disabledAt ?? this.disabledAt,
    enabled: enabled ?? this.enabled,
    healthSources: healthSources ?? this.healthSources,
    id: id ?? this.id,
    latitude: latitude ?? this.latitude,
    loadShedding: loadShedding ?? this.loadShedding,
    longitude: longitude ?? this.longitude,
    minimumOrigins: minimumOrigins ?? this.minimumOrigins,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    monitor: monitor ?? this.monitor,
    monitorGroup: monitorGroup ?? this.monitorGroup,
    name: name ?? this.name,
    networks: networks ?? this.networks,
    notificationEmail: notificationEmail ?? this.notificationEmail,
    notificationFilter: notificationFilter ?? this.notificationFilter,
    originSteering: originSteering ?? this.originSteering,
    origins: origins ?? this.origins,
    extra: extra ?? this.extra,
  );
}

/// One entry in a load balancer's `pool_sets`. Pool sets are evaluated in array
/// order; the first whose `match` succeeds applies its `overrides` (or
/// `fixed_response`), and evaluation stops there.
class PoolSet {
  const PoolSet({
    this.disabled,
    this.fixedResponse,
    this.match,
    this.name,
    this.overrides,
    this.extra = const <String, Object?>{},
  });

  factory PoolSet.fromJson(Map<String, Object?> json) => PoolSet(
    disabled: asBool(json['disabled']),
    fixedResponse: asModel(json['fixed_response'], FixedResponse.fromJson),
    match: asModel(json['match'], Match.fromJson),
    name: asString(json['name']),
    overrides: asModel(json['overrides'], PoolSetOverrides.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// Disable this specific pool set. It will no longer be evaluated.
  final bool? disabled;

  /// A collection of fields used to directly respond to the client instead of
  /// routing to a pool. When supplied on a rule, that rule stops further rule
  /// evaluation.
  final FixedResponse? fixedResponse;

  /// Determines which requests a pool set applies to. Set `topology` to match by
  /// location or `default: true` to match all requests; the two are mutually
  /// exclusive. A pool set with no `match` matches all requests.
  final Match? match;

  /// A human-readable name for this pool set.
  final String? name;

  /// The behavior a pool set applies when its `match` succeeds. A strict subset
  /// of a rule's `overrides`: a pool set replaces the topology wholesale with a
  /// flat pool list (`pools`), so only the declarative pool-routing fields plus
  /// `fallback_pool` and `steering_policy` are settable. All fields are optional.
  final PoolSetOverrides? overrides;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'disabled',
    'fixed_response',
    'match',
    'name',
    'overrides',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (disabled != null) 'disabled': disabled!,
    if (fixedResponse != null) 'fixed_response': fixedResponse!.toJson(),
    if (match != null) 'match': match!.toJson(),
    if (name != null) 'name': name!,
    if (overrides != null) 'overrides': overrides!.toJson(),
  };

  PoolSet copyWith({
    bool? disabled,
    FixedResponse? fixedResponse,
    Match? match,
    String? name,
    PoolSetOverrides? overrides,
    Map<String, Object?>? extra,
  }) => PoolSet(
    disabled: disabled ?? this.disabled,
    fixedResponse: fixedResponse ?? this.fixedResponse,
    match: match ?? this.match,
    name: name ?? this.name,
    overrides: overrides ?? this.overrides,
    extra: extra ?? this.extra,
  );
}

/// The behavior a pool set applies when its `match` succeeds. A strict subset
/// of a rule's `overrides`: a pool set replaces the topology wholesale with a
/// flat pool list (`pools`), so only the declarative pool-routing fields plus
/// `fallback_pool` and `steering_policy` are settable. All fields are optional.
class PoolSetOverrides {
  const PoolSetOverrides({
    this.fallbackPool,
    this.poolDefaultWeight,
    this.poolWeights,
    this.pools,
    this.steeringPolicy,
    this.extra = const <String, Object?>{},
  });

  factory PoolSetOverrides.fromJson(Map<String, Object?> json) =>
      PoolSetOverrides(
        fallbackPool: asString(json['fallback_pool']),
        poolDefaultWeight: asNum(json['pool_default_weight']),
        poolWeights: asMap(json['pool_weights']),
        pools: asPrimitiveList<String>(json['pools'], asString),
        steeringPolicy: asString(json['steering_policy']),
        extra: extraOf(json, _knownKeys),
      );

  /// The pool ID to use when all other pools are detected as unhealthy.
  final String? fallbackPool;

  /// The default weight for pools not listed in `pool_weights`. The declarative
  /// alternative to `random_steering.default_weight`; mutually exclusive with
  /// `random_steering`.
  final num? poolDefaultWeight;

  /// A mapping of pool IDs to custom weights, relative to the other pools. The
  /// declarative alternative to `random_steering.pool_weights`; mutually
  /// exclusive with `random_steering`.
  final Map<String, Object?>? poolWeights;

  /// A flat, ordered list of pool IDs to route the matched audience to. Replaces
  /// the resolved topology with exactly these pools. Mutually exclusive with
  /// `fixed_response`.
  final List<String>? pools;

  /// Steering Policy for this load balancer. - `"off"`: Use `default_pools`. -
  /// `"geo"`: Use `region_pools`/`country_pools`/`pop_pools`. For non-proxied
  /// requests, the country for `country_pools` is determined by
  /// `location_strategy`. - `"random"`: Select a pool randomly. -
  /// `"dynamic_latency"`: Use round trip time to select the closest pool in
  /// default_pools (requires pool health checks). - `"proximity"`: Use the pools'
  /// latitude and longitude to select the closest pool using the Cloudflare PoP
  /// location for proxied requests or the location determined by
  /// `location_strategy` for non-proxied requests. -
  /// `"least_outstanding_requests"`: Select a pool by taking into consideration
  /// `random_steering` weights, as well as each pool's number of outstanding
  /// requests. Pools with more pending requests are weighted proportionately less
  /// relative to others. - `"least_connections"`: Select a pool by taking into
  /// consideration `random_steering` weights, as well as each pool's number of
  /// open connections. Pools with more open connections are weighted
  /// proportionately less relative to others. Supported for HTTP/1 and HTTP/2
  /// connections. - `""`: Will map to `"geo"` if you use
  /// `region_pools`/`country_pools`/`pop_pools` otherwise `"off"`. Allowed
  /// values: `off`, `geo`, `random`, `dynamic_latency`, `proximity`,
  /// `least_outstanding_requests`, `least_connections`, ``.
  final String? steeringPolicy;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'fallback_pool',
    'pool_default_weight',
    'pool_weights',
    'pools',
    'steering_policy',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (fallbackPool != null) 'fallback_pool': fallbackPool!,
    if (poolDefaultWeight != null) 'pool_default_weight': poolDefaultWeight!,
    if (poolWeights != null) 'pool_weights': poolWeights!,
    if (pools != null) 'pools': pools!,
    if (steeringPolicy != null) 'steering_policy': steeringPolicy!,
  };

  PoolSetOverrides copyWith({
    String? fallbackPool,
    num? poolDefaultWeight,
    Map<String, Object?>? poolWeights,
    List<String>? pools,
    String? steeringPolicy,
    Map<String, Object?>? extra,
  }) => PoolSetOverrides(
    fallbackPool: fallbackPool ?? this.fallbackPool,
    poolDefaultWeight: poolDefaultWeight ?? this.poolDefaultWeight,
    poolWeights: poolWeights ?? this.poolWeights,
    pools: pools ?? this.pools,
    steeringPolicy: steeringPolicy ?? this.steeringPolicy,
    extra: extra ?? this.extra,
  );
}

class Project {
  const Project({
    this.buildConfig,
    this.buildImageAutoUpgrade,
    this.canonicalDeployment,
    this.createdOn,
    this.deploymentConfigs,
    this.domains,
    this.framework,
    this.frameworkVersion,
    this.id,
    this.latestDeployment,
    this.name,
    this.previewScriptName,
    this.productionBranch,
    this.productionScriptName,
    this.source,
    this.subdomain,
    this.usesFunctions,
    this.extra = const <String, Object?>{},
  });

  factory Project.fromJson(Map<String, Object?> json) => Project(
    buildConfig: asModel(json['build_config'], BuildConfig.fromJson),
    buildImageAutoUpgrade: asModel(
      json['build_image_auto_upgrade'],
      ProjectBuildImageAutoUpgrade.fromJson,
    ),
    canonicalDeployment: asModel(
      json['canonical_deployment'],
      ProjectCanonicalDeployment.fromJson,
    ),
    createdOn: asString(json['created_on']),
    deploymentConfigs: asModel(
      json['deployment_configs'],
      ProjectDeploymentConfigs.fromJson,
    ),
    domains: asPrimitiveList<String>(json['domains'], asString),
    framework: asString(json['framework']),
    frameworkVersion: asString(json['framework_version']),
    id: asString(json['id']),
    latestDeployment: asModel(
      json['latest_deployment'],
      ProjectLatestDeployment.fromJson,
    ),
    name: asString(json['name']),
    previewScriptName: asString(json['preview_script_name']),
    productionBranch: asString(json['production_branch']),
    productionScriptName: asString(json['production_script_name']),
    source: asModel(json['source'], Source.fromJson),
    subdomain: asString(json['subdomain']),
    usesFunctions: asBool(json['uses_functions']),
    extra: extraOf(json, _knownKeys),
  );

  /// Configs for the project build process.
  final BuildConfig? buildConfig;

  /// Present when the project is set to a retired build image major version and
  /// its builds have been moved to a newer one. `build_image_major_version` in
  /// `deployment_configs` then reports the version the builds run on.
  final ProjectBuildImageAutoUpgrade? buildImageAutoUpgrade;
  final ProjectCanonicalDeployment? canonicalDeployment;

  /// When the project was created.
  final String? createdOn;

  /// Configs for deployments in a project.
  final ProjectDeploymentConfigs? deploymentConfigs;

  /// A list of associated custom domains for the project.
  final List<String>? domains;

  /// Framework the project is using.
  final String? framework;

  /// Version of the framework the project is using.
  final String? frameworkVersion;

  /// ID of the project.
  final String? id;
  final ProjectLatestDeployment? latestDeployment;

  /// Name of the Pages project. Must begin with a lowercase letter or digit and
  /// contain only lowercase letters, digits, and hyphens.
  final String? name;

  /// Name of the preview script.
  final String? previewScriptName;

  /// Production branch of the project. Used to identify production deployments.
  final String? productionBranch;

  /// Name of the production script.
  final String? productionScriptName;

  /// Configs for the project source control.
  final Source? source;

  /// The Cloudflare subdomain associated with the project.
  final String? subdomain;

  /// Whether the project uses functions.
  final bool? usesFunctions;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'build_config',
    'build_image_auto_upgrade',
    'canonical_deployment',
    'created_on',
    'deployment_configs',
    'domains',
    'framework',
    'framework_version',
    'id',
    'latest_deployment',
    'name',
    'preview_script_name',
    'production_branch',
    'production_script_name',
    'source',
    'subdomain',
    'uses_functions',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (buildConfig != null) 'build_config': buildConfig!.toJson(),
    if (buildImageAutoUpgrade != null)
      'build_image_auto_upgrade': buildImageAutoUpgrade!.toJson(),
    if (canonicalDeployment != null)
      'canonical_deployment': canonicalDeployment!.toJson(),
    if (createdOn != null) 'created_on': createdOn!,
    if (deploymentConfigs != null)
      'deployment_configs': deploymentConfigs!.toJson(),
    if (domains != null) 'domains': domains!,
    if (framework != null) 'framework': framework!,
    if (frameworkVersion != null) 'framework_version': frameworkVersion!,
    if (id != null) 'id': id!,
    if (latestDeployment != null)
      'latest_deployment': latestDeployment!.toJson(),
    if (name != null) 'name': name!,
    if (previewScriptName != null) 'preview_script_name': previewScriptName!,
    if (productionBranch != null) 'production_branch': productionBranch!,
    if (productionScriptName != null)
      'production_script_name': productionScriptName!,
    if (source != null) 'source': source!.toJson(),
    if (subdomain != null) 'subdomain': subdomain!,
    if (usesFunctions != null) 'uses_functions': usesFunctions!,
  };

  Project copyWith({
    BuildConfig? buildConfig,
    ProjectBuildImageAutoUpgrade? buildImageAutoUpgrade,
    ProjectCanonicalDeployment? canonicalDeployment,
    String? createdOn,
    ProjectDeploymentConfigs? deploymentConfigs,
    List<String>? domains,
    String? framework,
    String? frameworkVersion,
    String? id,
    ProjectLatestDeployment? latestDeployment,
    String? name,
    String? previewScriptName,
    String? productionBranch,
    String? productionScriptName,
    Source? source,
    String? subdomain,
    bool? usesFunctions,
    Map<String, Object?>? extra,
  }) => Project(
    buildConfig: buildConfig ?? this.buildConfig,
    buildImageAutoUpgrade: buildImageAutoUpgrade ?? this.buildImageAutoUpgrade,
    canonicalDeployment: canonicalDeployment ?? this.canonicalDeployment,
    createdOn: createdOn ?? this.createdOn,
    deploymentConfigs: deploymentConfigs ?? this.deploymentConfigs,
    domains: domains ?? this.domains,
    framework: framework ?? this.framework,
    frameworkVersion: frameworkVersion ?? this.frameworkVersion,
    id: id ?? this.id,
    latestDeployment: latestDeployment ?? this.latestDeployment,
    name: name ?? this.name,
    previewScriptName: previewScriptName ?? this.previewScriptName,
    productionBranch: productionBranch ?? this.productionBranch,
    productionScriptName: productionScriptName ?? this.productionScriptName,
    source: source ?? this.source,
    subdomain: subdomain ?? this.subdomain,
    usesFunctions: usesFunctions ?? this.usesFunctions,
    extra: extra ?? this.extra,
  );
}

/// Present when the project is set to a retired build image major version and
/// its builds have been moved to a newer one. `build_image_major_version` in
/// `deployment_configs` then reports the version the builds run on.
class ProjectBuildImageAutoUpgrade {
  const ProjectBuildImageAutoUpgrade({
    this.fromVersion,
    this.toVersion,
    this.extra = const <String, Object?>{},
  });

  factory ProjectBuildImageAutoUpgrade.fromJson(Map<String, Object?> json) =>
      ProjectBuildImageAutoUpgrade(
        fromVersion: asInt(json['from_version']),
        toVersion: asInt(json['to_version']),
        extra: extraOf(json, _knownKeys),
      );

  /// The retired build image major version the project is set to.
  final int? fromVersion;

  /// The build image major version the project's builds run on.
  final int? toVersion;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'from_version', 'to_version'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (fromVersion != null) 'from_version': fromVersion!,
    if (toVersion != null) 'to_version': toVersion!,
  };

  ProjectBuildImageAutoUpgrade copyWith({
    int? fromVersion,
    int? toVersion,
    Map<String, Object?>? extra,
  }) => ProjectBuildImageAutoUpgrade(
    fromVersion: fromVersion ?? this.fromVersion,
    toVersion: toVersion ?? this.toVersion,
    extra: extra ?? this.extra,
  );
}

class ProjectCanonicalDeployment {
  const ProjectCanonicalDeployment({
    this.aliases,
    this.buildConfig,
    this.createdOn,
    this.deploymentTrigger,
    this.envVars,
    this.environment,
    this.id,
    this.isSkipped,
    this.latestStage,
    this.modifiedOn,
    this.projectId,
    this.projectName,
    this.shortId,
    this.skipReason,
    this.source,
    this.stages,
    this.url,
    this.usesFunctions,
    this.extra = const <String, Object?>{},
  });

  factory ProjectCanonicalDeployment.fromJson(Map<String, Object?> json) =>
      ProjectCanonicalDeployment(
        aliases: asPrimitiveList<String>(json['aliases'], asString),
        buildConfig: asModel(json['build_config'], BuildConfig.fromJson),
        createdOn: asString(json['created_on']),
        deploymentTrigger: asModel(
          json['deployment_trigger'],
          ProjectCanonicalDeploymentDeploymentTrigger.fromJson,
        ),
        envVars: asMap(json['env_vars']),
        environment: asString(json['environment']),
        id: asString(json['id']),
        isSkipped: asBool(json['is_skipped']),
        latestStage: asModel(json['latest_stage'], Stage.fromJson),
        modifiedOn: asString(json['modified_on']),
        projectId: asString(json['project_id']),
        projectName: asString(json['project_name']),
        shortId: asString(json['short_id']),
        skipReason: asString(json['skip_reason']),
        source: asModel(json['source'], Source.fromJson),
        stages: asModelList(json['stages'], Stage.fromJson),
        url: asString(json['url']),
        usesFunctions: asBool(json['uses_functions']),
        extra: extraOf(json, _knownKeys),
      );

  /// A list of alias URLs pointing to this deployment.
  final List<String>? aliases;

  /// Configs for the project build process.
  final BuildConfig? buildConfig;

  /// When the deployment was created.
  final String? createdOn;

  /// Info about what caused the deployment.
  final ProjectCanonicalDeploymentDeploymentTrigger? deploymentTrigger;

  /// Environment variables used for builds and Pages Functions.
  final Map<String, Object?>? envVars;

  /// Type of deploy. Allowed values: `preview`, `production`.
  final String? environment;

  /// Id of the deployment.
  final String? id;

  /// Whether the deployment was skipped.
  final bool? isSkipped;

  /// The status of the deployment.
  final Stage? latestStage;

  /// When the deployment was last modified.
  final String? modifiedOn;

  /// Id of the project.
  final String? projectId;

  /// Name of the Pages project. Must begin with a lowercase letter or digit and
  /// contain only lowercase letters, digits, and hyphens.
  final String? projectName;

  /// Short Id (8 character) of the deployment.
  final String? shortId;

  /// Why the deployment was skipped. Allowed values: `commit_message`,
  /// `preview_deployments_disabled`, `production_deployments_disabled`,
  /// `path_config`, `branch_config`, `pages_to_workers_conversion`,
  /// `superseded_queued_build`.
  final String? skipReason;

  /// Configs for the project source control.
  final Source? source;

  /// List of past stages.
  final List<Stage>? stages;

  /// The live URL to view this deployment.
  final String? url;

  /// Whether the deployment uses functions.
  final bool? usesFunctions;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'aliases',
    'build_config',
    'created_on',
    'deployment_trigger',
    'env_vars',
    'environment',
    'id',
    'is_skipped',
    'latest_stage',
    'modified_on',
    'project_id',
    'project_name',
    'short_id',
    'skip_reason',
    'source',
    'stages',
    'url',
    'uses_functions',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (aliases != null) 'aliases': aliases!,
    if (buildConfig != null) 'build_config': buildConfig!.toJson(),
    if (createdOn != null) 'created_on': createdOn!,
    if (deploymentTrigger != null)
      'deployment_trigger': deploymentTrigger!.toJson(),
    if (envVars != null) 'env_vars': envVars!,
    if (environment != null) 'environment': environment!,
    if (id != null) 'id': id!,
    if (isSkipped != null) 'is_skipped': isSkipped!,
    if (latestStage != null) 'latest_stage': latestStage!.toJson(),
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (projectId != null) 'project_id': projectId!,
    if (projectName != null) 'project_name': projectName!,
    if (shortId != null) 'short_id': shortId!,
    if (skipReason != null) 'skip_reason': skipReason!,
    if (source != null) 'source': source!.toJson(),
    if (stages != null) 'stages': stages!.map((e) => e.toJson()).toList(),
    if (url != null) 'url': url!,
    if (usesFunctions != null) 'uses_functions': usesFunctions!,
  };

  ProjectCanonicalDeployment copyWith({
    List<String>? aliases,
    BuildConfig? buildConfig,
    String? createdOn,
    ProjectCanonicalDeploymentDeploymentTrigger? deploymentTrigger,
    Map<String, Object?>? envVars,
    String? environment,
    String? id,
    bool? isSkipped,
    Stage? latestStage,
    String? modifiedOn,
    String? projectId,
    String? projectName,
    String? shortId,
    String? skipReason,
    Source? source,
    List<Stage>? stages,
    String? url,
    bool? usesFunctions,
    Map<String, Object?>? extra,
  }) => ProjectCanonicalDeployment(
    aliases: aliases ?? this.aliases,
    buildConfig: buildConfig ?? this.buildConfig,
    createdOn: createdOn ?? this.createdOn,
    deploymentTrigger: deploymentTrigger ?? this.deploymentTrigger,
    envVars: envVars ?? this.envVars,
    environment: environment ?? this.environment,
    id: id ?? this.id,
    isSkipped: isSkipped ?? this.isSkipped,
    latestStage: latestStage ?? this.latestStage,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    projectId: projectId ?? this.projectId,
    projectName: projectName ?? this.projectName,
    shortId: shortId ?? this.shortId,
    skipReason: skipReason ?? this.skipReason,
    source: source ?? this.source,
    stages: stages ?? this.stages,
    url: url ?? this.url,
    usesFunctions: usesFunctions ?? this.usesFunctions,
    extra: extra ?? this.extra,
  );
}

/// Info about what caused the deployment.
class ProjectCanonicalDeploymentDeploymentTrigger {
  const ProjectCanonicalDeploymentDeploymentTrigger({
    this.metadata,
    this.type_,
    this.extra = const <String, Object?>{},
  });

  factory ProjectCanonicalDeploymentDeploymentTrigger.fromJson(
    Map<String, Object?> json,
  ) => ProjectCanonicalDeploymentDeploymentTrigger(
    metadata: asModel(
      json['metadata'],
      ProjectCanonicalDeploymentDeploymentTriggerMetadata.fromJson,
    ),
    type_: asString(json['type']),
    extra: extraOf(json, _knownKeys),
  );

  /// Additional info about the trigger.
  final ProjectCanonicalDeploymentDeploymentTriggerMetadata? metadata;

  /// What caused the deployment. Allowed values: `github:push`, `ad_hoc`,
  /// `deploy_hook`.
  final String? type_;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'metadata', 'type'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (metadata != null) 'metadata': metadata!.toJson(),
    if (type_ != null) 'type': type_!,
  };

  ProjectCanonicalDeploymentDeploymentTrigger copyWith({
    ProjectCanonicalDeploymentDeploymentTriggerMetadata? metadata,
    String? type_,
    Map<String, Object?>? extra,
  }) => ProjectCanonicalDeploymentDeploymentTrigger(
    metadata: metadata ?? this.metadata,
    type_: type_ ?? this.type_,
    extra: extra ?? this.extra,
  );
}

/// Additional info about the trigger.
class ProjectCanonicalDeploymentDeploymentTriggerMetadata {
  const ProjectCanonicalDeploymentDeploymentTriggerMetadata({
    this.branch,
    this.commitDirty,
    this.commitHash,
    this.commitMessage,
    this.extra = const <String, Object?>{},
  });

  factory ProjectCanonicalDeploymentDeploymentTriggerMetadata.fromJson(
    Map<String, Object?> json,
  ) => ProjectCanonicalDeploymentDeploymentTriggerMetadata(
    branch: asString(json['branch']),
    commitDirty: asBool(json['commit_dirty']),
    commitHash: asString(json['commit_hash']),
    commitMessage: asString(json['commit_message']),
    extra: extraOf(json, _knownKeys),
  );

  /// Where the trigger happened.
  final String? branch;

  /// Whether the deployment trigger commit was dirty.
  final bool? commitDirty;

  /// Hash of the deployment trigger commit.
  final String? commitHash;

  /// Message of the deployment trigger commit.
  final String? commitMessage;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'branch',
    'commit_dirty',
    'commit_hash',
    'commit_message',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (branch != null) 'branch': branch!,
    if (commitDirty != null) 'commit_dirty': commitDirty!,
    if (commitHash != null) 'commit_hash': commitHash!,
    if (commitMessage != null) 'commit_message': commitMessage!,
  };

  ProjectCanonicalDeploymentDeploymentTriggerMetadata copyWith({
    String? branch,
    bool? commitDirty,
    String? commitHash,
    String? commitMessage,
    Map<String, Object?>? extra,
  }) => ProjectCanonicalDeploymentDeploymentTriggerMetadata(
    branch: branch ?? this.branch,
    commitDirty: commitDirty ?? this.commitDirty,
    commitHash: commitHash ?? this.commitHash,
    commitMessage: commitMessage ?? this.commitMessage,
    extra: extra ?? this.extra,
  );
}

/// Configs for deployments in a project.
class ProjectDeploymentConfigs {
  const ProjectDeploymentConfigs({
    this.preview,
    this.production,
    this.extra = const <String, Object?>{},
  });

  factory ProjectDeploymentConfigs.fromJson(Map<String, Object?> json) =>
      ProjectDeploymentConfigs(
        preview: asModel(json['preview'], DeploymentConfigValues.fromJson),
        production: asModel(
          json['production'],
          DeploymentConfigValues.fromJson,
        ),
        extra: extraOf(json, _knownKeys),
      );

  final DeploymentConfigValues? preview;
  final DeploymentConfigValues? production;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'preview', 'production'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (preview != null) 'preview': preview!.toJson(),
    if (production != null) 'production': production!.toJson(),
  };

  ProjectDeploymentConfigs copyWith({
    DeploymentConfigValues? preview,
    DeploymentConfigValues? production,
    Map<String, Object?>? extra,
  }) => ProjectDeploymentConfigs(
    preview: preview ?? this.preview,
    production: production ?? this.production,
    extra: extra ?? this.extra,
  );
}

class ProjectLatestDeployment {
  const ProjectLatestDeployment({
    this.aliases,
    this.buildConfig,
    this.createdOn,
    this.deploymentTrigger,
    this.envVars,
    this.environment,
    this.id,
    this.isSkipped,
    this.latestStage,
    this.modifiedOn,
    this.projectId,
    this.projectName,
    this.shortId,
    this.skipReason,
    this.source,
    this.stages,
    this.url,
    this.usesFunctions,
    this.extra = const <String, Object?>{},
  });

  factory ProjectLatestDeployment.fromJson(Map<String, Object?> json) =>
      ProjectLatestDeployment(
        aliases: asPrimitiveList<String>(json['aliases'], asString),
        buildConfig: asModel(json['build_config'], BuildConfig.fromJson),
        createdOn: asString(json['created_on']),
        deploymentTrigger: asModel(
          json['deployment_trigger'],
          ProjectLatestDeploymentDeploymentTrigger.fromJson,
        ),
        envVars: asMap(json['env_vars']),
        environment: asString(json['environment']),
        id: asString(json['id']),
        isSkipped: asBool(json['is_skipped']),
        latestStage: asModel(json['latest_stage'], Stage.fromJson),
        modifiedOn: asString(json['modified_on']),
        projectId: asString(json['project_id']),
        projectName: asString(json['project_name']),
        shortId: asString(json['short_id']),
        skipReason: asString(json['skip_reason']),
        source: asModel(json['source'], Source.fromJson),
        stages: asModelList(json['stages'], Stage.fromJson),
        url: asString(json['url']),
        usesFunctions: asBool(json['uses_functions']),
        extra: extraOf(json, _knownKeys),
      );

  /// A list of alias URLs pointing to this deployment.
  final List<String>? aliases;

  /// Configs for the project build process.
  final BuildConfig? buildConfig;

  /// When the deployment was created.
  final String? createdOn;

  /// Info about what caused the deployment.
  final ProjectLatestDeploymentDeploymentTrigger? deploymentTrigger;

  /// Environment variables used for builds and Pages Functions.
  final Map<String, Object?>? envVars;

  /// Type of deploy. Allowed values: `preview`, `production`.
  final String? environment;

  /// Id of the deployment.
  final String? id;

  /// Whether the deployment was skipped.
  final bool? isSkipped;

  /// The status of the deployment.
  final Stage? latestStage;

  /// When the deployment was last modified.
  final String? modifiedOn;

  /// Id of the project.
  final String? projectId;

  /// Name of the Pages project. Must begin with a lowercase letter or digit and
  /// contain only lowercase letters, digits, and hyphens.
  final String? projectName;

  /// Short Id (8 character) of the deployment.
  final String? shortId;

  /// Why the deployment was skipped. Allowed values: `commit_message`,
  /// `preview_deployments_disabled`, `production_deployments_disabled`,
  /// `path_config`, `branch_config`, `pages_to_workers_conversion`,
  /// `superseded_queued_build`.
  final String? skipReason;

  /// Configs for the project source control.
  final Source? source;

  /// List of past stages.
  final List<Stage>? stages;

  /// The live URL to view this deployment.
  final String? url;

  /// Whether the deployment uses functions.
  final bool? usesFunctions;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'aliases',
    'build_config',
    'created_on',
    'deployment_trigger',
    'env_vars',
    'environment',
    'id',
    'is_skipped',
    'latest_stage',
    'modified_on',
    'project_id',
    'project_name',
    'short_id',
    'skip_reason',
    'source',
    'stages',
    'url',
    'uses_functions',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (aliases != null) 'aliases': aliases!,
    if (buildConfig != null) 'build_config': buildConfig!.toJson(),
    if (createdOn != null) 'created_on': createdOn!,
    if (deploymentTrigger != null)
      'deployment_trigger': deploymentTrigger!.toJson(),
    if (envVars != null) 'env_vars': envVars!,
    if (environment != null) 'environment': environment!,
    if (id != null) 'id': id!,
    if (isSkipped != null) 'is_skipped': isSkipped!,
    if (latestStage != null) 'latest_stage': latestStage!.toJson(),
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (projectId != null) 'project_id': projectId!,
    if (projectName != null) 'project_name': projectName!,
    if (shortId != null) 'short_id': shortId!,
    if (skipReason != null) 'skip_reason': skipReason!,
    if (source != null) 'source': source!.toJson(),
    if (stages != null) 'stages': stages!.map((e) => e.toJson()).toList(),
    if (url != null) 'url': url!,
    if (usesFunctions != null) 'uses_functions': usesFunctions!,
  };

  ProjectLatestDeployment copyWith({
    List<String>? aliases,
    BuildConfig? buildConfig,
    String? createdOn,
    ProjectLatestDeploymentDeploymentTrigger? deploymentTrigger,
    Map<String, Object?>? envVars,
    String? environment,
    String? id,
    bool? isSkipped,
    Stage? latestStage,
    String? modifiedOn,
    String? projectId,
    String? projectName,
    String? shortId,
    String? skipReason,
    Source? source,
    List<Stage>? stages,
    String? url,
    bool? usesFunctions,
    Map<String, Object?>? extra,
  }) => ProjectLatestDeployment(
    aliases: aliases ?? this.aliases,
    buildConfig: buildConfig ?? this.buildConfig,
    createdOn: createdOn ?? this.createdOn,
    deploymentTrigger: deploymentTrigger ?? this.deploymentTrigger,
    envVars: envVars ?? this.envVars,
    environment: environment ?? this.environment,
    id: id ?? this.id,
    isSkipped: isSkipped ?? this.isSkipped,
    latestStage: latestStage ?? this.latestStage,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    projectId: projectId ?? this.projectId,
    projectName: projectName ?? this.projectName,
    shortId: shortId ?? this.shortId,
    skipReason: skipReason ?? this.skipReason,
    source: source ?? this.source,
    stages: stages ?? this.stages,
    url: url ?? this.url,
    usesFunctions: usesFunctions ?? this.usesFunctions,
    extra: extra ?? this.extra,
  );
}

/// Info about what caused the deployment.
class ProjectLatestDeploymentDeploymentTrigger {
  const ProjectLatestDeploymentDeploymentTrigger({
    this.metadata,
    this.type_,
    this.extra = const <String, Object?>{},
  });

  factory ProjectLatestDeploymentDeploymentTrigger.fromJson(
    Map<String, Object?> json,
  ) => ProjectLatestDeploymentDeploymentTrigger(
    metadata: asModel(
      json['metadata'],
      ProjectLatestDeploymentDeploymentTriggerMetadata.fromJson,
    ),
    type_: asString(json['type']),
    extra: extraOf(json, _knownKeys),
  );

  /// Additional info about the trigger.
  final ProjectLatestDeploymentDeploymentTriggerMetadata? metadata;

  /// What caused the deployment. Allowed values: `github:push`, `ad_hoc`,
  /// `deploy_hook`.
  final String? type_;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'metadata', 'type'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (metadata != null) 'metadata': metadata!.toJson(),
    if (type_ != null) 'type': type_!,
  };

  ProjectLatestDeploymentDeploymentTrigger copyWith({
    ProjectLatestDeploymentDeploymentTriggerMetadata? metadata,
    String? type_,
    Map<String, Object?>? extra,
  }) => ProjectLatestDeploymentDeploymentTrigger(
    metadata: metadata ?? this.metadata,
    type_: type_ ?? this.type_,
    extra: extra ?? this.extra,
  );
}

/// Additional info about the trigger.
class ProjectLatestDeploymentDeploymentTriggerMetadata {
  const ProjectLatestDeploymentDeploymentTriggerMetadata({
    this.branch,
    this.commitDirty,
    this.commitHash,
    this.commitMessage,
    this.extra = const <String, Object?>{},
  });

  factory ProjectLatestDeploymentDeploymentTriggerMetadata.fromJson(
    Map<String, Object?> json,
  ) => ProjectLatestDeploymentDeploymentTriggerMetadata(
    branch: asString(json['branch']),
    commitDirty: asBool(json['commit_dirty']),
    commitHash: asString(json['commit_hash']),
    commitMessage: asString(json['commit_message']),
    extra: extraOf(json, _knownKeys),
  );

  /// Where the trigger happened.
  final String? branch;

  /// Whether the deployment trigger commit was dirty.
  final bool? commitDirty;

  /// Hash of the deployment trigger commit.
  final String? commitHash;

  /// Message of the deployment trigger commit.
  final String? commitMessage;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'branch',
    'commit_dirty',
    'commit_hash',
    'commit_message',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (branch != null) 'branch': branch!,
    if (commitDirty != null) 'commit_dirty': commitDirty!,
    if (commitHash != null) 'commit_hash': commitHash!,
    if (commitMessage != null) 'commit_message': commitMessage!,
  };

  ProjectLatestDeploymentDeploymentTriggerMetadata copyWith({
    String? branch,
    bool? commitDirty,
    String? commitHash,
    String? commitMessage,
    Map<String, Object?>? extra,
  }) => ProjectLatestDeploymentDeploymentTriggerMetadata(
    branch: branch ?? this.branch,
    commitDirty: commitDirty ?? this.commitDirty,
    commitHash: commitHash ?? this.commitHash,
    commitMessage: commitMessage ?? this.commitMessage,
    extra: extra ?? this.extra,
  );
}

class QueryMeta {
  const QueryMeta({
    this.changedDb,
    this.changes,
    this.duration,
    this.lastRowId,
    this.rowsRead,
    this.rowsWritten,
    this.servedByColo,
    this.servedByPrimary,
    this.servedByRegion,
    this.sizeAfter,
    this.timings,
    this.extra = const <String, Object?>{},
  });

  factory QueryMeta.fromJson(Map<String, Object?> json) => QueryMeta(
    changedDb: asBool(json['changed_db']),
    changes: asNum(json['changes']),
    duration: asNum(json['duration']),
    lastRowId: asNum(json['last_row_id']),
    rowsRead: asNum(json['rows_read']),
    rowsWritten: asNum(json['rows_written']),
    servedByColo: asString(json['served_by_colo']),
    servedByPrimary: asBool(json['served_by_primary']),
    servedByRegion: asString(json['served_by_region']),
    sizeAfter: asNum(json['size_after']),
    timings: asModel(json['timings'], QueryMetaTimings.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// Denotes if the database has been altered in some way, like deleting rows.
  final bool? changedDb;

  /// Rough indication of how many rows were modified by the query, as provided by
  /// SQLite's `sqlite3_total_changes()`.
  final num? changes;

  /// The duration of the SQL query execution inside the database. Does not
  /// include any network communication.
  final num? duration;

  /// The row ID of the last inserted row in a table with an `INTEGER PRIMARY KEY`
  /// as provided by SQLite. Tables created with `WITHOUT ROWID` do not populate
  /// this.
  final num? lastRowId;

  /// Number of rows read during the SQL query execution, including indices (not
  /// all rows are necessarily returned).
  final num? rowsRead;

  /// Number of rows written during the SQL query execution, including indices.
  final num? rowsWritten;

  /// The three letters airport code of the colo that handled the query.
  final String? servedByColo;

  /// Denotes if the query has been handled by the database primary instance.
  final bool? servedByPrimary;

  /// Region location hint of the database instance that handled the query.
  /// Allowed values: `WNAM`, `ENAM`, `WEUR`, `EEUR`, `APAC`, `OC`.
  final String? servedByRegion;

  /// Size of the database after the query committed, in bytes.
  final num? sizeAfter;

  /// Various durations for the query.
  final QueryMetaTimings? timings;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'changed_db',
    'changes',
    'duration',
    'last_row_id',
    'rows_read',
    'rows_written',
    'served_by_colo',
    'served_by_primary',
    'served_by_region',
    'size_after',
    'timings',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (changedDb != null) 'changed_db': changedDb!,
    if (changes != null) 'changes': changes!,
    if (duration != null) 'duration': duration!,
    if (lastRowId != null) 'last_row_id': lastRowId!,
    if (rowsRead != null) 'rows_read': rowsRead!,
    if (rowsWritten != null) 'rows_written': rowsWritten!,
    if (servedByColo != null) 'served_by_colo': servedByColo!,
    if (servedByPrimary != null) 'served_by_primary': servedByPrimary!,
    if (servedByRegion != null) 'served_by_region': servedByRegion!,
    if (sizeAfter != null) 'size_after': sizeAfter!,
    if (timings != null) 'timings': timings!.toJson(),
  };

  QueryMeta copyWith({
    bool? changedDb,
    num? changes,
    num? duration,
    num? lastRowId,
    num? rowsRead,
    num? rowsWritten,
    String? servedByColo,
    bool? servedByPrimary,
    String? servedByRegion,
    num? sizeAfter,
    QueryMetaTimings? timings,
    Map<String, Object?>? extra,
  }) => QueryMeta(
    changedDb: changedDb ?? this.changedDb,
    changes: changes ?? this.changes,
    duration: duration ?? this.duration,
    lastRowId: lastRowId ?? this.lastRowId,
    rowsRead: rowsRead ?? this.rowsRead,
    rowsWritten: rowsWritten ?? this.rowsWritten,
    servedByColo: servedByColo ?? this.servedByColo,
    servedByPrimary: servedByPrimary ?? this.servedByPrimary,
    servedByRegion: servedByRegion ?? this.servedByRegion,
    sizeAfter: sizeAfter ?? this.sizeAfter,
    timings: timings ?? this.timings,
    extra: extra ?? this.extra,
  );
}

/// Various durations for the query.
class QueryMetaTimings {
  const QueryMetaTimings({
    this.sqlDurationMs,
    this.extra = const <String, Object?>{},
  });

  factory QueryMetaTimings.fromJson(Map<String, Object?> json) =>
      QueryMetaTimings(
        sqlDurationMs: asNum(json['sql_duration_ms']),
        extra: extraOf(json, _knownKeys),
      );

  /// The duration of the SQL query execution inside the database. Does not
  /// include any network communication.
  final num? sqlDurationMs;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'sql_duration_ms'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (sqlDurationMs != null) 'sql_duration_ms': sqlDurationMs!,
  };

  QueryMetaTimings copyWith({
    num? sqlDurationMs,
    Map<String, Object?>? extra,
  }) => QueryMetaTimings(
    sqlDurationMs: sqlDurationMs ?? this.sqlDurationMs,
    extra: extra ?? this.extra,
  );
}

class QueryResultResponse {
  const QueryResultResponse({
    this.meta,
    this.results,
    this.success,
    this.extra = const <String, Object?>{},
  });

  factory QueryResultResponse.fromJson(Map<String, Object?> json) =>
      QueryResultResponse(
        meta: asModel(json['meta'], QueryMeta.fromJson),
        results: asObjectList(json['results']),
        success: asBool(json['success']),
        extra: extraOf(json, _knownKeys),
      );

  final QueryMeta? meta;
  final List<Object?>? results;
  final bool? success;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'meta', 'results', 'success'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (meta != null) 'meta': meta!.toJson(),
    if (results != null) 'results': results!,
    if (success != null) 'success': success!,
  };

  QueryResultResponse copyWith({
    QueryMeta? meta,
    List<Object?>? results,
    bool? success,
    Map<String, Object?>? extra,
  }) => QueryResultResponse(
    meta: meta ?? this.meta,
    results: results ?? this.results,
    success: success ?? this.success,
    extra: extra ?? this.extra,
  );
}

class R2ListBucketsResult {
  const R2ListBucketsResult({
    this.buckets,
    this.extra = const <String, Object?>{},
  });

  factory R2ListBucketsResult.fromJson(Map<String, Object?> json) =>
      R2ListBucketsResult(
        buckets: asModelList(json['buckets'], Bucket.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  final List<Bucket>? buckets;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'buckets'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (buckets != null) 'buckets': buckets!.map((e) => e.toJson()).toList(),
  };

  R2ListBucketsResult copyWith({
    List<Bucket>? buckets,
    Map<String, Object?>? extra,
  }) => R2ListBucketsResult(
    buckets: buckets ?? this.buckets,
    extra: extra ?? this.extra,
  );
}

/// Configures pool weights. - `steering_policy="random"`: A random pool is
/// selected with probability proportional to pool weights. -
/// `steering_policy="least_outstanding_requests"`: Use pool weights to scale
/// each pool's outstanding requests. - `steering_policy="least_connections"`:
/// Use pool weights to scale each pool's open connections.
class RandomSteering {
  const RandomSteering({
    this.defaultWeight,
    this.poolWeights,
    this.extra = const <String, Object?>{},
  });

  factory RandomSteering.fromJson(Map<String, Object?> json) => RandomSteering(
    defaultWeight: asNum(json['default_weight']),
    poolWeights: asMap(json['pool_weights']),
    extra: extraOf(json, _knownKeys),
  );

  /// The default weight for pools in the load balancer that are not specified in
  /// the pool_weights map.
  final num? defaultWeight;

  /// A mapping of pool IDs to custom weights. The weight is relative to other
  /// pools in the load balancer.
  final Map<String, Object?>? poolWeights;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'default_weight', 'pool_weights'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (defaultWeight != null) 'default_weight': defaultWeight!,
    if (poolWeights != null) 'pool_weights': poolWeights!,
  };

  RandomSteering copyWith({
    num? defaultWeight,
    Map<String, Object?>? poolWeights,
    Map<String, Object?>? extra,
  }) => RandomSteering(
    defaultWeight: defaultWeight ?? this.defaultWeight,
    poolWeights: poolWeights ?? this.poolWeights,
    extra: extra ?? this.extra,
  );
}

class RequestRule {
  const RequestRule({
    this.action,
    this.actionParameters,
    this.categories,
    this.description,
    this.enabled,
    this.exposedCredentialCheck,
    this.expression,
    this.id,
    this.lastUpdated,
    this.logging,
    this.ratelimit,
    this.ref,
    this.version,
    this.extra = const <String, Object?>{},
  });

  factory RequestRule.fromJson(Map<String, Object?> json) => RequestRule(
    action: asString(json['action']),
    actionParameters: asModel(
      json['action_parameters'],
      RequestRuleActionParameters.fromJson,
    ),
    categories: asPrimitiveList<String>(json['categories'], asString),
    description: asString(json['description']),
    enabled: json['enabled'],
    exposedCredentialCheck: asModel(
      json['exposed_credential_check'],
      RuleExposedCredentialCheck.fromJson,
    ),
    expression: asString(json['expression']),
    id: asString(json['id']),
    lastUpdated: asString(json['last_updated']),
    logging: asModel(json['logging'], RuleLogging.fromJson),
    ratelimit: asModel(json['ratelimit'], RuleRatelimit.fromJson),
    ref: asString(json['ref']),
    version: asString(json['version']),
    extra: extraOf(json, _knownKeys),
  );

  /// Allowed values: `transform_response_html`.
  final String? action;
  final RequestRuleActionParameters? actionParameters;

  /// The categories of the rule.
  final List<String>? categories;
  final String? description;
  final Object? enabled;

  /// Configuration for exposed credential checking.
  final RuleExposedCredentialCheck? exposedCredentialCheck;

  /// The expression defining which traffic will match the rule.
  final String? expression;

  /// The unique ID of the rule.
  final String? id;

  /// The timestamp of when the rule was last modified.
  final String? lastUpdated;

  /// An object configuring the rule's logging behavior.
  final RuleLogging? logging;

  /// An object configuring the rule's rate limit behavior.
  final RuleRatelimit? ratelimit;

  /// The reference of the rule (the rule's ID by default).
  final String? ref;

  /// The version of the rule.
  final String? version;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'action',
    'action_parameters',
    'categories',
    'description',
    'enabled',
    'exposed_credential_check',
    'expression',
    'id',
    'last_updated',
    'logging',
    'ratelimit',
    'ref',
    'version',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (action != null) 'action': action!,
    if (actionParameters != null)
      'action_parameters': actionParameters!.toJson(),
    if (categories != null) 'categories': categories!,
    if (description != null) 'description': description!,
    if (enabled != null) 'enabled': enabled!,
    if (exposedCredentialCheck != null)
      'exposed_credential_check': exposedCredentialCheck!.toJson(),
    if (expression != null) 'expression': expression!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (logging != null) 'logging': logging!.toJson(),
    if (ratelimit != null) 'ratelimit': ratelimit!.toJson(),
    if (ref != null) 'ref': ref!,
    if (version != null) 'version': version!,
  };

  RequestRule copyWith({
    String? action,
    RequestRuleActionParameters? actionParameters,
    List<String>? categories,
    String? description,
    Object? enabled,
    RuleExposedCredentialCheck? exposedCredentialCheck,
    String? expression,
    String? id,
    String? lastUpdated,
    RuleLogging? logging,
    RuleRatelimit? ratelimit,
    String? ref,
    String? version,
    Map<String, Object?>? extra,
  }) => RequestRule(
    action: action ?? this.action,
    actionParameters: actionParameters ?? this.actionParameters,
    categories: categories ?? this.categories,
    description: description ?? this.description,
    enabled: enabled ?? this.enabled,
    exposedCredentialCheck:
        exposedCredentialCheck ?? this.exposedCredentialCheck,
    expression: expression ?? this.expression,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    logging: logging ?? this.logging,
    ratelimit: ratelimit ?? this.ratelimit,
    ref: ref ?? this.ref,
    version: version ?? this.version,
    extra: extra ?? this.extra,
  );
}

class RequestRuleActionParameters {
  const RequestRuleActionParameters({
    this.linkMaze,
    this.extra = const <String, Object?>{},
  });

  factory RequestRuleActionParameters.fromJson(Map<String, Object?> json) =>
      RequestRuleActionParameters(
        linkMaze: asMap(json['link_maze']),
        extra: extraOf(json, _knownKeys),
      );

  /// Enables the link maze transformation on the response.
  final Map<String, Object?>? linkMaze;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'link_maze'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (linkMaze != null) 'link_maze': linkMaze!,
  };

  RequestRuleActionParameters copyWith({
    Map<String, Object?>? linkMaze,
    Map<String, Object?>? extra,
  }) => RequestRuleActionParameters(
    linkMaze: linkMaze ?? this.linkMaze,
    extra: extra ?? this.extra,
  );
}

class ResponseRule {
  const ResponseRule({
    this.action,
    this.actionParameters,
    this.categories,
    this.description,
    this.enabled,
    this.exposedCredentialCheck,
    this.expression,
    this.id,
    this.lastUpdated,
    this.logging,
    this.ratelimit,
    this.ref,
    this.version,
    this.extra = const <String, Object?>{},
  });

  factory ResponseRule.fromJson(Map<String, Object?> json) => ResponseRule(
    action: asString(json['action']),
    actionParameters: asModel(
      json['action_parameters'],
      ResponseRuleActionParameters.fromJson,
    ),
    categories: asPrimitiveList<String>(json['categories'], asString),
    description: asString(json['description']),
    enabled: asBool(json['enabled']),
    exposedCredentialCheck: asModel(
      json['exposed_credential_check'],
      RuleExposedCredentialCheck.fromJson,
    ),
    expression: asString(json['expression']),
    id: asString(json['id']),
    lastUpdated: asString(json['last_updated']),
    logging: asModel(json['logging'], RuleLogging.fromJson),
    ratelimit: asModel(json['ratelimit'], RuleRatelimit.fromJson),
    ref: asString(json['ref']),
    version: asString(json['version']),
    extra: extraOf(json, _knownKeys),
  );

  final String? action;
  final ResponseRuleActionParameters? actionParameters;

  /// The categories of the rule.
  final List<String>? categories;
  final String? description;
  final bool? enabled;

  /// Configuration for exposed credential checking.
  final RuleExposedCredentialCheck? exposedCredentialCheck;
  final String? expression;
  final String? id;

  /// The timestamp of when the rule was last modified.
  final String? lastUpdated;

  /// An object configuring the rule's logging behavior.
  final RuleLogging? logging;

  /// An object configuring the rule's rate limit behavior.
  final RuleRatelimit? ratelimit;
  final String? ref;

  /// The version of the rule.
  final String? version;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'action',
    'action_parameters',
    'categories',
    'description',
    'enabled',
    'exposed_credential_check',
    'expression',
    'id',
    'last_updated',
    'logging',
    'ratelimit',
    'ref',
    'version',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (action != null) 'action': action!,
    if (actionParameters != null)
      'action_parameters': actionParameters!.toJson(),
    if (categories != null) 'categories': categories!,
    if (description != null) 'description': description!,
    if (enabled != null) 'enabled': enabled!,
    if (exposedCredentialCheck != null)
      'exposed_credential_check': exposedCredentialCheck!.toJson(),
    if (expression != null) 'expression': expression!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (logging != null) 'logging': logging!.toJson(),
    if (ratelimit != null) 'ratelimit': ratelimit!.toJson(),
    if (ref != null) 'ref': ref!,
    if (version != null) 'version': version!,
  };

  ResponseRule copyWith({
    String? action,
    ResponseRuleActionParameters? actionParameters,
    List<String>? categories,
    String? description,
    bool? enabled,
    RuleExposedCredentialCheck? exposedCredentialCheck,
    String? expression,
    String? id,
    String? lastUpdated,
    RuleLogging? logging,
    RuleRatelimit? ratelimit,
    String? ref,
    String? version,
    Map<String, Object?>? extra,
  }) => ResponseRule(
    action: action ?? this.action,
    actionParameters: actionParameters ?? this.actionParameters,
    categories: categories ?? this.categories,
    description: description ?? this.description,
    enabled: enabled ?? this.enabled,
    exposedCredentialCheck:
        exposedCredentialCheck ?? this.exposedCredentialCheck,
    expression: expression ?? this.expression,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    logging: logging ?? this.logging,
    ratelimit: ratelimit ?? this.ratelimit,
    ref: ref ?? this.ref,
    version: version ?? this.version,
    extra: extra ?? this.extra,
  );
}

class ResponseRuleActionParameters {
  const ResponseRuleActionParameters({
    this.linkMaze,
    this.extra = const <String, Object?>{},
  });

  factory ResponseRuleActionParameters.fromJson(Map<String, Object?> json) =>
      ResponseRuleActionParameters(
        linkMaze: asMap(json['link_maze']),
        extra: extraOf(json, _knownKeys),
      );

  /// Enables the link maze transformation on the response.
  final Map<String, Object?>? linkMaze;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'link_maze'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (linkMaze != null) 'link_maze': linkMaze!,
  };

  ResponseRuleActionParameters copyWith({
    Map<String, Object?>? linkMaze,
    Map<String, Object?>? extra,
  }) => ResponseRuleActionParameters(
    linkMaze: linkMaze ?? this.linkMaze,
    extra: extra ?? this.extra,
  );
}

class Route {
  const Route({
    this.id,
    this.pattern,
    this.script,
    this.extra = const <String, Object?>{},
  });

  factory Route.fromJson(Map<String, Object?> json) => Route(
    id: asString(json['id']),
    pattern: asString(json['pattern']),
    script: asString(json['script']),
    extra: extraOf(json, _knownKeys),
  );

  /// Identifier.
  final String? id;

  /// Pattern to match incoming requests against. [Learn
  /// more](https://developers.cloudflare.com/workers/configuration/routing/routes/#matching-behavior).
  final String? pattern;

  /// Name of the script to run if the route matches.
  final String? script;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id', 'pattern', 'script'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
    if (pattern != null) 'pattern': pattern!,
    if (script != null) 'script': script!,
  };

  Route copyWith({
    String? id,
    String? pattern,
    String? script,
    Map<String, Object?>? extra,
  }) => Route(
    id: id ?? this.id,
    pattern: pattern ?? this.pattern,
    script: script ?? this.script,
    extra: extra ?? this.extra,
  );
}

class Rule {
  const Rule({
    this.allowedModes,
    this.configuration,
    this.createdOn,
    this.id,
    this.mode,
    this.modifiedOn,
    this.notes,
    this.extra = const <String, Object?>{},
  });

  factory Rule.fromJson(Map<String, Object?> json) => Rule(
    allowedModes: asPrimitiveList<String>(json['allowed_modes'], asString),
    configuration: asModel(json['configuration'], Configuration.fromJson),
    createdOn: asString(json['created_on']),
    id: asString(json['id']),
    mode: asString(json['mode']),
    modifiedOn: asString(json['modified_on']),
    notes: asString(json['notes']),
    extra: extraOf(json, _knownKeys),
  );

  /// The available actions that a rule can apply to a matched request.
  final List<String>? allowedModes;

  /// The rule configuration.
  final Configuration? configuration;

  /// The timestamp of when the rule was created.
  final String? createdOn;

  /// The unique identifier of the IP Access rule.
  final String? id;

  /// The action to apply to a matched request. Allowed values: `block`,
  /// `challenge`, `whitelist`, `js_challenge`, `managed_challenge`.
  final String? mode;

  /// The timestamp of when the rule was last modified.
  final String? modifiedOn;

  /// An informative summary of the rule, typically used as a reminder or
  /// explanation.
  final String? notes;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'allowed_modes',
    'configuration',
    'created_on',
    'id',
    'mode',
    'modified_on',
    'notes',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (allowedModes != null) 'allowed_modes': allowedModes!,
    if (configuration != null) 'configuration': configuration!.toJson(),
    if (createdOn != null) 'created_on': createdOn!,
    if (id != null) 'id': id!,
    if (mode != null) 'mode': mode!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (notes != null) 'notes': notes!,
  };

  Rule copyWith({
    List<String>? allowedModes,
    Configuration? configuration,
    String? createdOn,
    String? id,
    String? mode,
    String? modifiedOn,
    String? notes,
    Map<String, Object?>? extra,
  }) => Rule(
    allowedModes: allowedModes ?? this.allowedModes,
    configuration: configuration ?? this.configuration,
    createdOn: createdOn ?? this.createdOn,
    id: id ?? this.id,
    mode: mode ?? this.mode,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    notes: notes ?? this.notes,
    extra: extra ?? this.extra,
  );
}

class Rule2 {
  const Rule2({
    this.group,
    this.anyValidServiceToken,
    this.authContext,
    this.authMethod,
    this.azureAd,
    this.certificate,
    this.commonName,
    this.geo,
    this.devicePosture,
    this.emailDomain,
    this.emailList,
    this.email,
    this.everyone,
    this.externalEvaluation,
    this.githubOrganization,
    this.gsuite,
    this.loginMethod,
    this.ipList,
    this.ip,
    this.okta,
    this.saml,
    this.oidc,
    this.serviceToken,
    this.serviceTokenTag,
    this.linkedAppToken,
    this.userRiskScore,
    this.cloudflareAccountMember,
    this.extra = const <String, Object?>{},
  });

  factory Rule2.fromJson(Map<String, Object?> json) => Rule2(
    group: asModel(json['group'], Rule2Group.fromJson),
    anyValidServiceToken: asMap(json['any_valid_service_token']),
    authContext: asModel(json['auth_context'], Rule2AuthContext.fromJson),
    authMethod: asModel(json['auth_method'], Rule2AuthMethod.fromJson),
    azureAd: asModel(json['azureAD'], Rule2AzureAd.fromJson),
    certificate: asMap(json['certificate']),
    commonName: asModel(json['common_name'], Rule2CommonName.fromJson),
    geo: asModel(json['geo'], Rule2Geo.fromJson),
    devicePosture: asModel(json['device_posture'], Rule2DevicePosture.fromJson),
    emailDomain: asModel(json['email_domain'], Rule2EmailDomain.fromJson),
    emailList: asModel(json['email_list'], Rule2EmailList.fromJson),
    email: asModel(json['email'], Rule2Email.fromJson),
    everyone: asMap(json['everyone']),
    externalEvaluation: asModel(
      json['external_evaluation'],
      Rule2ExternalEvaluation.fromJson,
    ),
    githubOrganization: asModel(
      json['github-organization'],
      Rule2GithubOrganization.fromJson,
    ),
    gsuite: asModel(json['gsuite'], Rule2Gsuite.fromJson),
    loginMethod: asModel(json['login_method'], Rule2LoginMethod.fromJson),
    ipList: asModel(json['ip_list'], Rule2IpList.fromJson),
    ip: asModel(json['ip'], Rule2Ip.fromJson),
    okta: asModel(json['okta'], Rule2Okta.fromJson),
    saml: asModel(json['saml'], Rule2Saml.fromJson),
    oidc: asModel(json['oidc'], Rule2Oidc.fromJson),
    serviceToken: asModel(json['service_token'], Rule2ServiceToken.fromJson),
    serviceTokenTag: asModel(
      json['service_token_tag'],
      Rule2ServiceTokenTag.fromJson,
    ),
    linkedAppToken: asModel(
      json['linked_app_token'],
      Rule2LinkedAppToken.fromJson,
    ),
    userRiskScore: asModel(
      json['user_risk_score'],
      Rule2UserRiskScore.fromJson,
    ),
    cloudflareAccountMember: asModel(
      json['cloudflare_account_member'],
      Rule2CloudflareAccountMember.fromJson,
    ),
    extra: extraOf(json, _knownKeys),
  );

  final Rule2Group? group;

  /// An empty object which matches on all service tokens.
  final Map<String, Object?>? anyValidServiceToken;
  final Rule2AuthContext? authContext;
  final Rule2AuthMethod? authMethod;
  final Rule2AzureAd? azureAd;
  final Map<String, Object?>? certificate;
  final Rule2CommonName? commonName;
  final Rule2Geo? geo;
  final Rule2DevicePosture? devicePosture;
  final Rule2EmailDomain? emailDomain;
  final Rule2EmailList? emailList;
  final Rule2Email? email;

  /// An empty object which matches on all users.
  final Map<String, Object?>? everyone;
  final Rule2ExternalEvaluation? externalEvaluation;
  final Rule2GithubOrganization? githubOrganization;
  final Rule2Gsuite? gsuite;
  final Rule2LoginMethod? loginMethod;
  final Rule2IpList? ipList;
  final Rule2Ip? ip;
  final Rule2Okta? okta;
  final Rule2Saml? saml;
  final Rule2Oidc? oidc;
  final Rule2ServiceToken? serviceToken;
  final Rule2ServiceTokenTag? serviceTokenTag;
  final Rule2LinkedAppToken? linkedAppToken;
  final Rule2UserRiskScore? userRiskScore;
  final Rule2CloudflareAccountMember? cloudflareAccountMember;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'group',
    'any_valid_service_token',
    'auth_context',
    'auth_method',
    'azureAD',
    'certificate',
    'common_name',
    'geo',
    'device_posture',
    'email_domain',
    'email_list',
    'email',
    'everyone',
    'external_evaluation',
    'github-organization',
    'gsuite',
    'login_method',
    'ip_list',
    'ip',
    'okta',
    'saml',
    'oidc',
    'service_token',
    'service_token_tag',
    'linked_app_token',
    'user_risk_score',
    'cloudflare_account_member',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (group != null) 'group': group!.toJson(),
    if (anyValidServiceToken != null)
      'any_valid_service_token': anyValidServiceToken!,
    if (authContext != null) 'auth_context': authContext!.toJson(),
    if (authMethod != null) 'auth_method': authMethod!.toJson(),
    if (azureAd != null) 'azureAD': azureAd!.toJson(),
    if (certificate != null) 'certificate': certificate!,
    if (commonName != null) 'common_name': commonName!.toJson(),
    if (geo != null) 'geo': geo!.toJson(),
    if (devicePosture != null) 'device_posture': devicePosture!.toJson(),
    if (emailDomain != null) 'email_domain': emailDomain!.toJson(),
    if (emailList != null) 'email_list': emailList!.toJson(),
    if (email != null) 'email': email!.toJson(),
    if (everyone != null) 'everyone': everyone!,
    if (externalEvaluation != null)
      'external_evaluation': externalEvaluation!.toJson(),
    if (githubOrganization != null)
      'github-organization': githubOrganization!.toJson(),
    if (gsuite != null) 'gsuite': gsuite!.toJson(),
    if (loginMethod != null) 'login_method': loginMethod!.toJson(),
    if (ipList != null) 'ip_list': ipList!.toJson(),
    if (ip != null) 'ip': ip!.toJson(),
    if (okta != null) 'okta': okta!.toJson(),
    if (saml != null) 'saml': saml!.toJson(),
    if (oidc != null) 'oidc': oidc!.toJson(),
    if (serviceToken != null) 'service_token': serviceToken!.toJson(),
    if (serviceTokenTag != null) 'service_token_tag': serviceTokenTag!.toJson(),
    if (linkedAppToken != null) 'linked_app_token': linkedAppToken!.toJson(),
    if (userRiskScore != null) 'user_risk_score': userRiskScore!.toJson(),
    if (cloudflareAccountMember != null)
      'cloudflare_account_member': cloudflareAccountMember!.toJson(),
  };

  Rule2 copyWith({
    Rule2Group? group,
    Map<String, Object?>? anyValidServiceToken,
    Rule2AuthContext? authContext,
    Rule2AuthMethod? authMethod,
    Rule2AzureAd? azureAd,
    Map<String, Object?>? certificate,
    Rule2CommonName? commonName,
    Rule2Geo? geo,
    Rule2DevicePosture? devicePosture,
    Rule2EmailDomain? emailDomain,
    Rule2EmailList? emailList,
    Rule2Email? email,
    Map<String, Object?>? everyone,
    Rule2ExternalEvaluation? externalEvaluation,
    Rule2GithubOrganization? githubOrganization,
    Rule2Gsuite? gsuite,
    Rule2LoginMethod? loginMethod,
    Rule2IpList? ipList,
    Rule2Ip? ip,
    Rule2Okta? okta,
    Rule2Saml? saml,
    Rule2Oidc? oidc,
    Rule2ServiceToken? serviceToken,
    Rule2ServiceTokenTag? serviceTokenTag,
    Rule2LinkedAppToken? linkedAppToken,
    Rule2UserRiskScore? userRiskScore,
    Rule2CloudflareAccountMember? cloudflareAccountMember,
    Map<String, Object?>? extra,
  }) => Rule2(
    group: group ?? this.group,
    anyValidServiceToken: anyValidServiceToken ?? this.anyValidServiceToken,
    authContext: authContext ?? this.authContext,
    authMethod: authMethod ?? this.authMethod,
    azureAd: azureAd ?? this.azureAd,
    certificate: certificate ?? this.certificate,
    commonName: commonName ?? this.commonName,
    geo: geo ?? this.geo,
    devicePosture: devicePosture ?? this.devicePosture,
    emailDomain: emailDomain ?? this.emailDomain,
    emailList: emailList ?? this.emailList,
    email: email ?? this.email,
    everyone: everyone ?? this.everyone,
    externalEvaluation: externalEvaluation ?? this.externalEvaluation,
    githubOrganization: githubOrganization ?? this.githubOrganization,
    gsuite: gsuite ?? this.gsuite,
    loginMethod: loginMethod ?? this.loginMethod,
    ipList: ipList ?? this.ipList,
    ip: ip ?? this.ip,
    okta: okta ?? this.okta,
    saml: saml ?? this.saml,
    oidc: oidc ?? this.oidc,
    serviceToken: serviceToken ?? this.serviceToken,
    serviceTokenTag: serviceTokenTag ?? this.serviceTokenTag,
    linkedAppToken: linkedAppToken ?? this.linkedAppToken,
    userRiskScore: userRiskScore ?? this.userRiskScore,
    cloudflareAccountMember:
        cloudflareAccountMember ?? this.cloudflareAccountMember,
    extra: extra ?? this.extra,
  );
}

class Rule2AuthContext {
  const Rule2AuthContext({
    this.acId,
    this.id,
    this.identityProviderId,
    this.extra = const <String, Object?>{},
  });

  factory Rule2AuthContext.fromJson(Map<String, Object?> json) =>
      Rule2AuthContext(
        acId: asString(json['ac_id']),
        id: asString(json['id']),
        identityProviderId: asString(json['identity_provider_id']),
        extra: extraOf(json, _knownKeys),
      );

  /// The ACID of an Authentication context.
  final String? acId;

  /// The ID of an Authentication context.
  final String? id;

  /// The ID of your Azure identity provider.
  final String? identityProviderId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'ac_id', 'id', 'identity_provider_id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (acId != null) 'ac_id': acId!,
    if (id != null) 'id': id!,
    if (identityProviderId != null) 'identity_provider_id': identityProviderId!,
  };

  Rule2AuthContext copyWith({
    String? acId,
    String? id,
    String? identityProviderId,
    Map<String, Object?>? extra,
  }) => Rule2AuthContext(
    acId: acId ?? this.acId,
    id: id ?? this.id,
    identityProviderId: identityProviderId ?? this.identityProviderId,
    extra: extra ?? this.extra,
  );
}

class Rule2AuthMethod {
  const Rule2AuthMethod({
    this.authMethod,
    this.extra = const <String, Object?>{},
  });

  factory Rule2AuthMethod.fromJson(Map<String, Object?> json) =>
      Rule2AuthMethod(
        authMethod: asString(json['auth_method']),
        extra: extraOf(json, _knownKeys),
      );

  /// The type of authentication method
  /// https://datatracker.ietf.org/doc/html/rfc8176#section-2.
  final String? authMethod;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'auth_method'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (authMethod != null) 'auth_method': authMethod!,
  };

  Rule2AuthMethod copyWith({String? authMethod, Map<String, Object?>? extra}) =>
      Rule2AuthMethod(
        authMethod: authMethod ?? this.authMethod,
        extra: extra ?? this.extra,
      );
}

class Rule2AzureAd {
  const Rule2AzureAd({
    this.id,
    this.identityProviderId,
    this.extra = const <String, Object?>{},
  });

  factory Rule2AzureAd.fromJson(Map<String, Object?> json) => Rule2AzureAd(
    id: asString(json['id']),
    identityProviderId: asString(json['identity_provider_id']),
    extra: extraOf(json, _knownKeys),
  );

  /// The ID of an Azure group.
  final String? id;

  /// The ID of your Azure identity provider.
  final String? identityProviderId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id', 'identity_provider_id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
    if (identityProviderId != null) 'identity_provider_id': identityProviderId!,
  };

  Rule2AzureAd copyWith({
    String? id,
    String? identityProviderId,
    Map<String, Object?>? extra,
  }) => Rule2AzureAd(
    id: id ?? this.id,
    identityProviderId: identityProviderId ?? this.identityProviderId,
    extra: extra ?? this.extra,
  );
}

class Rule2CloudflareAccountMember {
  const Rule2CloudflareAccountMember({
    this.accountId,
    this.extra = const <String, Object?>{},
  });

  factory Rule2CloudflareAccountMember.fromJson(Map<String, Object?> json) =>
      Rule2CloudflareAccountMember(
        accountId: asString(json['account_id']),
        extra: extraOf(json, _knownKeys),
      );

  /// Identifier.
  final String? accountId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'account_id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (accountId != null) 'account_id': accountId!,
  };

  Rule2CloudflareAccountMember copyWith({
    String? accountId,
    Map<String, Object?>? extra,
  }) => Rule2CloudflareAccountMember(
    accountId: accountId ?? this.accountId,
    extra: extra ?? this.extra,
  );
}

class Rule2CommonName {
  const Rule2CommonName({
    this.commonName,
    this.extra = const <String, Object?>{},
  });

  factory Rule2CommonName.fromJson(Map<String, Object?> json) =>
      Rule2CommonName(
        commonName: asString(json['common_name']),
        extra: extraOf(json, _knownKeys),
      );

  /// The common name to match.
  final String? commonName;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'common_name'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (commonName != null) 'common_name': commonName!,
  };

  Rule2CommonName copyWith({String? commonName, Map<String, Object?>? extra}) =>
      Rule2CommonName(
        commonName: commonName ?? this.commonName,
        extra: extra ?? this.extra,
      );
}

class Rule2DevicePosture {
  const Rule2DevicePosture({
    this.accountId,
    this.integrationUid,
    this.extra = const <String, Object?>{},
  });

  factory Rule2DevicePosture.fromJson(Map<String, Object?> json) =>
      Rule2DevicePosture(
        accountId: asString(json['account_id']),
        integrationUid: asString(json['integration_uid']),
        extra: extraOf(json, _knownKeys),
      );

  /// Identifier.
  final String? accountId;

  /// The ID of a device posture integration.
  final String? integrationUid;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'account_id', 'integration_uid'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (accountId != null) 'account_id': accountId!,
    if (integrationUid != null) 'integration_uid': integrationUid!,
  };

  Rule2DevicePosture copyWith({
    String? accountId,
    String? integrationUid,
    Map<String, Object?>? extra,
  }) => Rule2DevicePosture(
    accountId: accountId ?? this.accountId,
    integrationUid: integrationUid ?? this.integrationUid,
    extra: extra ?? this.extra,
  );
}

class Rule2Email {
  const Rule2Email({this.email, this.extra = const <String, Object?>{}});

  factory Rule2Email.fromJson(Map<String, Object?> json) => Rule2Email(
    email: asString(json['email']),
    extra: extraOf(json, _knownKeys),
  );

  /// The email of the user.
  final String? email;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'email'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (email != null) 'email': email!,
  };

  Rule2Email copyWith({String? email, Map<String, Object?>? extra}) =>
      Rule2Email(email: email ?? this.email, extra: extra ?? this.extra);
}

class Rule2EmailDomain {
  const Rule2EmailDomain({this.domain, this.extra = const <String, Object?>{}});

  factory Rule2EmailDomain.fromJson(Map<String, Object?> json) =>
      Rule2EmailDomain(
        domain: asString(json['domain']),
        extra: extraOf(json, _knownKeys),
      );

  /// The email domain to match.
  final String? domain;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'domain'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (domain != null) 'domain': domain!,
  };

  Rule2EmailDomain copyWith({String? domain, Map<String, Object?>? extra}) =>
      Rule2EmailDomain(
        domain: domain ?? this.domain,
        extra: extra ?? this.extra,
      );
}

class Rule2EmailList {
  const Rule2EmailList({this.id, this.extra = const <String, Object?>{}});

  factory Rule2EmailList.fromJson(Map<String, Object?> json) => Rule2EmailList(
    id: asString(json['id']),
    extra: extraOf(json, _knownKeys),
  );

  /// The ID of a previously created email list.
  final String? id;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
  };

  Rule2EmailList copyWith({String? id, Map<String, Object?>? extra}) =>
      Rule2EmailList(id: id ?? this.id, extra: extra ?? this.extra);
}

class Rule2ExternalEvaluation {
  const Rule2ExternalEvaluation({
    this.evaluateUrl,
    this.keysUrl,
    this.extra = const <String, Object?>{},
  });

  factory Rule2ExternalEvaluation.fromJson(Map<String, Object?> json) =>
      Rule2ExternalEvaluation(
        evaluateUrl: asString(json['evaluate_url']),
        keysUrl: asString(json['keys_url']),
        extra: extraOf(json, _knownKeys),
      );

  /// The API endpoint containing your business logic.
  final String? evaluateUrl;

  /// The API endpoint containing the key that Access uses to verify that the
  /// response came from your API.
  final String? keysUrl;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'evaluate_url', 'keys_url'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (evaluateUrl != null) 'evaluate_url': evaluateUrl!,
    if (keysUrl != null) 'keys_url': keysUrl!,
  };

  Rule2ExternalEvaluation copyWith({
    String? evaluateUrl,
    String? keysUrl,
    Map<String, Object?>? extra,
  }) => Rule2ExternalEvaluation(
    evaluateUrl: evaluateUrl ?? this.evaluateUrl,
    keysUrl: keysUrl ?? this.keysUrl,
    extra: extra ?? this.extra,
  );
}

class Rule2Geo {
  const Rule2Geo({this.countryCode, this.extra = const <String, Object?>{}});

  factory Rule2Geo.fromJson(Map<String, Object?> json) => Rule2Geo(
    countryCode: asString(json['country_code']),
    extra: extraOf(json, _knownKeys),
  );

  /// The country code that should be matched.
  final String? countryCode;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'country_code'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (countryCode != null) 'country_code': countryCode!,
  };

  Rule2Geo copyWith({String? countryCode, Map<String, Object?>? extra}) =>
      Rule2Geo(
        countryCode: countryCode ?? this.countryCode,
        extra: extra ?? this.extra,
      );
}

class Rule2GithubOrganization {
  const Rule2GithubOrganization({
    this.identityProviderId,
    this.name,
    this.team,
    this.extra = const <String, Object?>{},
  });

  factory Rule2GithubOrganization.fromJson(Map<String, Object?> json) =>
      Rule2GithubOrganization(
        identityProviderId: asString(json['identity_provider_id']),
        name: asString(json['name']),
        team: asString(json['team']),
        extra: extraOf(json, _knownKeys),
      );

  /// The ID of your Github identity provider.
  final String? identityProviderId;

  /// The name of the organization.
  final String? name;

  /// The name of the team
  final String? team;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'identity_provider_id',
    'name',
    'team',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (identityProviderId != null) 'identity_provider_id': identityProviderId!,
    if (name != null) 'name': name!,
    if (team != null) 'team': team!,
  };

  Rule2GithubOrganization copyWith({
    String? identityProviderId,
    String? name,
    String? team,
    Map<String, Object?>? extra,
  }) => Rule2GithubOrganization(
    identityProviderId: identityProviderId ?? this.identityProviderId,
    name: name ?? this.name,
    team: team ?? this.team,
    extra: extra ?? this.extra,
  );
}

class Rule2Group {
  const Rule2Group({this.id, this.extra = const <String, Object?>{}});

  factory Rule2Group.fromJson(Map<String, Object?> json) =>
      Rule2Group(id: asString(json['id']), extra: extraOf(json, _knownKeys));

  /// The ID of a previously created Access group.
  final String? id;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
  };

  Rule2Group copyWith({String? id, Map<String, Object?>? extra}) =>
      Rule2Group(id: id ?? this.id, extra: extra ?? this.extra);
}

class Rule2Gsuite {
  const Rule2Gsuite({
    this.email,
    this.identityProviderId,
    this.extra = const <String, Object?>{},
  });

  factory Rule2Gsuite.fromJson(Map<String, Object?> json) => Rule2Gsuite(
    email: asString(json['email']),
    identityProviderId: asString(json['identity_provider_id']),
    extra: extraOf(json, _knownKeys),
  );

  /// The email of the Google Workspace group.
  final String? email;

  /// The ID of your Google Workspace identity provider.
  final String? identityProviderId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'email', 'identity_provider_id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (email != null) 'email': email!,
    if (identityProviderId != null) 'identity_provider_id': identityProviderId!,
  };

  Rule2Gsuite copyWith({
    String? email,
    String? identityProviderId,
    Map<String, Object?>? extra,
  }) => Rule2Gsuite(
    email: email ?? this.email,
    identityProviderId: identityProviderId ?? this.identityProviderId,
    extra: extra ?? this.extra,
  );
}

class Rule2Ip {
  const Rule2Ip({this.ip, this.extra = const <String, Object?>{}});

  factory Rule2Ip.fromJson(Map<String, Object?> json) =>
      Rule2Ip(ip: asString(json['ip']), extra: extraOf(json, _knownKeys));

  /// An IPv4 or IPv6 CIDR block.
  final String? ip;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'ip'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (ip != null) 'ip': ip!,
  };

  Rule2Ip copyWith({String? ip, Map<String, Object?>? extra}) =>
      Rule2Ip(ip: ip ?? this.ip, extra: extra ?? this.extra);
}

class Rule2IpList {
  const Rule2IpList({this.id, this.extra = const <String, Object?>{}});

  factory Rule2IpList.fromJson(Map<String, Object?> json) =>
      Rule2IpList(id: asString(json['id']), extra: extraOf(json, _knownKeys));

  /// The ID of a previously created IP list.
  final String? id;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
  };

  Rule2IpList copyWith({String? id, Map<String, Object?>? extra}) =>
      Rule2IpList(id: id ?? this.id, extra: extra ?? this.extra);
}

class Rule2LinkedAppToken {
  const Rule2LinkedAppToken({
    this.appUid,
    this.extra = const <String, Object?>{},
  });

  factory Rule2LinkedAppToken.fromJson(Map<String, Object?> json) =>
      Rule2LinkedAppToken(
        appUid: asString(json['app_uid']),
        extra: extraOf(json, _knownKeys),
      );

  /// The ID of an Access OIDC SaaS application
  final String? appUid;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'app_uid'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (appUid != null) 'app_uid': appUid!,
  };

  Rule2LinkedAppToken copyWith({String? appUid, Map<String, Object?>? extra}) =>
      Rule2LinkedAppToken(
        appUid: appUid ?? this.appUid,
        extra: extra ?? this.extra,
      );
}

class Rule2LoginMethod {
  const Rule2LoginMethod({this.id, this.extra = const <String, Object?>{}});

  factory Rule2LoginMethod.fromJson(Map<String, Object?> json) =>
      Rule2LoginMethod(
        id: asString(json['id']),
        extra: extraOf(json, _knownKeys),
      );

  /// The ID of an identity provider.
  final String? id;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
  };

  Rule2LoginMethod copyWith({String? id, Map<String, Object?>? extra}) =>
      Rule2LoginMethod(id: id ?? this.id, extra: extra ?? this.extra);
}

class Rule2Oidc {
  const Rule2Oidc({
    this.claimName,
    this.claimValue,
    this.identityProviderId,
    this.extra = const <String, Object?>{},
  });

  factory Rule2Oidc.fromJson(Map<String, Object?> json) => Rule2Oidc(
    claimName: asString(json['claim_name']),
    claimValue: asString(json['claim_value']),
    identityProviderId: asString(json['identity_provider_id']),
    extra: extraOf(json, _knownKeys),
  );

  /// The name of the OIDC claim.
  final String? claimName;

  /// The OIDC claim value to look for.
  final String? claimValue;

  /// The ID of your OIDC identity provider.
  final String? identityProviderId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'claim_name',
    'claim_value',
    'identity_provider_id',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (claimName != null) 'claim_name': claimName!,
    if (claimValue != null) 'claim_value': claimValue!,
    if (identityProviderId != null) 'identity_provider_id': identityProviderId!,
  };

  Rule2Oidc copyWith({
    String? claimName,
    String? claimValue,
    String? identityProviderId,
    Map<String, Object?>? extra,
  }) => Rule2Oidc(
    claimName: claimName ?? this.claimName,
    claimValue: claimValue ?? this.claimValue,
    identityProviderId: identityProviderId ?? this.identityProviderId,
    extra: extra ?? this.extra,
  );
}

class Rule2Okta {
  const Rule2Okta({
    this.identityProviderId,
    this.name,
    this.extra = const <String, Object?>{},
  });

  factory Rule2Okta.fromJson(Map<String, Object?> json) => Rule2Okta(
    identityProviderId: asString(json['identity_provider_id']),
    name: asString(json['name']),
    extra: extraOf(json, _knownKeys),
  );

  /// The ID of your Okta identity provider.
  final String? identityProviderId;

  /// The name of the Okta group.
  final String? name;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'identity_provider_id', 'name'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (identityProviderId != null) 'identity_provider_id': identityProviderId!,
    if (name != null) 'name': name!,
  };

  Rule2Okta copyWith({
    String? identityProviderId,
    String? name,
    Map<String, Object?>? extra,
  }) => Rule2Okta(
    identityProviderId: identityProviderId ?? this.identityProviderId,
    name: name ?? this.name,
    extra: extra ?? this.extra,
  );
}

class Rule2Saml {
  const Rule2Saml({
    this.attributeName,
    this.attributeValue,
    this.identityProviderId,
    this.extra = const <String, Object?>{},
  });

  factory Rule2Saml.fromJson(Map<String, Object?> json) => Rule2Saml(
    attributeName: asString(json['attribute_name']),
    attributeValue: asString(json['attribute_value']),
    identityProviderId: asString(json['identity_provider_id']),
    extra: extraOf(json, _knownKeys),
  );

  /// The name of the SAML attribute.
  final String? attributeName;

  /// The SAML attribute value to look for.
  final String? attributeValue;

  /// The ID of your SAML identity provider.
  final String? identityProviderId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'attribute_name',
    'attribute_value',
    'identity_provider_id',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (attributeName != null) 'attribute_name': attributeName!,
    if (attributeValue != null) 'attribute_value': attributeValue!,
    if (identityProviderId != null) 'identity_provider_id': identityProviderId!,
  };

  Rule2Saml copyWith({
    String? attributeName,
    String? attributeValue,
    String? identityProviderId,
    Map<String, Object?>? extra,
  }) => Rule2Saml(
    attributeName: attributeName ?? this.attributeName,
    attributeValue: attributeValue ?? this.attributeValue,
    identityProviderId: identityProviderId ?? this.identityProviderId,
    extra: extra ?? this.extra,
  );
}

class Rule2ServiceToken {
  const Rule2ServiceToken({
    this.tokenId,
    this.extra = const <String, Object?>{},
  });

  factory Rule2ServiceToken.fromJson(Map<String, Object?> json) =>
      Rule2ServiceToken(
        tokenId: asString(json['token_id']),
        extra: extraOf(json, _knownKeys),
      );

  /// The ID of a Service Token.
  final String? tokenId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'token_id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (tokenId != null) 'token_id': tokenId!,
  };

  Rule2ServiceToken copyWith({String? tokenId, Map<String, Object?>? extra}) =>
      Rule2ServiceToken(
        tokenId: tokenId ?? this.tokenId,
        extra: extra ?? this.extra,
      );
}

class Rule2ServiceTokenTag {
  const Rule2ServiceTokenTag({
    this.key,
    this.value,
    this.extra = const <String, Object?>{},
  });

  factory Rule2ServiceTokenTag.fromJson(Map<String, Object?> json) =>
      Rule2ServiceTokenTag(
        key: asString(json['key']),
        value: asString(json['value']),
        extra: extraOf(json, _knownKeys),
      );

  /// The tag key to match. Keys are case-sensitive and may contain Unicode
  /// letters and digits, underscores, periods, and hyphens.
  final String? key;

  /// The tag value to match. Values are case-sensitive, preserve whitespace, and
  /// must not contain NUL characters.
  final String? value;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'key', 'value'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (key != null) 'key': key!,
    if (value != null) 'value': value!,
  };

  Rule2ServiceTokenTag copyWith({
    String? key,
    String? value,
    Map<String, Object?>? extra,
  }) => Rule2ServiceTokenTag(
    key: key ?? this.key,
    value: value ?? this.value,
    extra: extra ?? this.extra,
  );
}

class Rule2UserRiskScore {
  const Rule2UserRiskScore({
    this.userRiskScore,
    this.extra = const <String, Object?>{},
  });

  factory Rule2UserRiskScore.fromJson(Map<String, Object?> json) =>
      Rule2UserRiskScore(
        userRiskScore: asPrimitiveList<String>(
          json['user_risk_score'],
          asString,
        ),
        extra: extraOf(json, _knownKeys),
      );

  /// A list of risk score levels to match. Values can be low, medium, high, or
  /// unscored.
  final List<String>? userRiskScore;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'user_risk_score'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (userRiskScore != null) 'user_risk_score': userRiskScore!,
  };

  Rule2UserRiskScore copyWith({
    List<String>? userRiskScore,
    Map<String, Object?>? extra,
  }) => Rule2UserRiskScore(
    userRiskScore: userRiskScore ?? this.userRiskScore,
    extra: extra ?? this.extra,
  );
}

/// Actions pattern.
class RuleAction {
  const RuleAction({
    this.type_,
    this.value,
    this.extra = const <String, Object?>{},
  });

  factory RuleAction.fromJson(Map<String, Object?> json) => RuleAction(
    type_: asString(json['type']),
    value: asPrimitiveList<String>(json['value'], asString),
    extra: extraOf(json, _knownKeys),
  );

  /// Type of supported action. Allowed values: `drop`, `forward`, `worker`.
  final String? type_;

  /// List of values for the action. Currently limited to a single value.
  final List<String>? value;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'type', 'value'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (type_ != null) 'type': type_!,
    if (value != null) 'value': value!,
  };

  RuleAction copyWith({
    String? type_,
    List<String>? value,
    Map<String, Object?>? extra,
  }) => RuleAction(
    type_: type_ ?? this.type_,
    value: value ?? this.value,
    extra: extra ?? this.extra,
  );
}

/// Configuration for exposed credential checking.
class RuleExposedCredentialCheck {
  const RuleExposedCredentialCheck({
    this.passwordExpression,
    this.usernameExpression,
    this.extra = const <String, Object?>{},
  });

  factory RuleExposedCredentialCheck.fromJson(Map<String, Object?> json) =>
      RuleExposedCredentialCheck(
        passwordExpression: asString(json['password_expression']),
        usernameExpression: asString(json['username_expression']),
        extra: extraOf(json, _knownKeys),
      );

  /// An expression that selects the password used in the credentials check.
  final String? passwordExpression;

  /// An expression that selects the user ID used in the credentials check.
  final String? usernameExpression;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'password_expression',
    'username_expression',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (passwordExpression != null) 'password_expression': passwordExpression!,
    if (usernameExpression != null) 'username_expression': usernameExpression!,
  };

  RuleExposedCredentialCheck copyWith({
    String? passwordExpression,
    String? usernameExpression,
    Map<String, Object?>? extra,
  }) => RuleExposedCredentialCheck(
    passwordExpression: passwordExpression ?? this.passwordExpression,
    usernameExpression: usernameExpression ?? this.usernameExpression,
    extra: extra ?? this.extra,
  );
}

/// An object configuring the rule's logging behavior.
class RuleLogging {
  const RuleLogging({this.enabled, this.extra = const <String, Object?>{}});

  factory RuleLogging.fromJson(Map<String, Object?> json) => RuleLogging(
    enabled: asBool(json['enabled']),
    extra: extraOf(json, _knownKeys),
  );

  /// Whether to generate a log when the rule matches.
  final bool? enabled;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'enabled'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
  };

  RuleLogging copyWith({bool? enabled, Map<String, Object?>? extra}) =>
      RuleLogging(enabled: enabled ?? this.enabled, extra: extra ?? this.extra);
}

/// Matching pattern to forward your actions.
class RuleMatcher {
  const RuleMatcher({
    this.field,
    this.type_,
    this.value,
    this.extra = const <String, Object?>{},
  });

  factory RuleMatcher.fromJson(Map<String, Object?> json) => RuleMatcher(
    field: asString(json['field']),
    type_: asString(json['type']),
    value: asString(json['value']),
    extra: extraOf(json, _knownKeys),
  );

  /// Field for type matcher. Required for `literal` matchers, and must be `to`.
  /// Allowed values: `to`.
  final String? field;

  /// Type of matcher. Allowed values: `all`, `literal`.
  final String? type_;

  /// Value for matcher.
  final String? value;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'field', 'type', 'value'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (field != null) 'field': field!,
    if (type_ != null) 'type': type_!,
    if (value != null) 'value': value!,
  };

  RuleMatcher copyWith({
    String? field,
    String? type_,
    String? value,
    Map<String, Object?>? extra,
  }) => RuleMatcher(
    field: field ?? this.field,
    type_: type_ ?? this.type_,
    value: value ?? this.value,
    extra: extra ?? this.extra,
  );
}

/// A collection of overrides to apply when this rule's condition (or a pool
/// set's `match`) is true. All fields are optional.
class RuleOverrides {
  const RuleOverrides({
    this.adaptiveRouting,
    this.countryPools,
    this.defaultPools,
    this.fallbackPool,
    this.locationStrategy,
    this.poolDefaultWeight,
    this.poolWeights,
    this.pools,
    this.popPools,
    this.randomSteering,
    this.regionPools,
    this.sessionAffinity,
    this.sessionAffinityAttributes,
    this.sessionAffinityTtl,
    this.steeringPolicy,
    this.ttl,
    this.extra = const <String, Object?>{},
  });

  factory RuleOverrides.fromJson(Map<String, Object?> json) => RuleOverrides(
    adaptiveRouting: asModel(
      json['adaptive_routing'],
      AdaptiveRouting.fromJson,
    ),
    countryPools: asMap(json['country_pools']),
    defaultPools: asPrimitiveList<String>(json['default_pools'], asString),
    fallbackPool: asString(json['fallback_pool']),
    locationStrategy: asModel(
      json['location_strategy'],
      LocationStrategy.fromJson,
    ),
    poolDefaultWeight: asNum(json['pool_default_weight']),
    poolWeights: asMap(json['pool_weights']),
    pools: asPrimitiveList<String>(json['pools'], asString),
    popPools: asMap(json['pop_pools']),
    randomSteering: asModel(
      json['random_steering'],
      RuleOverridesRandomSteering.fromJson,
    ),
    regionPools: asMap(json['region_pools']),
    sessionAffinity: asString(json['session_affinity']),
    sessionAffinityAttributes: asModel(
      json['session_affinity_attributes'],
      SessionAffinityAttributes.fromJson,
    ),
    sessionAffinityTtl: asNum(json['session_affinity_ttl']),
    steeringPolicy: asString(json['steering_policy']),
    ttl: asNum(json['ttl']),
    extra: extraOf(json, _knownKeys),
  );

  /// Controls features that modify the routing of requests to pools and origins
  /// in response to dynamic conditions, such as during the interval between
  /// active health monitoring requests. For example, zero-downtime failover
  /// occurs immediately when an origin becomes unavailable due to HTTP 521, 522,
  /// or 523 response codes. If there is another healthy origin in the same pool,
  /// the request is retried once against this alternate origin.
  final AdaptiveRouting? adaptiveRouting;

  /// A mapping of country codes to a list of pool IDs (ordered by their failover
  /// priority) for the given country. Any country not explicitly defined will
  /// fall back to using the corresponding region_pool mapping if it exists else
  /// to default_pools.
  final Map<String, Object?>? countryPools;

  /// A list of pool IDs ordered by their failover priority. Pools defined here
  /// are used by default, or when region_pools are not configured for a given
  /// region.
  final List<String>? defaultPools;

  /// The pool ID to use when all other pools are detected as unhealthy.
  final String? fallbackPool;

  /// Controls location-based steering for non-proxied requests. See
  /// `steering_policy` to learn how steering is affected.
  final LocationStrategy? locationStrategy;

  /// The default weight for pools not listed in `pool_weights`. The declarative
  /// alternative to `random_steering.default_weight`; mutually exclusive with
  /// `random_steering`.
  final num? poolDefaultWeight;

  /// A mapping of pool IDs to custom weights, relative to the other pools. The
  /// declarative alternative to `random_steering.pool_weights`; mutually
  /// exclusive with `random_steering`.
  final Map<String, Object?>? poolWeights;

  /// A flat, ordered list of pool IDs to route the matched audience to. Replaces
  /// the resolved topology with exactly these pools. Mutually exclusive with
  /// `fixed_response`.
  final List<String>? pools;

  /// Enterprise only: A mapping of Cloudflare PoP identifiers to a list of pool
  /// IDs (ordered by their failover priority) for the PoP (datacenter). Any PoPs
  /// not explicitly defined will fall back to using the corresponding
  /// country_pool, then region_pool mapping if it exists else to default_pools.
  final Map<String, Object?>? popPools;

  /// Configures pool weights for a rule override. An omitted default_weight
  /// inherits the load balancer's default weight. - `steering_policy="random"`: A
  /// random pool is selected with probability proportional to pool weights. -
  /// `steering_policy="least_outstanding_requests"`: Use pool weights to scale
  /// each pool's outstanding requests. - `steering_policy="least_connections"`:
  /// Use pool weights to scale each pool's open connections.
  final RuleOverridesRandomSteering? randomSteering;

  /// A mapping of region codes to a list of pool IDs (ordered by their failover
  /// priority) for the given region. Any regions not explicitly defined will fall
  /// back to using default_pools.
  final Map<String, Object?>? regionPools;

  /// Specifies the type of session affinity the load balancer should use unless
  /// specified as `"none"`. The supported types are: - `"cookie"`: On the first
  /// request to a proxied load balancer, a cookie is generated, encoding
  /// information of which origin the request will be forwarded to. Subsequent
  /// requests, by the same client to the same load balancer, will be sent to the
  /// origin server the cookie encodes, for the duration of the cookie and as long
  /// as the origin server remains healthy. If the cookie has expired or the
  /// origin server is unhealthy, then a new origin server is calculated and used.
  /// - `"ip_cookie"`: Behaves the same as `"cookie"` except the initial origin
  /// selection is stable and based on the client's ip address. - `"header"`: On
  /// the first request to a proxied load balancer, a session key based on the
  /// configured HTTP headers (see `session_affinity_attributes.headers`) is
  /// generated, encoding the request headers used for storing in the load
  /// balancer session state which origin the request will be forwarded to.
  /// Subsequent requests to the load balancer with the same headers will be sent
  /// to the same origin server, for the duration of the session and as long as
  /// the origin server remains healthy. If the session has been idle for the
  /// duration of `session_affinity_ttl` seconds or the origin server is
  /// unhealthy, then a new origin server is calculated and used. See `headers` in
  /// `session_affinity_attributes` for additional required configuration. Allowed
  /// values: `none`, `cookie`, `ip_cookie`, `header`.
  final String? sessionAffinity;

  /// Configures attributes for session affinity.
  final SessionAffinityAttributes? sessionAffinityAttributes;

  /// Time, in seconds, until a client's session expires after being created. Once
  /// the expiry time has been reached, subsequent requests may get sent to a
  /// different origin server. The accepted ranges per `session_affinity` policy
  /// are: - `"cookie"` / `"ip_cookie"`: The current default of 23 hours will be
  /// used unless explicitly set. The accepted range of values is between [1800,
  /// 604800]. - `"header"`: The current default of 1800 seconds will be used
  /// unless explicitly set. The accepted range of values is between [30, 3600].
  /// Note: With session affinity by header, sessions only expire after they
  /// haven't been used for the number of seconds specified.
  final num? sessionAffinityTtl;

  /// Steering Policy for this load balancer. - `"off"`: Use `default_pools`. -
  /// `"geo"`: Use `region_pools`/`country_pools`/`pop_pools`. For non-proxied
  /// requests, the country for `country_pools` is determined by
  /// `location_strategy`. - `"random"`: Select a pool randomly. -
  /// `"dynamic_latency"`: Use round trip time to select the closest pool in
  /// default_pools (requires pool health checks). - `"proximity"`: Use the pools'
  /// latitude and longitude to select the closest pool using the Cloudflare PoP
  /// location for proxied requests or the location determined by
  /// `location_strategy` for non-proxied requests. -
  /// `"least_outstanding_requests"`: Select a pool by taking into consideration
  /// `random_steering` weights, as well as each pool's number of outstanding
  /// requests. Pools with more pending requests are weighted proportionately less
  /// relative to others. - `"least_connections"`: Select a pool by taking into
  /// consideration `random_steering` weights, as well as each pool's number of
  /// open connections. Pools with more open connections are weighted
  /// proportionately less relative to others. Supported for HTTP/1 and HTTP/2
  /// connections. - `""`: Will map to `"geo"` if you use
  /// `region_pools`/`country_pools`/`pop_pools` otherwise `"off"`. Allowed
  /// values: `off`, `geo`, `random`, `dynamic_latency`, `proximity`,
  /// `least_outstanding_requests`, `least_connections`, ``.
  final String? steeringPolicy;

  /// Time to live (TTL) of the DNS entry for the IP address returned by this load
  /// balancer. This only applies to gray-clouded (unproxied) load balancers.
  final num? ttl;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'adaptive_routing',
    'country_pools',
    'default_pools',
    'fallback_pool',
    'location_strategy',
    'pool_default_weight',
    'pool_weights',
    'pools',
    'pop_pools',
    'random_steering',
    'region_pools',
    'session_affinity',
    'session_affinity_attributes',
    'session_affinity_ttl',
    'steering_policy',
    'ttl',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (adaptiveRouting != null) 'adaptive_routing': adaptiveRouting!.toJson(),
    if (countryPools != null) 'country_pools': countryPools!,
    if (defaultPools != null) 'default_pools': defaultPools!,
    if (fallbackPool != null) 'fallback_pool': fallbackPool!,
    if (locationStrategy != null)
      'location_strategy': locationStrategy!.toJson(),
    if (poolDefaultWeight != null) 'pool_default_weight': poolDefaultWeight!,
    if (poolWeights != null) 'pool_weights': poolWeights!,
    if (pools != null) 'pools': pools!,
    if (popPools != null) 'pop_pools': popPools!,
    if (randomSteering != null) 'random_steering': randomSteering!.toJson(),
    if (regionPools != null) 'region_pools': regionPools!,
    if (sessionAffinity != null) 'session_affinity': sessionAffinity!,
    if (sessionAffinityAttributes != null)
      'session_affinity_attributes': sessionAffinityAttributes!.toJson(),
    if (sessionAffinityTtl != null) 'session_affinity_ttl': sessionAffinityTtl!,
    if (steeringPolicy != null) 'steering_policy': steeringPolicy!,
    if (ttl != null) 'ttl': ttl!,
  };

  RuleOverrides copyWith({
    AdaptiveRouting? adaptiveRouting,
    Map<String, Object?>? countryPools,
    List<String>? defaultPools,
    String? fallbackPool,
    LocationStrategy? locationStrategy,
    num? poolDefaultWeight,
    Map<String, Object?>? poolWeights,
    List<String>? pools,
    Map<String, Object?>? popPools,
    RuleOverridesRandomSteering? randomSteering,
    Map<String, Object?>? regionPools,
    String? sessionAffinity,
    SessionAffinityAttributes? sessionAffinityAttributes,
    num? sessionAffinityTtl,
    String? steeringPolicy,
    num? ttl,
    Map<String, Object?>? extra,
  }) => RuleOverrides(
    adaptiveRouting: adaptiveRouting ?? this.adaptiveRouting,
    countryPools: countryPools ?? this.countryPools,
    defaultPools: defaultPools ?? this.defaultPools,
    fallbackPool: fallbackPool ?? this.fallbackPool,
    locationStrategy: locationStrategy ?? this.locationStrategy,
    poolDefaultWeight: poolDefaultWeight ?? this.poolDefaultWeight,
    poolWeights: poolWeights ?? this.poolWeights,
    pools: pools ?? this.pools,
    popPools: popPools ?? this.popPools,
    randomSteering: randomSteering ?? this.randomSteering,
    regionPools: regionPools ?? this.regionPools,
    sessionAffinity: sessionAffinity ?? this.sessionAffinity,
    sessionAffinityAttributes:
        sessionAffinityAttributes ?? this.sessionAffinityAttributes,
    sessionAffinityTtl: sessionAffinityTtl ?? this.sessionAffinityTtl,
    steeringPolicy: steeringPolicy ?? this.steeringPolicy,
    ttl: ttl ?? this.ttl,
    extra: extra ?? this.extra,
  );
}

/// Configures pool weights for a rule override. An omitted default_weight
/// inherits the load balancer's default weight. - `steering_policy="random"`: A
/// random pool is selected with probability proportional to pool weights. -
/// `steering_policy="least_outstanding_requests"`: Use pool weights to scale
/// each pool's outstanding requests. - `steering_policy="least_connections"`:
/// Use pool weights to scale each pool's open connections.
class RuleOverridesRandomSteering {
  const RuleOverridesRandomSteering({
    this.defaultWeight,
    this.poolWeights,
    this.extra = const <String, Object?>{},
  });

  factory RuleOverridesRandomSteering.fromJson(Map<String, Object?> json) =>
      RuleOverridesRandomSteering(
        defaultWeight: asNum(json['default_weight']),
        poolWeights: asMap(json['pool_weights']),
        extra: extraOf(json, _knownKeys),
      );

  /// The default weight for pools in the load balancer that are not specified in
  /// the pool_weights map. An omitted value inherits the load balancer's default
  /// weight.
  final num? defaultWeight;

  /// A mapping of pool IDs to custom weights. The weight is relative to other
  /// pools in the load balancer.
  final Map<String, Object?>? poolWeights;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'default_weight', 'pool_weights'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (defaultWeight != null) 'default_weight': defaultWeight!,
    if (poolWeights != null) 'pool_weights': poolWeights!,
  };

  RuleOverridesRandomSteering copyWith({
    num? defaultWeight,
    Map<String, Object?>? poolWeights,
    Map<String, Object?>? extra,
  }) => RuleOverridesRandomSteering(
    defaultWeight: defaultWeight ?? this.defaultWeight,
    poolWeights: poolWeights ?? this.poolWeights,
    extra: extra ?? this.extra,
  );
}

/// An object configuring the rule's rate limit behavior.
class RuleRatelimit {
  const RuleRatelimit({
    this.characteristics,
    this.countingExpression,
    this.mitigationTimeout,
    this.period,
    this.requestsPerPeriod,
    this.requestsToOrigin,
    this.scorePerPeriod,
    this.scoreResponseHeaderName,
    this.extra = const <String, Object?>{},
  });

  factory RuleRatelimit.fromJson(Map<String, Object?> json) => RuleRatelimit(
    characteristics: asPrimitiveList<String>(json['characteristics'], asString),
    countingExpression: asString(json['counting_expression']),
    mitigationTimeout: asInt(json['mitigation_timeout']),
    period: asInt(json['period']),
    requestsPerPeriod: asInt(json['requests_per_period']),
    requestsToOrigin: asBool(json['requests_to_origin']),
    scorePerPeriod: asInt(json['score_per_period']),
    scoreResponseHeaderName: asString(json['score_response_header_name']),
    extra: extraOf(json, _knownKeys),
  );

  /// Characteristics of the request on which the rate limit counter will be
  /// incremented.
  final List<String>? characteristics;

  /// An expression that defines when the rate limit counter should be
  /// incremented. It defaults to the same as the rule's expression.
  final String? countingExpression;

  /// Period of time in seconds after which the action will be disabled following
  /// its first execution.
  final int? mitigationTimeout;

  /// Period in seconds over which the counter is being incremented.
  final int? period;

  /// The threshold of requests per period after which the action will be executed
  /// for the first time.
  final int? requestsPerPeriod;

  /// Whether counting is only performed when an origin is reached.
  final bool? requestsToOrigin;

  /// The score threshold per period for which the action will be executed the
  /// first time.
  final int? scorePerPeriod;

  /// A response header name provided by the origin, which contains the score to
  /// increment rate limit counter with.
  final String? scoreResponseHeaderName;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'characteristics',
    'counting_expression',
    'mitigation_timeout',
    'period',
    'requests_per_period',
    'requests_to_origin',
    'score_per_period',
    'score_response_header_name',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (characteristics != null) 'characteristics': characteristics!,
    if (countingExpression != null) 'counting_expression': countingExpression!,
    if (mitigationTimeout != null) 'mitigation_timeout': mitigationTimeout!,
    if (period != null) 'period': period!,
    if (requestsPerPeriod != null) 'requests_per_period': requestsPerPeriod!,
    if (requestsToOrigin != null) 'requests_to_origin': requestsToOrigin!,
    if (scorePerPeriod != null) 'score_per_period': scorePerPeriod!,
    if (scoreResponseHeaderName != null)
      'score_response_header_name': scoreResponseHeaderName!,
  };

  RuleRatelimit copyWith({
    List<String>? characteristics,
    String? countingExpression,
    int? mitigationTimeout,
    int? period,
    int? requestsPerPeriod,
    bool? requestsToOrigin,
    int? scorePerPeriod,
    String? scoreResponseHeaderName,
    Map<String, Object?>? extra,
  }) => RuleRatelimit(
    characteristics: characteristics ?? this.characteristics,
    countingExpression: countingExpression ?? this.countingExpression,
    mitigationTimeout: mitigationTimeout ?? this.mitigationTimeout,
    period: period ?? this.period,
    requestsPerPeriod: requestsPerPeriod ?? this.requestsPerPeriod,
    requestsToOrigin: requestsToOrigin ?? this.requestsToOrigin,
    scorePerPeriod: scorePerPeriod ?? this.scorePerPeriod,
    scoreResponseHeaderName:
        scoreResponseHeaderName ?? this.scoreResponseHeaderName,
    extra: extra ?? this.extra,
  );
}

/// Defines settings for this rule. Settings apply only to specific rule types
/// and must use compatible selectors. If Terraform detects drift, confirm the
/// setting supports your rule type and check whether the API modifies the
/// value. Use API-returned values in your configuration to prevent drift.
class RuleSettings {
  const RuleSettings({
    this.addHeaders,
    this.allowChildBypass,
    this.bisoAdminControls,
    this.blockPage,
    this.blockPageEnabled,
    this.blockReason,
    this.bypassParentRule,
    this.checkSession,
    this.deleteHeaders,
    this.dnsResolvers,
    this.egress,
    this.forensicCopy,
    this.forward,
    this.ignoreCnameCategoryMatches,
    this.insecureDisableDnssecValidation,
    this.ipCategories,
    this.ipIndicatorFeeds,
    this.l4override,
    this.notificationSettings,
    this.overrideHost,
    this.overrideIps,
    this.payloadLog,
    this.quarantine,
    this.redirect,
    this.resolveDnsInternally,
    this.resolveDnsThroughCloudflare,
    this.setHeaders,
    this.untrustedCert,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettings.fromJson(Map<String, Object?> json) => RuleSettings(
    addHeaders: asMap(json['add_headers']),
    allowChildBypass: asBool(json['allow_child_bypass']),
    bisoAdminControls: asModel(
      json['biso_admin_controls'],
      RuleSettingsBisoAdminControls.fromJson,
    ),
    blockPage: asModel(json['block_page'], RuleSettingsBlockPage.fromJson),
    blockPageEnabled: asBool(json['block_page_enabled']),
    blockReason: asString(json['block_reason']),
    bypassParentRule: asBool(json['bypass_parent_rule']),
    checkSession: asModel(
      json['check_session'],
      RuleSettingsCheckSession.fromJson,
    ),
    deleteHeaders: asPrimitiveList<String>(json['delete_headers'], asString),
    dnsResolvers: asModel(
      json['dns_resolvers'],
      RuleSettingsDnsResolvers.fromJson,
    ),
    egress: asModel(json['egress'], RuleSettingsEgress.fromJson),
    forensicCopy: asModel(
      json['forensic_copy'],
      RuleSettingsForensicCopy.fromJson,
    ),
    forward: asModel(json['forward'], RuleSettingsForward.fromJson),
    ignoreCnameCategoryMatches: asBool(json['ignore_cname_category_matches']),
    insecureDisableDnssecValidation: asBool(
      json['insecure_disable_dnssec_validation'],
    ),
    ipCategories: asBool(json['ip_categories']),
    ipIndicatorFeeds: asBool(json['ip_indicator_feeds']),
    l4override: asModel(json['l4override'], RuleSettingsL4override.fromJson),
    notificationSettings: asModel(
      json['notification_settings'],
      RuleSettingsNotificationSettings.fromJson,
    ),
    overrideHost: asString(json['override_host']),
    overrideIps: asPrimitiveList<String>(json['override_ips'], asString),
    payloadLog: asModel(json['payload_log'], RuleSettingsPayloadLog.fromJson),
    quarantine: asModel(json['quarantine'], RuleSettingsQuarantine.fromJson),
    redirect: asModel(json['redirect'], RuleSettingsRedirect.fromJson),
    resolveDnsInternally: asModel(
      json['resolve_dns_internally'],
      RuleSettingsResolveDnsInternally.fromJson,
    ),
    resolveDnsThroughCloudflare: asBool(json['resolve_dns_through_cloudflare']),
    setHeaders: asMap(json['set_headers']),
    untrustedCert: asModel(
      json['untrusted_cert'],
      RuleSettingsUntrustedCert.fromJson,
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// Add custom headers to allowed requests as key-value pairs. Use header names
  /// as keys that map to arrays of header values. Header values may contain
  /// `@{selector.name}` variable references that are interpolated at the edge.
  /// Use `@@{` to escape a literal `@{`. A maximum of 20 header operations (add +
  /// set + delete) is allowed per policy. Each header name may not exceed 256
  /// bytes and each header value may not exceed 4 KB. Settable only for `http`
  /// rules with the action set to `allow`.
  final Map<String, Object?>? addHeaders;

  /// Set to enable MSP children to bypass this rule. Only parent MSP accounts can
  /// set this. this rule. Settable for all types of rules.
  final bool? allowChildBypass;

  /// Configure browser isolation behavior. Settable only for `http` rules with
  /// the action set to `isolate`.
  final RuleSettingsBisoAdminControls? bisoAdminControls;

  /// Configure custom block page settings. If missing or null, use the account
  /// settings. Settable only for `http` rules with the action set to `block`.
  final RuleSettingsBlockPage? blockPage;

  /// Enable the custom block page. Settable only for `dns` rules with action
  /// `block`.
  final bool? blockPageEnabled;

  /// Explain why the rule blocks the request. The custom block page shows this
  /// text (if enabled). Settable only for `dns`, `l4`, and `http` rules when the
  /// action set to `block`.
  final String? blockReason;

  /// Set to enable MSP accounts to bypass their parent's rules. Only MSP child
  /// accounts can set this. Settable for all types of rules.
  final bool? bypassParentRule;

  /// Configure session check behavior. Settable only for `l4` and `http` rules
  /// with the action set to `allow`.
  final RuleSettingsCheckSession? checkSession;

  /// Remove headers from allowed requests by name. A maximum of 20 header
  /// operations (add + set + delete) is allowed per policy. Each header name may
  /// not exceed 256 bytes. Settable only for `http` rules with the action set to
  /// `allow`.
  final List<String>? deleteHeaders;

  /// Configure custom resolvers to route queries that match the resolver policy.
  /// Unused with 'resolve_dns_through_cloudflare' or 'resolve_dns_internally'
  /// settings. DNS queries get routed to the address closest to their origin.
  /// Only valid when a rule's action set to 'resolve'. Settable only for
  /// `dns_resolver` rules.
  final RuleSettingsDnsResolvers? dnsResolvers;

  /// Configure how Gateway Proxy traffic egresses. You can enable this setting
  /// for rules with Egress actions and filters, or omit it to indicate local
  /// egress via WARP IPs. Settable only for `egress` rules.
  final RuleSettingsEgress? egress;

  /// Configure whether a copy of the HTTP request will be sent to storage when
  /// the rule matches.
  final RuleSettingsForensicCopy? forensicCopy;

  /// Forward matching HTTP requests to a Worker. Required for `http` rules with
  /// the action set to `forward`.
  final RuleSettingsForward? forward;

  /// Ignore category matches at CNAME domains in a response. When off, evaluate
  /// categories in this rule against all CNAME domain categories in the response.
  /// Settable only for `dns` and `dns_resolver` rules.
  final bool? ignoreCnameCategoryMatches;

  /// Specify whether to disable DNSSEC validation (for Allow actions) [INSECURE].
  /// Settable only for `dns` rules.
  final bool? insecureDisableDnssecValidation;

  /// Enable IPs in DNS resolver category blocks. The system blocks only domain
  /// name categories unless you enable this setting. Settable only for `dns` and
  /// `dns_resolver` rules.
  final bool? ipCategories;

  /// Indicates whether to include IPs in DNS resolver indicator feed blocks.
  /// Default, indicator feeds block only domain names. Settable only for `dns`
  /// and `dns_resolver` rules.
  final bool? ipIndicatorFeeds;

  /// Send matching traffic to the supplied destination IP address and port.
  /// Settable only for `l4` rules with the action set to `l4_override`.
  final RuleSettingsL4override? l4override;

  /// Configure a notification to display on the user's device when this rule
  /// matched. Settable for all types of rules with the action set to `block`.
  final RuleSettingsNotificationSettings? notificationSettings;

  /// Defines a hostname for override, for the matching DNS queries. Settable only
  /// for `dns` rules with the action set to `override`.
  final String? overrideHost;

  /// Defines a an IP or set of IPs for overriding matched DNS queries. Settable
  /// only for `dns` rules with the action set to `override`.
  final List<String>? overrideIps;

  /// Configure DLP payload logging. Settable only for `http` rules.
  final RuleSettingsPayloadLog? payloadLog;

  /// Configure settings that apply to quarantine rules. Settable only for `http`
  /// rules.
  final RuleSettingsQuarantine? quarantine;

  /// Apply settings to redirect rules. Settable only for `http` rules with the
  /// action set to `redirect`.
  final RuleSettingsRedirect? redirect;

  /// Configure to forward the query to the internal DNS service, passing the
  /// specified 'view_id' as input. Not used when 'dns_resolvers' is specified or
  /// 'resolve_dns_through_cloudflare' is set. Only valid when a rule's action set
  /// to 'resolve'. Settable only for `dns_resolver` rules.
  final RuleSettingsResolveDnsInternally? resolveDnsInternally;

  /// Enable to send queries that match the policy to Cloudflare's default 1.1.1.1
  /// DNS resolver. Cannot set when 'dns_resolvers' specified or
  /// 'resolve_dns_internally' is set. Only valid when a rule's action set to
  /// 'resolve'. Settable only for `dns_resolver` rules.
  final bool? resolveDnsThroughCloudflare;

  /// Replace existing headers on allowed requests with the specified key-value
  /// pairs. If a header does not exist, it is added. Header values may contain
  /// `@{selector.name}` variable references that are interpolated at the edge.
  /// Use `@@{` to escape a literal `@{`. A maximum of 20 header operations (add +
  /// set + delete) is allowed per policy. Each header name may not exceed 256
  /// bytes and each header value may not exceed 4 KB. Settable only for `http`
  /// rules with the action set to `allow`.
  final Map<String, Object?>? setHeaders;

  /// Configure behavior when an upstream certificate is invalid or an SSL error
  /// occurs. Settable only for `http` rules with the action set to `allow`.
  final RuleSettingsUntrustedCert? untrustedCert;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'add_headers',
    'allow_child_bypass',
    'biso_admin_controls',
    'block_page',
    'block_page_enabled',
    'block_reason',
    'bypass_parent_rule',
    'check_session',
    'delete_headers',
    'dns_resolvers',
    'egress',
    'forensic_copy',
    'forward',
    'ignore_cname_category_matches',
    'insecure_disable_dnssec_validation',
    'ip_categories',
    'ip_indicator_feeds',
    'l4override',
    'notification_settings',
    'override_host',
    'override_ips',
    'payload_log',
    'quarantine',
    'redirect',
    'resolve_dns_internally',
    'resolve_dns_through_cloudflare',
    'set_headers',
    'untrusted_cert',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (addHeaders != null) 'add_headers': addHeaders!,
    if (allowChildBypass != null) 'allow_child_bypass': allowChildBypass!,
    if (bisoAdminControls != null)
      'biso_admin_controls': bisoAdminControls!.toJson(),
    if (blockPage != null) 'block_page': blockPage!.toJson(),
    if (blockPageEnabled != null) 'block_page_enabled': blockPageEnabled!,
    if (blockReason != null) 'block_reason': blockReason!,
    if (bypassParentRule != null) 'bypass_parent_rule': bypassParentRule!,
    if (checkSession != null) 'check_session': checkSession!.toJson(),
    if (deleteHeaders != null) 'delete_headers': deleteHeaders!,
    if (dnsResolvers != null) 'dns_resolvers': dnsResolvers!.toJson(),
    if (egress != null) 'egress': egress!.toJson(),
    if (forensicCopy != null) 'forensic_copy': forensicCopy!.toJson(),
    if (forward != null) 'forward': forward!.toJson(),
    if (ignoreCnameCategoryMatches != null)
      'ignore_cname_category_matches': ignoreCnameCategoryMatches!,
    if (insecureDisableDnssecValidation != null)
      'insecure_disable_dnssec_validation': insecureDisableDnssecValidation!,
    if (ipCategories != null) 'ip_categories': ipCategories!,
    if (ipIndicatorFeeds != null) 'ip_indicator_feeds': ipIndicatorFeeds!,
    if (l4override != null) 'l4override': l4override!.toJson(),
    if (notificationSettings != null)
      'notification_settings': notificationSettings!.toJson(),
    if (overrideHost != null) 'override_host': overrideHost!,
    if (overrideIps != null) 'override_ips': overrideIps!,
    if (payloadLog != null) 'payload_log': payloadLog!.toJson(),
    if (quarantine != null) 'quarantine': quarantine!.toJson(),
    if (redirect != null) 'redirect': redirect!.toJson(),
    if (resolveDnsInternally != null)
      'resolve_dns_internally': resolveDnsInternally!.toJson(),
    if (resolveDnsThroughCloudflare != null)
      'resolve_dns_through_cloudflare': resolveDnsThroughCloudflare!,
    if (setHeaders != null) 'set_headers': setHeaders!,
    if (untrustedCert != null) 'untrusted_cert': untrustedCert!.toJson(),
  };

  RuleSettings copyWith({
    Map<String, Object?>? addHeaders,
    bool? allowChildBypass,
    RuleSettingsBisoAdminControls? bisoAdminControls,
    RuleSettingsBlockPage? blockPage,
    bool? blockPageEnabled,
    String? blockReason,
    bool? bypassParentRule,
    RuleSettingsCheckSession? checkSession,
    List<String>? deleteHeaders,
    RuleSettingsDnsResolvers? dnsResolvers,
    RuleSettingsEgress? egress,
    RuleSettingsForensicCopy? forensicCopy,
    RuleSettingsForward? forward,
    bool? ignoreCnameCategoryMatches,
    bool? insecureDisableDnssecValidation,
    bool? ipCategories,
    bool? ipIndicatorFeeds,
    RuleSettingsL4override? l4override,
    RuleSettingsNotificationSettings? notificationSettings,
    String? overrideHost,
    List<String>? overrideIps,
    RuleSettingsPayloadLog? payloadLog,
    RuleSettingsQuarantine? quarantine,
    RuleSettingsRedirect? redirect,
    RuleSettingsResolveDnsInternally? resolveDnsInternally,
    bool? resolveDnsThroughCloudflare,
    Map<String, Object?>? setHeaders,
    RuleSettingsUntrustedCert? untrustedCert,
    Map<String, Object?>? extra,
  }) => RuleSettings(
    addHeaders: addHeaders ?? this.addHeaders,
    allowChildBypass: allowChildBypass ?? this.allowChildBypass,
    bisoAdminControls: bisoAdminControls ?? this.bisoAdminControls,
    blockPage: blockPage ?? this.blockPage,
    blockPageEnabled: blockPageEnabled ?? this.blockPageEnabled,
    blockReason: blockReason ?? this.blockReason,
    bypassParentRule: bypassParentRule ?? this.bypassParentRule,
    checkSession: checkSession ?? this.checkSession,
    deleteHeaders: deleteHeaders ?? this.deleteHeaders,
    dnsResolvers: dnsResolvers ?? this.dnsResolvers,
    egress: egress ?? this.egress,
    forensicCopy: forensicCopy ?? this.forensicCopy,
    forward: forward ?? this.forward,
    ignoreCnameCategoryMatches:
        ignoreCnameCategoryMatches ?? this.ignoreCnameCategoryMatches,
    insecureDisableDnssecValidation:
        insecureDisableDnssecValidation ?? this.insecureDisableDnssecValidation,
    ipCategories: ipCategories ?? this.ipCategories,
    ipIndicatorFeeds: ipIndicatorFeeds ?? this.ipIndicatorFeeds,
    l4override: l4override ?? this.l4override,
    notificationSettings: notificationSettings ?? this.notificationSettings,
    overrideHost: overrideHost ?? this.overrideHost,
    overrideIps: overrideIps ?? this.overrideIps,
    payloadLog: payloadLog ?? this.payloadLog,
    quarantine: quarantine ?? this.quarantine,
    redirect: redirect ?? this.redirect,
    resolveDnsInternally: resolveDnsInternally ?? this.resolveDnsInternally,
    resolveDnsThroughCloudflare:
        resolveDnsThroughCloudflare ?? this.resolveDnsThroughCloudflare,
    setHeaders: setHeaders ?? this.setHeaders,
    untrustedCert: untrustedCert ?? this.untrustedCert,
    extra: extra ?? this.extra,
  );
}

/// Configure browser isolation behavior. Settable only for `http` rules with
/// the action set to `isolate`.
class RuleSettingsBisoAdminControls {
  const RuleSettingsBisoAdminControls({
    this.copy,
    this.dcp,
    this.dd,
    this.dk,
    this.download,
    this.dp,
    this.du,
    this.keyboard,
    this.paste,
    this.printing,
    this.upload,
    this.version,
    this.wmId,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsBisoAdminControls.fromJson(Map<String, Object?> json) =>
      RuleSettingsBisoAdminControls(
        copy: asString(json['copy']),
        dcp: asBool(json['dcp']),
        dd: asBool(json['dd']),
        dk: asBool(json['dk']),
        download: asString(json['download']),
        dp: asBool(json['dp']),
        du: asBool(json['du']),
        keyboard: asString(json['keyboard']),
        paste: asString(json['paste']),
        printing: asString(json['printing']),
        upload: asString(json['upload']),
        version: asString(json['version']),
        wmId: asString(json['wm_id']),
        extra: extraOf(json, _knownKeys),
      );

  /// Configure copy behavior. If set to remote_only, users cannot copy isolated
  /// content from the remote browser to the local clipboard. If this field is
  /// absent, copying remains enabled. Applies only when version == "v2". Allowed
  /// values: `enabled`, `disabled`, `remote_only`.
  final String? copy;

  /// Set to false to enable copy-pasting. Only applies when `version == "v1"`.
  final bool? dcp;

  /// Set to false to enable downloading. Only applies when `version == "v1"`.
  final bool? dd;

  /// Set to false to enable keyboard usage. Only applies when `version == "v1"`.
  final bool? dk;

  /// Configure download behavior. When set to remote_only, users can view
  /// downloads but cannot save them. If this field is absent, downloading remains
  /// enabled. Applies only when version == "v2". Allowed values: `enabled`,
  /// `disabled`, `remote_only`.
  final String? download;

  /// Set to false to enable printing. Only applies when `version == "v1"`.
  final bool? dp;

  /// Set to false to enable uploading. Only applies when `version == "v1"`.
  final bool? du;

  /// Configure keyboard usage behavior. When set to enable_read_only_actions,
  /// only approved browser commands (find, copy, print, zoom, and select-all) may
  /// execute; other keyboard input is blocked from reaching the page. Copy and
  /// print remain subject to their independent controls. If this field is absent,
  /// keyboard usage remains enabled. Applies only when version == "v2". The
  /// enable_read_only_actions value requires an explicit version of "v2". Allowed
  /// values: `enabled`, `disabled`, `enable_read_only_actions`.
  final String? keyboard;

  /// Configure paste behavior. If set to remote_only, users cannot paste content
  /// from the local clipboard into isolated pages. If this field is absent,
  /// pasting remains enabled. Applies only when version == "v2". Allowed values:
  /// `enabled`, `disabled`, `remote_only`.
  final String? paste;

  /// Configure print behavior. Default, Printing is enabled. Applies only when
  /// version == "v2". Allowed values: `enabled`, `disabled`.
  final String? printing;

  /// Configure upload behavior. If this field is absent, uploading remains
  /// enabled. Applies only when version == "v2". Allowed values: `enabled`,
  /// `disabled`.
  final String? upload;

  /// Indicate which version of the browser isolation controls should apply.
  /// Allowed values: `v1`, `v2`.
  final String? version;

  /// Specify the watermark ID (UUID) to apply to the isolated browser session.
  /// When present, enables watermark rendering in the isolated browser.
  final String? wmId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'copy',
    'dcp',
    'dd',
    'dk',
    'download',
    'dp',
    'du',
    'keyboard',
    'paste',
    'printing',
    'upload',
    'version',
    'wm_id',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (copy != null) 'copy': copy!,
    if (dcp != null) 'dcp': dcp!,
    if (dd != null) 'dd': dd!,
    if (dk != null) 'dk': dk!,
    if (download != null) 'download': download!,
    if (dp != null) 'dp': dp!,
    if (du != null) 'du': du!,
    if (keyboard != null) 'keyboard': keyboard!,
    if (paste != null) 'paste': paste!,
    if (printing != null) 'printing': printing!,
    if (upload != null) 'upload': upload!,
    if (version != null) 'version': version!,
    if (wmId != null) 'wm_id': wmId!,
  };

  RuleSettingsBisoAdminControls copyWith({
    String? copy,
    bool? dcp,
    bool? dd,
    bool? dk,
    String? download,
    bool? dp,
    bool? du,
    String? keyboard,
    String? paste,
    String? printing,
    String? upload,
    String? version,
    String? wmId,
    Map<String, Object?>? extra,
  }) => RuleSettingsBisoAdminControls(
    copy: copy ?? this.copy,
    dcp: dcp ?? this.dcp,
    dd: dd ?? this.dd,
    dk: dk ?? this.dk,
    download: download ?? this.download,
    dp: dp ?? this.dp,
    du: du ?? this.du,
    keyboard: keyboard ?? this.keyboard,
    paste: paste ?? this.paste,
    printing: printing ?? this.printing,
    upload: upload ?? this.upload,
    version: version ?? this.version,
    wmId: wmId ?? this.wmId,
    extra: extra ?? this.extra,
  );
}

/// Configure custom block page settings. If missing or null, use the account
/// settings. Settable only for `http` rules with the action set to `block`.
class RuleSettingsBlockPage {
  const RuleSettingsBlockPage({
    this.includeContext,
    this.targetUri,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsBlockPage.fromJson(Map<String, Object?> json) =>
      RuleSettingsBlockPage(
        includeContext: asBool(json['include_context']),
        targetUri: asString(json['target_uri']),
        extra: extraOf(json, _knownKeys),
      );

  /// Specify whether to pass the context information as query parameters.
  final bool? includeContext;

  /// Specify the URI to which the user is redirected.
  final String? targetUri;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'include_context', 'target_uri'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (includeContext != null) 'include_context': includeContext!,
    if (targetUri != null) 'target_uri': targetUri!,
  };

  RuleSettingsBlockPage copyWith({
    bool? includeContext,
    String? targetUri,
    Map<String, Object?>? extra,
  }) => RuleSettingsBlockPage(
    includeContext: includeContext ?? this.includeContext,
    targetUri: targetUri ?? this.targetUri,
    extra: extra ?? this.extra,
  );
}

/// Configure session check behavior. Settable only for `l4` and `http` rules
/// with the action set to `allow`.
class RuleSettingsCheckSession {
  const RuleSettingsCheckSession({
    this.duration,
    this.enforce,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsCheckSession.fromJson(Map<String, Object?> json) =>
      RuleSettingsCheckSession(
        duration: asString(json['duration']),
        enforce: asBool(json['enforce']),
        extra: extraOf(json, _knownKeys),
      );

  /// Sets the required session freshness threshold. The API returns a normalized
  /// version of this value.
  final String? duration;

  /// Enable session enforcement.
  final bool? enforce;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'duration', 'enforce'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (duration != null) 'duration': duration!,
    if (enforce != null) 'enforce': enforce!,
  };

  RuleSettingsCheckSession copyWith({
    String? duration,
    bool? enforce,
    Map<String, Object?>? extra,
  }) => RuleSettingsCheckSession(
    duration: duration ?? this.duration,
    enforce: enforce ?? this.enforce,
    extra: extra ?? this.extra,
  );
}

/// Configure custom resolvers to route queries that match the resolver policy.
/// Unused with 'resolve_dns_through_cloudflare' or 'resolve_dns_internally'
/// settings. DNS queries get routed to the address closest to their origin.
/// Only valid when a rule's action set to 'resolve'. Settable only for
/// `dns_resolver` rules.
class RuleSettingsDnsResolvers {
  const RuleSettingsDnsResolvers({
    this.ipv4,
    this.ipv6,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsDnsResolvers.fromJson(Map<String, Object?> json) =>
      RuleSettingsDnsResolvers(
        ipv4: asModelList(json['ipv4'], DnsResolverSettingsV4.fromJson),
        ipv6: asModelList(json['ipv6'], DnsResolverSettingsV6.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  final List<DnsResolverSettingsV4>? ipv4;
  final List<DnsResolverSettingsV6>? ipv6;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'ipv4', 'ipv6'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (ipv4 != null) 'ipv4': ipv4!.map((e) => e.toJson()).toList(),
    if (ipv6 != null) 'ipv6': ipv6!.map((e) => e.toJson()).toList(),
  };

  RuleSettingsDnsResolvers copyWith({
    List<DnsResolverSettingsV4>? ipv4,
    List<DnsResolverSettingsV6>? ipv6,
    Map<String, Object?>? extra,
  }) => RuleSettingsDnsResolvers(
    ipv4: ipv4 ?? this.ipv4,
    ipv6: ipv6 ?? this.ipv6,
    extra: extra ?? this.extra,
  );
}

/// Configure how Gateway Proxy traffic egresses. You can enable this setting
/// for rules with Egress actions and filters, or omit it to indicate local
/// egress via WARP IPs. Settable only for `egress` rules.
class RuleSettingsEgress {
  const RuleSettingsEgress({
    this.ipv4,
    this.ipv4Fallback,
    this.ipv6,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsEgress.fromJson(Map<String, Object?> json) =>
      RuleSettingsEgress(
        ipv4: asString(json['ipv4']),
        ipv4Fallback: asString(json['ipv4_fallback']),
        ipv6: asString(json['ipv6']),
        extra: extraOf(json, _knownKeys),
      );

  /// Specify the IPv4 address to use for egress.
  final String? ipv4;

  /// Specify the fallback IPv4 address to use for egress when the primary IPv4
  /// fails. Set '0.0.0.0' to indicate local egress via WARP IPs.
  final String? ipv4Fallback;

  /// Specify the IPv6 range to use for egress.
  final String? ipv6;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'ipv4', 'ipv4_fallback', 'ipv6'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (ipv4 != null) 'ipv4': ipv4!,
    if (ipv4Fallback != null) 'ipv4_fallback': ipv4Fallback!,
    if (ipv6 != null) 'ipv6': ipv6!,
  };

  RuleSettingsEgress copyWith({
    String? ipv4,
    String? ipv4Fallback,
    String? ipv6,
    Map<String, Object?>? extra,
  }) => RuleSettingsEgress(
    ipv4: ipv4 ?? this.ipv4,
    ipv4Fallback: ipv4Fallback ?? this.ipv4Fallback,
    ipv6: ipv6 ?? this.ipv6,
    extra: extra ?? this.extra,
  );
}

/// Configure whether a copy of the HTTP request will be sent to storage when
/// the rule matches.
class RuleSettingsForensicCopy {
  const RuleSettingsForensicCopy({
    this.enabled,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsForensicCopy.fromJson(Map<String, Object?> json) =>
      RuleSettingsForensicCopy(
        enabled: asBool(json['enabled']),
        extra: extraOf(json, _knownKeys),
      );

  /// Enable sending the copy to storage.
  final bool? enabled;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'enabled'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
  };

  RuleSettingsForensicCopy copyWith({
    bool? enabled,
    Map<String, Object?>? extra,
  }) => RuleSettingsForensicCopy(
    enabled: enabled ?? this.enabled,
    extra: extra ?? this.extra,
  );
}

/// Forward matching HTTP requests to a Worker. Required for `http` rules with
/// the action set to `forward`.
class RuleSettingsForward {
  const RuleSettingsForward({
    this.workerId,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsForward.fromJson(Map<String, Object?> json) =>
      RuleSettingsForward(
        workerId: asString(json['worker_id']),
        extra: extraOf(json, _knownKeys),
      );

  /// Specify the public Worker ID of the target Worker.
  final String? workerId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'worker_id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (workerId != null) 'worker_id': workerId!,
  };

  RuleSettingsForward copyWith({
    String? workerId,
    Map<String, Object?>? extra,
  }) => RuleSettingsForward(
    workerId: workerId ?? this.workerId,
    extra: extra ?? this.extra,
  );
}

/// Send matching traffic to the supplied destination IP address and port.
/// Settable only for `l4` rules with the action set to `l4_override`.
class RuleSettingsL4override {
  const RuleSettingsL4override({
    this.ip,
    this.port,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsL4override.fromJson(Map<String, Object?> json) =>
      RuleSettingsL4override(
        ip: asString(json['ip']),
        port: asInt(json['port']),
        extra: extraOf(json, _knownKeys),
      );

  /// Defines the IPv4 or IPv6 address.
  final String? ip;

  /// Defines a port number to use for TCP/UDP overrides.
  final int? port;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'ip', 'port'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (ip != null) 'ip': ip!,
    if (port != null) 'port': port!,
  };

  RuleSettingsL4override copyWith({
    String? ip,
    int? port,
    Map<String, Object?>? extra,
  }) => RuleSettingsL4override(
    ip: ip ?? this.ip,
    port: port ?? this.port,
    extra: extra ?? this.extra,
  );
}

/// Configure a notification to display on the user's device when this rule
/// matched. Settable for all types of rules with the action set to `block`.
class RuleSettingsNotificationSettings {
  const RuleSettingsNotificationSettings({
    this.enabled,
    this.includeContext,
    this.msg,
    this.supportUrl,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsNotificationSettings.fromJson(
    Map<String, Object?> json,
  ) => RuleSettingsNotificationSettings(
    enabled: asBool(json['enabled']),
    includeContext: asBool(json['include_context']),
    msg: asString(json['msg']),
    supportUrl: asString(json['support_url']),
    extra: extraOf(json, _knownKeys),
  );

  /// Enable notification.
  final bool? enabled;

  /// Indicates whether to pass the context information as query parameters.
  final bool? includeContext;

  /// Customize the message shown in the notification.
  final String? msg;

  /// Defines an optional URL to direct users to additional information. If unset,
  /// the notification opens a block page.
  final String? supportUrl;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'enabled',
    'include_context',
    'msg',
    'support_url',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
    if (includeContext != null) 'include_context': includeContext!,
    if (msg != null) 'msg': msg!,
    if (supportUrl != null) 'support_url': supportUrl!,
  };

  RuleSettingsNotificationSettings copyWith({
    bool? enabled,
    bool? includeContext,
    String? msg,
    String? supportUrl,
    Map<String, Object?>? extra,
  }) => RuleSettingsNotificationSettings(
    enabled: enabled ?? this.enabled,
    includeContext: includeContext ?? this.includeContext,
    msg: msg ?? this.msg,
    supportUrl: supportUrl ?? this.supportUrl,
    extra: extra ?? this.extra,
  );
}

/// Configure DLP payload logging. Settable only for `http` rules.
class RuleSettingsPayloadLog {
  const RuleSettingsPayloadLog({
    this.enabled,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsPayloadLog.fromJson(Map<String, Object?> json) =>
      RuleSettingsPayloadLog(
        enabled: asBool(json['enabled']),
        extra: extraOf(json, _knownKeys),
      );

  /// Enable DLP payload logging for this rule.
  final bool? enabled;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'enabled'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
  };

  RuleSettingsPayloadLog copyWith({
    bool? enabled,
    Map<String, Object?>? extra,
  }) => RuleSettingsPayloadLog(
    enabled: enabled ?? this.enabled,
    extra: extra ?? this.extra,
  );
}

/// Configure settings that apply to quarantine rules. Settable only for `http`
/// rules.
class RuleSettingsQuarantine {
  const RuleSettingsQuarantine({
    this.fileTypes,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsQuarantine.fromJson(Map<String, Object?> json) =>
      RuleSettingsQuarantine(
        fileTypes: asPrimitiveList<String>(json['file_types'], asString),
        extra: extraOf(json, _knownKeys),
      );

  /// Specify the types of files to sandbox.
  final List<String>? fileTypes;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'file_types'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (fileTypes != null) 'file_types': fileTypes!,
  };

  RuleSettingsQuarantine copyWith({
    List<String>? fileTypes,
    Map<String, Object?>? extra,
  }) => RuleSettingsQuarantine(
    fileTypes: fileTypes ?? this.fileTypes,
    extra: extra ?? this.extra,
  );
}

/// Apply settings to redirect rules. Settable only for `http` rules with the
/// action set to `redirect`.
class RuleSettingsRedirect {
  const RuleSettingsRedirect({
    this.includeContext,
    this.preservePathAndQuery,
    this.targetUri,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsRedirect.fromJson(Map<String, Object?> json) =>
      RuleSettingsRedirect(
        includeContext: asBool(json['include_context']),
        preservePathAndQuery: asBool(json['preserve_path_and_query']),
        targetUri: asString(json['target_uri']),
        extra: extraOf(json, _knownKeys),
      );

  /// Specify whether to pass the context information as query parameters.
  final bool? includeContext;

  /// Specify whether to append the path and query parameters from the original
  /// request to target_uri.
  final bool? preservePathAndQuery;

  /// Specify the URI to which the user is redirected.
  final String? targetUri;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'include_context',
    'preserve_path_and_query',
    'target_uri',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (includeContext != null) 'include_context': includeContext!,
    if (preservePathAndQuery != null)
      'preserve_path_and_query': preservePathAndQuery!,
    if (targetUri != null) 'target_uri': targetUri!,
  };

  RuleSettingsRedirect copyWith({
    bool? includeContext,
    bool? preservePathAndQuery,
    String? targetUri,
    Map<String, Object?>? extra,
  }) => RuleSettingsRedirect(
    includeContext: includeContext ?? this.includeContext,
    preservePathAndQuery: preservePathAndQuery ?? this.preservePathAndQuery,
    targetUri: targetUri ?? this.targetUri,
    extra: extra ?? this.extra,
  );
}

/// Configure to forward the query to the internal DNS service, passing the
/// specified 'view_id' as input. Not used when 'dns_resolvers' is specified or
/// 'resolve_dns_through_cloudflare' is set. Only valid when a rule's action set
/// to 'resolve'. Settable only for `dns_resolver` rules.
class RuleSettingsResolveDnsInternally {
  const RuleSettingsResolveDnsInternally({
    this.fallback,
    this.viewId,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsResolveDnsInternally.fromJson(
    Map<String, Object?> json,
  ) => RuleSettingsResolveDnsInternally(
    fallback: asString(json['fallback']),
    viewId: asString(json['view_id']),
    extra: extraOf(json, _knownKeys),
  );

  /// Specify the fallback behavior to apply when the internal DNS response code
  /// differs from 'NOERROR' or when the response data contains only CNAME records
  /// for 'A' or 'AAAA' queries. Allowed values: `none`, `public_dns`.
  final String? fallback;

  /// Specify the internal DNS view identifier to pass to the internal DNS
  /// service.
  final String? viewId;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'fallback', 'view_id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (fallback != null) 'fallback': fallback!,
    if (viewId != null) 'view_id': viewId!,
  };

  RuleSettingsResolveDnsInternally copyWith({
    String? fallback,
    String? viewId,
    Map<String, Object?>? extra,
  }) => RuleSettingsResolveDnsInternally(
    fallback: fallback ?? this.fallback,
    viewId: viewId ?? this.viewId,
    extra: extra ?? this.extra,
  );
}

/// Configure behavior when an upstream certificate is invalid or an SSL error
/// occurs. Settable only for `http` rules with the action set to `allow`.
class RuleSettingsUntrustedCert {
  const RuleSettingsUntrustedCert({
    this.action,
    this.extra = const <String, Object?>{},
  });

  factory RuleSettingsUntrustedCert.fromJson(Map<String, Object?> json) =>
      RuleSettingsUntrustedCert(
        action: asString(json['action']),
        extra: extraOf(json, _knownKeys),
      );

  /// Defines the action performed when an untrusted certificate seen. The default
  /// action an error with HTTP code 526. Allowed values: `pass_through`, `block`,
  /// `error`.
  final String? action;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'action'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (action != null) 'action': action!,
  };

  RuleSettingsUntrustedCert copyWith({
    String? action,
    Map<String, Object?>? extra,
  }) => RuleSettingsUntrustedCert(
    action: action ?? this.action,
    extra: extra ?? this.extra,
  );
}

class Rules {
  const Rules({
    this.action,
    this.createdAt,
    this.deletedAt,
    this.description,
    this.devicePosture,
    this.enabled,
    this.expiration,
    this.filters,
    this.id,
    this.identity,
    this.name,
    this.precedence,
    this.readOnly,
    this.ruleSettings,
    this.schedule,
    this.sharable,
    this.sourceAccount,
    this.traffic,
    this.updatedAt,
    this.version,
    this.warningStatus,
    this.extra = const <String, Object?>{},
  });

  factory Rules.fromJson(Map<String, Object?> json) => Rules(
    action: asString(json['action']),
    createdAt: asString(json['created_at']),
    deletedAt: asString(json['deleted_at']),
    description: asString(json['description']),
    devicePosture: asString(json['device_posture']),
    enabled: asBool(json['enabled']),
    expiration: asModel(json['expiration'], Expiration.fromJson),
    filters: asPrimitiveList<String>(json['filters'], asString),
    id: asString(json['id']),
    identity: asString(json['identity']),
    name: asString(json['name']),
    precedence: asInt(json['precedence']),
    readOnly: asBool(json['read_only']),
    ruleSettings: asModel(json['rule_settings'], RuleSettings.fromJson),
    schedule: asModel(json['schedule'], Schedule2.fromJson),
    sharable: asBool(json['sharable']),
    sourceAccount: asString(json['source_account']),
    traffic: asString(json['traffic']),
    updatedAt: asString(json['updated_at']),
    version: asInt(json['version']),
    warningStatus: asString(json['warning_status']),
    extra: extraOf(json, _knownKeys),
  );

  /// Specify the action to perform when the associated traffic, identity, and
  /// device posture expressions either absent or evaluate to `true`. Allowed
  /// values: `on`, `off`, `allow`, `block`, `scan`, `noscan`, `safesearch`,
  /// `ytrestricted`, `isolate`, `noisolate`, `override`, `l4_override`, `egress`,
  /// `resolve`, `quarantine`, `redirect`, `forward`.
  final String? action;
  final String? createdAt;

  /// Indicate the date of deletion, if any.
  final String? deletedAt;

  /// Specify the rule description.
  final String? description;

  /// Specify the wirefilter expression used for device posture check. The API
  /// automatically formats and sanitizes expressions before storing them. To
  /// prevent Terraform state drift, use the formatted expression returned in the
  /// API response. Reference a device-posture-section policy profile with
  /// expand("<profile_id>"). The profile must belong to the same account and
  /// support the rule's filters.
  final String? devicePosture;

  /// Specify whether the rule is enabled.
  final bool? enabled;

  /// Defines the expiration time stamp and default duration of a DNS policy.
  /// Takes precedence over the policy's `schedule` configuration, if any. This
  /// does not apply to HTTP or network policies. Settable only for `dns` rules.
  final Expiration? expiration;

  /// Specify the protocol or layer to evaluate the traffic, identity, and device
  /// posture expressions. Can only contain a single value.
  final List<String>? filters;

  /// Identify the API resource with a UUID.
  final String? id;

  /// Specify the wirefilter expression used for identity matching. The API
  /// automatically formats and sanitizes expressions before storing them. To
  /// prevent Terraform state drift, use the formatted expression returned in the
  /// API response. Reference an identity-section policy profile with
  /// expand("<profile_id>"). The profile must belong to the same account and
  /// support the rule's filters.
  final String? identity;

  /// Specify the rule name.
  final String? name;

  /// Set the order of your rules. Lower values indicate higher precedence. At
  /// each processing phase, evaluate applicable rules in ascending order of this
  /// value. Refer to [Order of
  /// enforcement](http://developers.cloudflare.com/learning-paths/secure-internet-traffic/understand-policies/order-of-enforcement/#manage-precedence-with-terraform)
  /// to manage precedence via Terraform.
  final int? precedence;

  /// Indicate that this rule is shared via the Orgs API and read only.
  final bool? readOnly;

  /// Defines settings for this rule. Settings apply only to specific rule types
  /// and must use compatible selectors. If Terraform detects drift, confirm the
  /// setting supports your rule type and check whether the API modifies the
  /// value. Use API-returned values in your configuration to prevent drift.
  final RuleSettings? ruleSettings;

  /// Defines the schedule for activating DNS policies. Settable only for `dns`
  /// and `dns_resolver` rules.
  final Schedule2? schedule;

  /// Indicate that this rule is sharable via the Orgs API.
  final bool? sharable;

  /// Provide the account tag of the account that created the rule.
  final String? sourceAccount;

  /// Specify the wirefilter expression used for traffic matching. The API
  /// automatically formats and sanitizes expressions before storing them. To
  /// prevent Terraform state drift, use the formatted expression returned in the
  /// API response. Reference a traffic-section policy profile with
  /// expand("<profile_id>"). The profile must belong to the same account and
  /// support the rule's filters.
  final String? traffic;
  final String? updatedAt;

  /// Indicate the version number of the rule(read-only).
  final int? version;

  /// Indicate a warning for a misconfigured rule, if any.
  final String? warningStatus;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'action',
    'created_at',
    'deleted_at',
    'description',
    'device_posture',
    'enabled',
    'expiration',
    'filters',
    'id',
    'identity',
    'name',
    'precedence',
    'read_only',
    'rule_settings',
    'schedule',
    'sharable',
    'source_account',
    'traffic',
    'updated_at',
    'version',
    'warning_status',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (action != null) 'action': action!,
    if (createdAt != null) 'created_at': createdAt!,
    if (deletedAt != null) 'deleted_at': deletedAt!,
    if (description != null) 'description': description!,
    if (devicePosture != null) 'device_posture': devicePosture!,
    if (enabled != null) 'enabled': enabled!,
    if (expiration != null) 'expiration': expiration!.toJson(),
    if (filters != null) 'filters': filters!,
    if (id != null) 'id': id!,
    if (identity != null) 'identity': identity!,
    if (name != null) 'name': name!,
    if (precedence != null) 'precedence': precedence!,
    if (readOnly != null) 'read_only': readOnly!,
    if (ruleSettings != null) 'rule_settings': ruleSettings!.toJson(),
    if (schedule != null) 'schedule': schedule!.toJson(),
    if (sharable != null) 'sharable': sharable!,
    if (sourceAccount != null) 'source_account': sourceAccount!,
    if (traffic != null) 'traffic': traffic!,
    if (updatedAt != null) 'updated_at': updatedAt!,
    if (version != null) 'version': version!,
    if (warningStatus != null) 'warning_status': warningStatus!,
  };

  Rules copyWith({
    String? action,
    String? createdAt,
    String? deletedAt,
    String? description,
    String? devicePosture,
    bool? enabled,
    Expiration? expiration,
    List<String>? filters,
    String? id,
    String? identity,
    String? name,
    int? precedence,
    bool? readOnly,
    RuleSettings? ruleSettings,
    Schedule2? schedule,
    bool? sharable,
    String? sourceAccount,
    String? traffic,
    String? updatedAt,
    int? version,
    String? warningStatus,
    Map<String, Object?>? extra,
  }) => Rules(
    action: action ?? this.action,
    createdAt: createdAt ?? this.createdAt,
    deletedAt: deletedAt ?? this.deletedAt,
    description: description ?? this.description,
    devicePosture: devicePosture ?? this.devicePosture,
    enabled: enabled ?? this.enabled,
    expiration: expiration ?? this.expiration,
    filters: filters ?? this.filters,
    id: id ?? this.id,
    identity: identity ?? this.identity,
    name: name ?? this.name,
    precedence: precedence ?? this.precedence,
    readOnly: readOnly ?? this.readOnly,
    ruleSettings: ruleSettings ?? this.ruleSettings,
    schedule: schedule ?? this.schedule,
    sharable: sharable ?? this.sharable,
    sourceAccount: sourceAccount ?? this.sourceAccount,
    traffic: traffic ?? this.traffic,
    updatedAt: updatedAt ?? this.updatedAt,
    version: version ?? this.version,
    warningStatus: warningStatus ?? this.warningStatus,
    extra: extra ?? this.extra,
  );
}

class Rules2 {
  const Rules2({
    this.actions,
    this.enabled,
    this.id,
    this.matchers,
    this.name,
    this.priority,
    this.source,
    this.tag,
    this.extra = const <String, Object?>{},
  });

  factory Rules2.fromJson(Map<String, Object?> json) => Rules2(
    actions: asModelList(json['actions'], RuleAction.fromJson),
    enabled: asBool(json['enabled']),
    id: asString(json['id']),
    matchers: asModelList(json['matchers'], RuleMatcher.fromJson),
    name: asString(json['name']),
    priority: asNum(json['priority']),
    source: asString(json['source']),
    tag: asString(json['tag']),
    extra: extraOf(json, _knownKeys),
  );

  /// List actions patterns.
  final List<RuleAction>? actions;

  /// Routing rule status. Allowed values: `true`, `false`.
  final bool? enabled;

  /// Routing rule identifier.
  final String? id;

  /// Matching patterns to forward to your actions. Creating or updating a rule
  /// requires exactly one matcher.
  final List<RuleMatcher>? matchers;

  /// Routing rule name.
  final String? name;

  /// Priority of the routing rule.
  final num? priority;

  /// Who manages the rule. `api` covers dashboard, generic API, and Terraform;
  /// `wrangler` means the rule is managed by a Worker's wrangler.jsonc. Defaults
  /// to `api` when omitted on write. Allowed values: `api`, `wrangler`.
  final String? source;

  /// Routing rule tag. (Deprecated, replaced by routing rule identifier)
  final String? tag;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'actions',
    'enabled',
    'id',
    'matchers',
    'name',
    'priority',
    'source',
    'tag',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (actions != null) 'actions': actions!.map((e) => e.toJson()).toList(),
    if (enabled != null) 'enabled': enabled!,
    if (id != null) 'id': id!,
    if (matchers != null) 'matchers': matchers!.map((e) => e.toJson()).toList(),
    if (name != null) 'name': name!,
    if (priority != null) 'priority': priority!,
    if (source != null) 'source': source!,
    if (tag != null) 'tag': tag!,
  };

  Rules2 copyWith({
    List<RuleAction>? actions,
    bool? enabled,
    String? id,
    List<RuleMatcher>? matchers,
    String? name,
    num? priority,
    String? source,
    String? tag,
    Map<String, Object?>? extra,
  }) => Rules2(
    actions: actions ?? this.actions,
    enabled: enabled ?? this.enabled,
    id: id ?? this.id,
    matchers: matchers ?? this.matchers,
    name: name ?? this.name,
    priority: priority ?? this.priority,
    source: source ?? this.source,
    tag: tag ?? this.tag,
    extra: extra ?? this.extra,
  );
}

class Schedule {
  const Schedule({
    this.createdOn,
    this.cron,
    this.modifiedOn,
    this.extra = const <String, Object?>{},
  });

  factory Schedule.fromJson(Map<String, Object?> json) => Schedule(
    createdOn: asString(json['created_on']),
    cron: asString(json['cron']),
    modifiedOn: asString(json['modified_on']),
    extra: extraOf(json, _knownKeys),
  );

  final String? createdOn;
  final String? cron;
  final String? modifiedOn;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'created_on', 'cron', 'modified_on'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (createdOn != null) 'created_on': createdOn!,
    if (cron != null) 'cron': cron!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
  };

  Schedule copyWith({
    String? createdOn,
    String? cron,
    String? modifiedOn,
    Map<String, Object?>? extra,
  }) => Schedule(
    createdOn: createdOn ?? this.createdOn,
    cron: cron ?? this.cron,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    extra: extra ?? this.extra,
  );
}

/// Defines the schedule for activating DNS policies. Settable only for `dns`
/// and `dns_resolver` rules.
class Schedule2 {
  const Schedule2({
    this.fri,
    this.mon,
    this.sat,
    this.sun,
    this.thu,
    this.timeZone,
    this.tue,
    this.wed,
    this.extra = const <String, Object?>{},
  });

  factory Schedule2.fromJson(Map<String, Object?> json) => Schedule2(
    fri: asString(json['fri']),
    mon: asString(json['mon']),
    sat: asString(json['sat']),
    sun: asString(json['sun']),
    thu: asString(json['thu']),
    timeZone: asString(json['time_zone']),
    tue: asString(json['tue']),
    wed: asString(json['wed']),
    extra: extraOf(json, _knownKeys),
  );

  /// Specify the time intervals when the rule is active on Fridays, in the
  /// increasing order from 00:00-24:00. If this parameter omitted, the rule is
  /// deactivated on Fridays. API returns a formatted version of this string,
  /// which may cause Terraform drift if a unformatted value is used.
  final String? fri;

  /// Specify the time intervals when the rule is active on Mondays, in the
  /// increasing order from 00:00-24:00(capped at maximum of 6 time splits). If
  /// this parameter omitted, the rule is deactivated on Mondays. API returns a
  /// formatted version of this string, which may cause Terraform drift if a
  /// unformatted value is used.
  final String? mon;

  /// Specify the time intervals when the rule is active on Saturdays, in the
  /// increasing order from 00:00-24:00. If this parameter omitted, the rule is
  /// deactivated on Saturdays. API returns a formatted version of this string,
  /// which may cause Terraform drift if a unformatted value is used.
  final String? sat;

  /// Specify the time intervals when the rule is active on Sundays, in the
  /// increasing order from 00:00-24:00. If this parameter omitted, the rule is
  /// deactivated on Sundays. API returns a formatted version of this string,
  /// which may cause Terraform drift if a unformatted value is used.
  final String? sun;

  /// Specify the time intervals when the rule is active on Thursdays, in the
  /// increasing order from 00:00-24:00. If this parameter omitted, the rule is
  /// deactivated on Thursdays. API returns a formatted version of this string,
  /// which may cause Terraform drift if a unformatted value is used.
  final String? thu;

  /// Specify the time zone for rule evaluation. When a [valid time zone city
  /// name](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones#List) is
  /// provided, Gateway always uses the current time for that time zone. When this
  /// parameter is omitted, Gateway uses the time zone determined from the user's
  /// IP address. Colo time zone is used when the user's IP address does not
  /// resolve to a location.
  final String? timeZone;

  /// Specify the time intervals when the rule is active on Tuesdays, in the
  /// increasing order from 00:00-24:00. If this parameter omitted, the rule is
  /// deactivated on Tuesdays. API returns a formatted version of this string,
  /// which may cause Terraform drift if a unformatted value is used.
  final String? tue;

  /// Specify the time intervals when the rule is active on Wednesdays, in the
  /// increasing order from 00:00-24:00. If this parameter omitted, the rule is
  /// deactivated on Wednesdays. API returns a formatted version of this string,
  /// which may cause Terraform drift if a unformatted value is used.
  final String? wed;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'fri',
    'mon',
    'sat',
    'sun',
    'thu',
    'time_zone',
    'tue',
    'wed',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (fri != null) 'fri': fri!,
    if (mon != null) 'mon': mon!,
    if (sat != null) 'sat': sat!,
    if (sun != null) 'sun': sun!,
    if (thu != null) 'thu': thu!,
    if (timeZone != null) 'time_zone': timeZone!,
    if (tue != null) 'tue': tue!,
    if (wed != null) 'wed': wed!,
  };

  Schedule2 copyWith({
    String? fri,
    String? mon,
    String? sat,
    String? sun,
    String? thu,
    String? timeZone,
    String? tue,
    String? wed,
    Map<String, Object?>? extra,
  }) => Schedule2(
    fri: fri ?? this.fri,
    mon: mon ?? this.mon,
    sat: sat ?? this.sat,
    sun: sun ?? this.sun,
    thu: thu ?? this.thu,
    timeZone: timeZone ?? this.timeZone,
    tue: tue ?? this.tue,
    wed: wed ?? this.wed,
    extra: extra ?? this.extra,
  );
}

class SchemasConnection {
  const SchemasConnection({
    this.clientId,
    this.clientVersion,
    this.coloName,
    this.id,
    this.isPendingReconnect,
    this.openedAt,
    this.originIp,
    this.uuid,
    this.extra = const <String, Object?>{},
  });

  factory SchemasConnection.fromJson(Map<String, Object?> json) =>
      SchemasConnection(
        clientId: asString(json['client_id']),
        clientVersion: asString(json['client_version']),
        coloName: asString(json['colo_name']),
        id: asString(json['id']),
        isPendingReconnect: asBool(json['is_pending_reconnect']),
        openedAt: asString(json['opened_at']),
        originIp: asString(json['origin_ip']),
        uuid: asString(json['uuid']),
        extra: extraOf(json, _knownKeys),
      );

  /// UUID of the Cloudflare Tunnel connector.
  final String? clientId;

  /// The cloudflared version used to establish this connection.
  final String? clientVersion;

  /// The Cloudflare data center used for this connection.
  final String? coloName;

  /// UUID of the Cloudflare Tunnel connection.
  final String? id;

  /// Cloudflare continues to track connections for several minutes after they
  /// disconnect. This is an optimization to improve latency and reliability of
  /// reconnecting. If `true`, the connection has disconnected but is still being
  /// tracked. If `false`, the connection is actively serving traffic.
  final bool? isPendingReconnect;

  /// Timestamp of when the connection was established.
  final String? openedAt;
  final String? originIp;

  /// UUID of the Cloudflare Tunnel connection.
  final String? uuid;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'client_id',
    'client_version',
    'colo_name',
    'id',
    'is_pending_reconnect',
    'opened_at',
    'origin_ip',
    'uuid',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (clientId != null) 'client_id': clientId!,
    if (clientVersion != null) 'client_version': clientVersion!,
    if (coloName != null) 'colo_name': coloName!,
    if (id != null) 'id': id!,
    if (isPendingReconnect != null) 'is_pending_reconnect': isPendingReconnect!,
    if (openedAt != null) 'opened_at': openedAt!,
    if (originIp != null) 'origin_ip': originIp!,
    if (uuid != null) 'uuid': uuid!,
  };

  SchemasConnection copyWith({
    String? clientId,
    String? clientVersion,
    String? coloName,
    String? id,
    bool? isPendingReconnect,
    String? openedAt,
    String? originIp,
    String? uuid,
    Map<String, Object?>? extra,
  }) => SchemasConnection(
    clientId: clientId ?? this.clientId,
    clientVersion: clientVersion ?? this.clientVersion,
    coloName: coloName ?? this.coloName,
    id: id ?? this.id,
    isPendingReconnect: isPendingReconnect ?? this.isPendingReconnect,
    openedAt: openedAt ?? this.openedAt,
    originIp: originIp ?? this.originIp,
    uuid: uuid ?? this.uuid,
    extra: extra ?? this.extra,
  );
}

/// The request header is used to pass additional information with an HTTP
/// request. Currently supported header is 'Host'.
class SchemasHeader {
  const SchemasHeader({this.host, this.extra = const <String, Object?>{}});

  factory SchemasHeader.fromJson(Map<String, Object?> json) => SchemasHeader(
    host: asPrimitiveList<String>(json['Host'], asString),
    extra: extraOf(json, _knownKeys),
  );

  /// The 'Host' header allows to override the hostname set in the HTTP request.
  /// Current support is 1 'Host' header override per origin.
  final List<String>? host;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'Host'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (host != null) 'Host': host!,
  };

  SchemasHeader copyWith({List<String>? host, Map<String, Object?>? extra}) =>
      SchemasHeader(host: host ?? this.host, extra: extra ?? this.extra);
}

/// Configuration for provisioning to this application via SCIM. This is
/// currently in closed beta.
class ScimConfig {
  const ScimConfig({
    this.authentication,
    this.deactivateOnDelete,
    this.enabled,
    this.idpUid,
    this.mappings,
    this.remoteUri,
    this.extra = const <String, Object?>{},
  });

  factory ScimConfig.fromJson(Map<String, Object?> json) => ScimConfig(
    authentication: asModel(
      json['authentication'],
      ScimConfigAuthentication.fromJson,
    ),
    deactivateOnDelete: asBool(json['deactivate_on_delete']),
    enabled: asBool(json['enabled']),
    idpUid: asString(json['idp_uid']),
    mappings: asModelList(json['mappings'], ScimConfigMapping.fromJson),
    remoteUri: asString(json['remote_uri']),
    extra: extraOf(json, _knownKeys),
  );

  final ScimConfigAuthentication? authentication;

  /// If false, propagates DELETE requests to the target application for SCIM
  /// resources. If true, sets 'active' to false on the SCIM resource. Note: Some
  /// targets do not support DELETE operations.
  final bool? deactivateOnDelete;

  /// Whether SCIM provisioning is turned on for this application.
  final bool? enabled;

  /// The UID of the IdP to use as the source for SCIM resources to provision to
  /// this application.
  final String? idpUid;

  /// A list of mappings to apply to SCIM resources before provisioning them in
  /// this application. These can transform or filter the resources to be
  /// provisioned.
  final List<ScimConfigMapping>? mappings;

  /// The base URI for the application's SCIM-compatible API.
  final String? remoteUri;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'authentication',
    'deactivate_on_delete',
    'enabled',
    'idp_uid',
    'mappings',
    'remote_uri',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (authentication != null) 'authentication': authentication!.toJson(),
    if (deactivateOnDelete != null) 'deactivate_on_delete': deactivateOnDelete!,
    if (enabled != null) 'enabled': enabled!,
    if (idpUid != null) 'idp_uid': idpUid!,
    if (mappings != null) 'mappings': mappings!.map((e) => e.toJson()).toList(),
    if (remoteUri != null) 'remote_uri': remoteUri!,
  };

  ScimConfig copyWith({
    ScimConfigAuthentication? authentication,
    bool? deactivateOnDelete,
    bool? enabled,
    String? idpUid,
    List<ScimConfigMapping>? mappings,
    String? remoteUri,
    Map<String, Object?>? extra,
  }) => ScimConfig(
    authentication: authentication ?? this.authentication,
    deactivateOnDelete: deactivateOnDelete ?? this.deactivateOnDelete,
    enabled: enabled ?? this.enabled,
    idpUid: idpUid ?? this.idpUid,
    mappings: mappings ?? this.mappings,
    remoteUri: remoteUri ?? this.remoteUri,
    extra: extra ?? this.extra,
  );
}

class ScimConfigAuthentication {
  const ScimConfigAuthentication({
    this.password,
    this.scheme,
    this.user,
    this.token,
    this.authorizationUrl,
    this.clientId,
    this.clientSecret,
    this.scopes,
    this.tokenUrl,
    this.extra = const <String, Object?>{},
  });

  factory ScimConfigAuthentication.fromJson(Map<String, Object?> json) =>
      ScimConfigAuthentication(
        password: asString(json['password']),
        scheme: asString(json['scheme']),
        user: asString(json['user']),
        token: asString(json['token']),
        authorizationUrl: asString(json['authorization_url']),
        clientId: asString(json['client_id']),
        clientSecret: asString(json['client_secret']),
        scopes: asPrimitiveList<String>(json['scopes'], asString),
        tokenUrl: asString(json['token_url']),
        extra: extraOf(json, _knownKeys),
      );

  /// Password used to authenticate with the remote SCIM service.
  final String? password;

  /// The authentication scheme to use when making SCIM requests to this
  /// application. Allowed values: `access_service_token`.
  final String? scheme;

  /// User name used to authenticate with the remote SCIM service.
  final String? user;

  /// Token used to authenticate with the remote SCIM service.
  final String? token;

  /// URL used to generate the auth code used during token generation.
  final String? authorizationUrl;

  /// Client ID of the Access service token used to authenticate with the remote
  /// service.
  final String? clientId;

  /// Client secret of the Access service token used to authenticate with the
  /// remote service.
  final String? clientSecret;

  /// The authorization scopes to request when generating the token used to
  /// authenticate with the remove SCIM service.
  final List<String>? scopes;

  /// URL used to generate the token used to authenticate with the remote SCIM
  /// service.
  final String? tokenUrl;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'password',
    'scheme',
    'user',
    'token',
    'authorization_url',
    'client_id',
    'client_secret',
    'scopes',
    'token_url',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (password != null) 'password': password!,
    if (scheme != null) 'scheme': scheme!,
    if (user != null) 'user': user!,
    if (token != null) 'token': token!,
    if (authorizationUrl != null) 'authorization_url': authorizationUrl!,
    if (clientId != null) 'client_id': clientId!,
    if (clientSecret != null) 'client_secret': clientSecret!,
    if (scopes != null) 'scopes': scopes!,
    if (tokenUrl != null) 'token_url': tokenUrl!,
  };

  ScimConfigAuthentication copyWith({
    String? password,
    String? scheme,
    String? user,
    String? token,
    String? authorizationUrl,
    String? clientId,
    String? clientSecret,
    List<String>? scopes,
    String? tokenUrl,
    Map<String, Object?>? extra,
  }) => ScimConfigAuthentication(
    password: password ?? this.password,
    scheme: scheme ?? this.scheme,
    user: user ?? this.user,
    token: token ?? this.token,
    authorizationUrl: authorizationUrl ?? this.authorizationUrl,
    clientId: clientId ?? this.clientId,
    clientSecret: clientSecret ?? this.clientSecret,
    scopes: scopes ?? this.scopes,
    tokenUrl: tokenUrl ?? this.tokenUrl,
    extra: extra ?? this.extra,
  );
}

/// Transformations and filters applied to resources before they are provisioned
/// in the remote SCIM service.
class ScimConfigMapping {
  const ScimConfigMapping({
    this.enabled,
    this.filter,
    this.operations,
    this.schema,
    this.strictness,
    this.transformJsonata,
    this.extra = const <String, Object?>{},
  });

  factory ScimConfigMapping.fromJson(Map<String, Object?> json) =>
      ScimConfigMapping(
        enabled: asBool(json['enabled']),
        filter: asString(json['filter']),
        operations: asModel(
          json['operations'],
          ScimConfigMappingOperations.fromJson,
        ),
        schema: asString(json['schema']),
        strictness: asString(json['strictness']),
        transformJsonata: asString(json['transform_jsonata']),
        extra: extraOf(json, _knownKeys),
      );

  /// Whether or not this mapping is enabled.
  final bool? enabled;

  /// A [SCIM filter
  /// expression](https://datatracker.ietf.org/doc/html/rfc7644#section-3.4.2.2)
  /// that matches resources that should be provisioned to this application.
  final String? filter;

  /// Whether or not this mapping applies to creates, updates, or deletes.
  final ScimConfigMappingOperations? operations;

  /// Which SCIM resource type this mapping applies to.
  final String? schema;

  /// The level of adherence to outbound resource schemas when provisioning to
  /// this mapping. ‘Strict’ removes unknown values, while ‘passthrough’ passes
  /// unknown values to the target. Allowed values: `strict`, `passthrough`.
  final String? strictness;

  /// A [JSONata](https://jsonata.org/) expression that transforms the resource
  /// before provisioning it in the application.
  final String? transformJsonata;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'enabled',
    'filter',
    'operations',
    'schema',
    'strictness',
    'transform_jsonata',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
    if (filter != null) 'filter': filter!,
    if (operations != null) 'operations': operations!.toJson(),
    if (schema != null) 'schema': schema!,
    if (strictness != null) 'strictness': strictness!,
    if (transformJsonata != null) 'transform_jsonata': transformJsonata!,
  };

  ScimConfigMapping copyWith({
    bool? enabled,
    String? filter,
    ScimConfigMappingOperations? operations,
    String? schema,
    String? strictness,
    String? transformJsonata,
    Map<String, Object?>? extra,
  }) => ScimConfigMapping(
    enabled: enabled ?? this.enabled,
    filter: filter ?? this.filter,
    operations: operations ?? this.operations,
    schema: schema ?? this.schema,
    strictness: strictness ?? this.strictness,
    transformJsonata: transformJsonata ?? this.transformJsonata,
    extra: extra ?? this.extra,
  );
}

/// Whether or not this mapping applies to creates, updates, or deletes.
class ScimConfigMappingOperations {
  const ScimConfigMappingOperations({
    this.create,
    this.delete,
    this.update,
    this.extra = const <String, Object?>{},
  });

  factory ScimConfigMappingOperations.fromJson(Map<String, Object?> json) =>
      ScimConfigMappingOperations(
        create: asBool(json['create']),
        delete: asBool(json['delete']),
        update: asBool(json['update']),
        extra: extraOf(json, _knownKeys),
      );

  /// Whether or not this mapping applies to create (POST) operations.
  final bool? create;

  /// Whether or not this mapping applies to DELETE operations.
  final bool? delete;

  /// Whether or not this mapping applies to update (PATCH/PUT) operations.
  final bool? update;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'create', 'delete', 'update'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (create != null) 'create': create!,
    if (delete != null) 'delete': delete!,
    if (update != null) 'update': update!,
  };

  ScimConfigMappingOperations copyWith({
    bool? create,
    bool? delete,
    bool? update,
    Map<String, Object?>? extra,
  }) => ScimConfigMappingOperations(
    create: create ?? this.create,
    delete: delete ?? this.delete,
    update: update ?? this.update,
    extra: extra ?? this.extra,
  );
}

class ScriptAndVersionSettingsItem {
  const ScriptAndVersionSettingsItem({
    this.annotations,
    this.bindings,
    this.cacheOptions,
    this.compatibilityDate,
    this.compatibilityFlags,
    this.exports,
    this.exportsReconciliation,
    this.limits,
    this.logpush,
    this.migrations,
    this.observability,
    this.placement,
    this.tags,
    this.tailConsumers,
    this.usageModel,
    this.extra = const <String, Object?>{},
  });

  factory ScriptAndVersionSettingsItem.fromJson(Map<String, Object?> json) =>
      ScriptAndVersionSettingsItem(
        annotations: asModel(
          json['annotations'],
          ScriptAndVersionSettingsItemAnnotations.fromJson,
        ),
        bindings: json['bindings'],
        cacheOptions: asModel(json['cache_options'], CacheOptions.fromJson),
        compatibilityDate: json['compatibility_date'],
        compatibilityFlags: json['compatibility_flags'],
        exports: asMap(json['exports']),
        exportsReconciliation: asModel(
          json['exports_reconciliation'],
          ExportsReconciliationResult.fromJson,
        ),
        limits: asModel(json['limits'], Limits.fromJson),
        logpush: asBool(json['logpush']),
        migrations: asModel(
          json['migrations'],
          ScriptAndVersionSettingsItemMigrations.fromJson,
        ),
        observability: asModel(json['observability'], Observability2.fromJson),
        placement: asModel(
          json['placement'],
          ScriptAndVersionSettingsItemPlacement.fromJson,
        ),
        tags: json['tags'],
        tailConsumers: json['tail_consumers'],
        usageModel: asString(json['usage_model']),
        extra: extraOf(json, _knownKeys),
      );

  /// Annotations for the Worker version. Annotations are not inherited across
  /// settings updates; omitting this field means the new version will have no
  /// annotations.
  final ScriptAndVersionSettingsItemAnnotations? annotations;
  final Object? bindings;

  /// Global CacheW configuration for the Worker. When caching is on, the platform
  /// provisions a `cloudflare.app` zone for the Worker. A `type: worker` entry in
  /// the `exports` map can override this value for a single entrypoint.
  final CacheOptions? cacheOptions;
  final Object? compatibilityDate;
  final Object? compatibilityFlags;

  /// Declarative exports for the Worker, keyed by export name. Worker entrypoint
  /// entries (`type: worker`) carry cache configuration for that entrypoint.
  /// Durable Object entries (`type: durable-object`) are also configured here and
  /// drive namespace reconciliation. At most 100 entries; class names are at most
  /// 128 characters.
  final Map<String, Object?>? exports;

  /// Summary of what the declarative exports reconciliation did on this upload.
  /// Present only on uploads that included an `exports` block. Reconciliation
  /// acts on Durable Object entries; `type: worker` entries in the same map do
  /// not participate. Every array is always present (possibly empty) so clients
  /// can iterate unconditionally. Clients should surface `warnings` prominently,
  /// render `info` at lower visibility, and use `removable_entries` as the "safe
  /// to delete from your config" hint.
  final ExportsReconciliationResult? exportsReconciliation;

  /// Limits to apply for this Worker.
  final Limits? limits;

  /// Whether Logpush is turned on for the Worker.
  final bool? logpush;

  /// Migrations to apply for Durable Objects associated with this Worker.
  final ScriptAndVersionSettingsItemMigrations? migrations;

  /// Observability settings for the Worker.
  final Observability2? observability;
  final ScriptAndVersionSettingsItemPlacement? placement;
  final Object? tags;
  final Object? tailConsumers;

  /// Usage model for the Worker invocations. Allowed values: `standard`,
  /// `bundled`, `unbound`.
  final String? usageModel;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'annotations',
    'bindings',
    'cache_options',
    'compatibility_date',
    'compatibility_flags',
    'exports',
    'exports_reconciliation',
    'limits',
    'logpush',
    'migrations',
    'observability',
    'placement',
    'tags',
    'tail_consumers',
    'usage_model',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (annotations != null) 'annotations': annotations!.toJson(),
    if (bindings != null) 'bindings': bindings!,
    if (cacheOptions != null) 'cache_options': cacheOptions!.toJson(),
    if (compatibilityDate != null) 'compatibility_date': compatibilityDate!,
    if (compatibilityFlags != null) 'compatibility_flags': compatibilityFlags!,
    if (exports != null) 'exports': exports!,
    if (exportsReconciliation != null)
      'exports_reconciliation': exportsReconciliation!.toJson(),
    if (limits != null) 'limits': limits!.toJson(),
    if (logpush != null) 'logpush': logpush!,
    if (migrations != null) 'migrations': migrations!.toJson(),
    if (observability != null) 'observability': observability!.toJson(),
    if (placement != null) 'placement': placement!.toJson(),
    if (tags != null) 'tags': tags!,
    if (tailConsumers != null) 'tail_consumers': tailConsumers!,
    if (usageModel != null) 'usage_model': usageModel!,
  };

  ScriptAndVersionSettingsItem copyWith({
    ScriptAndVersionSettingsItemAnnotations? annotations,
    Object? bindings,
    CacheOptions? cacheOptions,
    Object? compatibilityDate,
    Object? compatibilityFlags,
    Map<String, Object?>? exports,
    ExportsReconciliationResult? exportsReconciliation,
    Limits? limits,
    bool? logpush,
    ScriptAndVersionSettingsItemMigrations? migrations,
    Observability2? observability,
    ScriptAndVersionSettingsItemPlacement? placement,
    Object? tags,
    Object? tailConsumers,
    String? usageModel,
    Map<String, Object?>? extra,
  }) => ScriptAndVersionSettingsItem(
    annotations: annotations ?? this.annotations,
    bindings: bindings ?? this.bindings,
    cacheOptions: cacheOptions ?? this.cacheOptions,
    compatibilityDate: compatibilityDate ?? this.compatibilityDate,
    compatibilityFlags: compatibilityFlags ?? this.compatibilityFlags,
    exports: exports ?? this.exports,
    exportsReconciliation: exportsReconciliation ?? this.exportsReconciliation,
    limits: limits ?? this.limits,
    logpush: logpush ?? this.logpush,
    migrations: migrations ?? this.migrations,
    observability: observability ?? this.observability,
    placement: placement ?? this.placement,
    tags: tags ?? this.tags,
    tailConsumers: tailConsumers ?? this.tailConsumers,
    usageModel: usageModel ?? this.usageModel,
    extra: extra ?? this.extra,
  );
}

/// Annotations for the Worker version. Annotations are not inherited across
/// settings updates; omitting this field means the new version will have no
/// annotations.
class ScriptAndVersionSettingsItemAnnotations {
  const ScriptAndVersionSettingsItemAnnotations({
    this.workersMessage,
    this.workersTag,
    this.workersTriggeredBy,
    this.extra = const <String, Object?>{},
  });

  factory ScriptAndVersionSettingsItemAnnotations.fromJson(
    Map<String, Object?> json,
  ) => ScriptAndVersionSettingsItemAnnotations(
    workersMessage: asString(json['workers/message']),
    workersTag: asString(json['workers/tag']),
    workersTriggeredBy: asString(json['workers/triggered_by']),
    extra: extraOf(json, _knownKeys),
  );

  /// Human-readable message about the version. Truncated to 1000 bytes if longer.
  final String? workersMessage;

  /// User-provided identifier for the version. Maximum 100 bytes.
  final String? workersTag;

  /// Operation that triggered the creation of the version. This is read-only and
  /// set by the server.
  final String? workersTriggeredBy;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'workers/message',
    'workers/tag',
    'workers/triggered_by',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (workersMessage != null) 'workers/message': workersMessage!,
    if (workersTag != null) 'workers/tag': workersTag!,
    if (workersTriggeredBy != null) 'workers/triggered_by': workersTriggeredBy!,
  };

  ScriptAndVersionSettingsItemAnnotations copyWith({
    String? workersMessage,
    String? workersTag,
    String? workersTriggeredBy,
    Map<String, Object?>? extra,
  }) => ScriptAndVersionSettingsItemAnnotations(
    workersMessage: workersMessage ?? this.workersMessage,
    workersTag: workersTag ?? this.workersTag,
    workersTriggeredBy: workersTriggeredBy ?? this.workersTriggeredBy,
    extra: extra ?? this.extra,
  );
}

/// Migrations to apply for Durable Objects associated with this Worker.
class ScriptAndVersionSettingsItemMigrations {
  const ScriptAndVersionSettingsItemMigrations({
    this.newTag,
    this.oldTag,
    this.deletedClasses,
    this.newClasses,
    this.newSqliteClasses,
    this.renamedClasses,
    this.transferredClasses,
    this.steps,
    this.extra = const <String, Object?>{},
  });

  factory ScriptAndVersionSettingsItemMigrations.fromJson(
    Map<String, Object?> json,
  ) => ScriptAndVersionSettingsItemMigrations(
    newTag: asString(json['new_tag']),
    oldTag: asString(json['old_tag']),
    deletedClasses: asPrimitiveList<String>(json['deleted_classes'], asString),
    newClasses: asPrimitiveList<String>(json['new_classes'], asString),
    newSqliteClasses: asPrimitiveList<String>(
      json['new_sqlite_classes'],
      asString,
    ),
    renamedClasses: asModelList(
      json['renamed_classes'],
      ScriptAndVersionSettingsItemMigrationsRenamedClassesItem.fromJson,
    ),
    transferredClasses: asModelList(
      json['transferred_classes'],
      ScriptAndVersionSettingsItemMigrationsTransferredClassesItem.fromJson,
    ),
    steps: asModelList(json['steps'], MigrationStep.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// Tag to set as the latest migration tag.
  final String? newTag;

  /// Tag used to verify against the latest migration tag for this Worker. If they
  /// don't match, the upload is rejected.
  final String? oldTag;

  /// A list of classes to delete Durable Object namespaces from.
  final List<String>? deletedClasses;

  /// A list of classes to create Durable Object namespaces from.
  final List<String>? newClasses;

  /// A list of classes to create Durable Object namespaces with SQLite from.
  final List<String>? newSqliteClasses;

  /// A list of classes with Durable Object namespaces that were renamed.
  final List<ScriptAndVersionSettingsItemMigrationsRenamedClassesItem>?
  renamedClasses;

  /// A list of transfers for Durable Object namespaces from a different Worker
  /// and class to a class defined in this Worker.
  final List<ScriptAndVersionSettingsItemMigrationsTransferredClassesItem>?
  transferredClasses;

  /// Migrations to apply in order.
  final List<MigrationStep>? steps;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'new_tag',
    'old_tag',
    'deleted_classes',
    'new_classes',
    'new_sqlite_classes',
    'renamed_classes',
    'transferred_classes',
    'steps',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (newTag != null) 'new_tag': newTag!,
    if (oldTag != null) 'old_tag': oldTag!,
    if (deletedClasses != null) 'deleted_classes': deletedClasses!,
    if (newClasses != null) 'new_classes': newClasses!,
    if (newSqliteClasses != null) 'new_sqlite_classes': newSqliteClasses!,
    if (renamedClasses != null)
      'renamed_classes': renamedClasses!.map((e) => e.toJson()).toList(),
    if (transferredClasses != null)
      'transferred_classes': transferredClasses!
          .map((e) => e.toJson())
          .toList(),
    if (steps != null) 'steps': steps!.map((e) => e.toJson()).toList(),
  };

  ScriptAndVersionSettingsItemMigrations copyWith({
    String? newTag,
    String? oldTag,
    List<String>? deletedClasses,
    List<String>? newClasses,
    List<String>? newSqliteClasses,
    List<ScriptAndVersionSettingsItemMigrationsRenamedClassesItem>?
    renamedClasses,
    List<ScriptAndVersionSettingsItemMigrationsTransferredClassesItem>?
    transferredClasses,
    List<MigrationStep>? steps,
    Map<String, Object?>? extra,
  }) => ScriptAndVersionSettingsItemMigrations(
    newTag: newTag ?? this.newTag,
    oldTag: oldTag ?? this.oldTag,
    deletedClasses: deletedClasses ?? this.deletedClasses,
    newClasses: newClasses ?? this.newClasses,
    newSqliteClasses: newSqliteClasses ?? this.newSqliteClasses,
    renamedClasses: renamedClasses ?? this.renamedClasses,
    transferredClasses: transferredClasses ?? this.transferredClasses,
    steps: steps ?? this.steps,
    extra: extra ?? this.extra,
  );
}

class ScriptAndVersionSettingsItemMigrationsRenamedClassesItem {
  const ScriptAndVersionSettingsItemMigrationsRenamedClassesItem({
    this.from,
    this.to,
    this.extra = const <String, Object?>{},
  });

  factory ScriptAndVersionSettingsItemMigrationsRenamedClassesItem.fromJson(
    Map<String, Object?> json,
  ) => ScriptAndVersionSettingsItemMigrationsRenamedClassesItem(
    from: asString(json['from']),
    to: asString(json['to']),
    extra: extraOf(json, _knownKeys),
  );

  final String? from;
  final String? to;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'from', 'to'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (from != null) 'from': from!,
    if (to != null) 'to': to!,
  };

  ScriptAndVersionSettingsItemMigrationsRenamedClassesItem copyWith({
    String? from,
    String? to,
    Map<String, Object?>? extra,
  }) => ScriptAndVersionSettingsItemMigrationsRenamedClassesItem(
    from: from ?? this.from,
    to: to ?? this.to,
    extra: extra ?? this.extra,
  );
}

class ScriptAndVersionSettingsItemMigrationsTransferredClassesItem {
  const ScriptAndVersionSettingsItemMigrationsTransferredClassesItem({
    this.from,
    this.fromScript,
    this.to,
    this.extra = const <String, Object?>{},
  });

  factory ScriptAndVersionSettingsItemMigrationsTransferredClassesItem.fromJson(
    Map<String, Object?> json,
  ) => ScriptAndVersionSettingsItemMigrationsTransferredClassesItem(
    from: asString(json['from']),
    fromScript: asString(json['from_script']),
    to: asString(json['to']),
    extra: extraOf(json, _knownKeys),
  );

  final String? from;
  final String? fromScript;
  final String? to;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'from', 'from_script', 'to'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (from != null) 'from': from!,
    if (fromScript != null) 'from_script': fromScript!,
    if (to != null) 'to': to!,
  };

  ScriptAndVersionSettingsItemMigrationsTransferredClassesItem copyWith({
    String? from,
    String? fromScript,
    String? to,
    Map<String, Object?>? extra,
  }) => ScriptAndVersionSettingsItemMigrationsTransferredClassesItem(
    from: from ?? this.from,
    fromScript: fromScript ?? this.fromScript,
    to: to ?? this.to,
    extra: extra ?? this.extra,
  );
}

class ScriptAndVersionSettingsItemPlacement {
  const ScriptAndVersionSettingsItemPlacement({
    this.mode,
    this.region,
    this.hostname,
    this.host,
    this.target,
    this.extra = const <String, Object?>{},
  });

  factory ScriptAndVersionSettingsItemPlacement.fromJson(
    Map<String, Object?> json,
  ) => ScriptAndVersionSettingsItemPlacement(
    mode: asString(json['mode']),
    region: asString(json['region']),
    hostname: asString(json['hostname']),
    host: asString(json['host']),
    target: asModelList(json['target'], PlacementTarget.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// Targeted placement mode. Allowed values: `targeted`.
  final String? mode;

  /// Cloud region for targeted placement in format 'provider:region'.
  final String? region;

  /// HTTP hostname for targeted placement.
  final String? hostname;

  /// TCP host and port for targeted placement.
  final String? host;

  /// Array of placement targets (currently limited to single target).
  final List<PlacementTarget>? target;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'mode',
    'region',
    'hostname',
    'host',
    'target',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (mode != null) 'mode': mode!,
    if (region != null) 'region': region!,
    if (hostname != null) 'hostname': hostname!,
    if (host != null) 'host': host!,
    if (target != null) 'target': target!.map((e) => e.toJson()).toList(),
  };

  ScriptAndVersionSettingsItemPlacement copyWith({
    String? mode,
    String? region,
    String? hostname,
    String? host,
    List<PlacementTarget>? target,
    Map<String, Object?>? extra,
  }) => ScriptAndVersionSettingsItemPlacement(
    mode: mode ?? this.mode,
    region: region ?? this.region,
    hostname: hostname ?? this.hostname,
    host: host ?? this.host,
    target: target ?? this.target,
    extra: extra ?? this.extra,
  );
}

/// Configures attributes for session affinity.
class SessionAffinityAttributes {
  const SessionAffinityAttributes({
    this.drainDuration,
    this.headers,
    this.requireAllHeaders,
    this.samesite,
    this.secure,
    this.zeroDowntimeFailover,
    this.extra = const <String, Object?>{},
  });

  factory SessionAffinityAttributes.fromJson(Map<String, Object?> json) =>
      SessionAffinityAttributes(
        drainDuration: asNum(json['drain_duration']),
        headers: asPrimitiveList<String>(json['headers'], asString),
        requireAllHeaders: asBool(json['require_all_headers']),
        samesite: asString(json['samesite']),
        secure: asString(json['secure']),
        zeroDowntimeFailover: asString(json['zero_downtime_failover']),
        extra: extraOf(json, _knownKeys),
      );

  /// Configures the drain duration in seconds. This field is only used when
  /// session affinity is enabled on the load balancer.
  final num? drainDuration;

  /// Configures the names of HTTP headers to base session affinity on when header
  /// `session_affinity` is enabled. At least one HTTP header name must be
  /// provided. To specify the exact cookies to be used, include an item in the
  /// following format: `"cookie:<cookie-name-1>,<cookie-name-2>"` (example) where
  /// everything after the colon is a comma-separated list of cookie names.
  /// Providing only `"cookie"` will result in all cookies being used. The default
  /// max number of HTTP header names that can be provided depends on your plan: 5
  /// for Enterprise, 1 for all other plans.
  final List<String>? headers;

  /// When header `session_affinity` is enabled, this option can be used to
  /// specify how HTTP headers on load balancing requests will be used. The
  /// supported values are: - `"true"`: Load balancing requests must contain *all*
  /// of the HTTP headers specified by the `headers` session affinity attribute,
  /// otherwise sessions aren't created. - `"false"`: Load balancing requests must
  /// contain *at least one* of the HTTP headers specified by the `headers`
  /// session affinity attribute, otherwise sessions aren't created.
  final bool? requireAllHeaders;

  /// Configures the SameSite attribute on session affinity cookie. Value "Auto"
  /// will be translated to "Lax" or "None" depending if Always Use HTTPS is
  /// enabled. Note: when using value "None", the secure attribute can not be set
  /// to "Never". Allowed values: `Auto`, `Lax`, `None`, `Strict`.
  final String? samesite;

  /// Configures the Secure attribute on session affinity cookie. Value "Always"
  /// indicates the Secure attribute will be set in the Set-Cookie header, "Never"
  /// indicates the Secure attribute will not be set, and "Auto" will set the
  /// Secure attribute depending if Always Use HTTPS is enabled. Allowed values:
  /// `Auto`, `Always`, `Never`.
  final String? secure;

  /// Configures the zero-downtime failover between origins within a pool when
  /// session affinity is enabled. This feature is currently incompatible with
  /// Argo, Tiered Cache, and Bandwidth Alliance. The supported values are: -
  /// `"none"`: No failover takes place for sessions pinned to the origin
  /// (default). - `"temporary"`: Traffic will be sent to another other healthy
  /// origin until the originally pinned origin is available; note that this can
  /// potentially result in heavy origin flapping. - `"sticky"`: The session
  /// affinity cookie is updated and subsequent requests are sent to the new
  /// origin. Note: Zero-downtime failover with sticky sessions is currently not
  /// supported for session affinity by header. Allowed values: `none`,
  /// `temporary`, `sticky`.
  final String? zeroDowntimeFailover;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'drain_duration',
    'headers',
    'require_all_headers',
    'samesite',
    'secure',
    'zero_downtime_failover',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (drainDuration != null) 'drain_duration': drainDuration!,
    if (headers != null) 'headers': headers!,
    if (requireAllHeaders != null) 'require_all_headers': requireAllHeaders!,
    if (samesite != null) 'samesite': samesite!,
    if (secure != null) 'secure': secure!,
    if (zeroDowntimeFailover != null)
      'zero_downtime_failover': zeroDowntimeFailover!,
  };

  SessionAffinityAttributes copyWith({
    num? drainDuration,
    List<String>? headers,
    bool? requireAllHeaders,
    String? samesite,
    String? secure,
    String? zeroDowntimeFailover,
    Map<String, Object?>? extra,
  }) => SessionAffinityAttributes(
    drainDuration: drainDuration ?? this.drainDuration,
    headers: headers ?? this.headers,
    requireAllHeaders: requireAllHeaders ?? this.requireAllHeaders,
    samesite: samesite ?? this.samesite,
    secure: secure ?? this.secure,
    zeroDowntimeFailover: zeroDowntimeFailover ?? this.zeroDowntimeFailover,
    extra: extra ?? this.extra,
  );
}

class Setting {
  const Setting({
    this.editable,
    this.id,
    this.modifiedOn,
    this.value,
    this.timeRemaining,
    this.enabled,
    this.extra = const <String, Object?>{},
  });

  factory Setting.fromJson(Map<String, Object?> json) => Setting(
    editable: asBool(json['editable']),
    id: asString(json['id']),
    modifiedOn: asString(json['modified_on']),
    value: asString(json['value']),
    timeRemaining: asNum(json['time_remaining']),
    enabled: asBool(json['enabled']),
    extra: extraOf(json, _knownKeys),
  );

  /// Whether or not this setting can be modified for this zone (based on your
  /// Cloudflare plan level). Allowed values: `true`, `false`.
  final bool? editable;

  /// ID of the zone setting. Allowed values: `websockets`.
  final String? id;

  /// last time this setting was modified.
  final String? modifiedOn;

  /// Value of the zone setting. Allowed values: `off`, `on`.
  final String? value;

  /// Value of the zone setting. Notes: The interval (in seconds) from when
  /// development mode expires (positive integer) or last expired (negative
  /// integer) for the domain. If development mode has never been enabled, this
  /// value is false.
  final num? timeRemaining;

  /// ssl-recommender enrollment setting.
  final bool? enabled;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'editable',
    'id',
    'modified_on',
    'value',
    'time_remaining',
    'enabled',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (editable != null) 'editable': editable!,
    if (id != null) 'id': id!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (value != null) 'value': value!,
    if (timeRemaining != null) 'time_remaining': timeRemaining!,
    if (enabled != null) 'enabled': enabled!,
  };

  Setting copyWith({
    bool? editable,
    String? id,
    String? modifiedOn,
    String? value,
    num? timeRemaining,
    bool? enabled,
    Map<String, Object?>? extra,
  }) => Setting(
    editable: editable ?? this.editable,
    id: id ?? this.id,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    value: value ?? this.value,
    timeRemaining: timeRemaining ?? this.timeRemaining,
    enabled: enabled ?? this.enabled,
    extra: extra ?? this.extra,
  );
}

class SettingValue {
  const SettingValue({
    this.enabled,
    this.poolId,
    this.cacheByDeviceType,
    this.cf,
    this.hostnames,
    this.wordpress,
    this.wpPlugin,
    this.strictTransportSecurity,
    this.extra = const <String, Object?>{},
  });

  factory SettingValue.fromJson(Map<String, Object?> json) => SettingValue(
    enabled: asBool(json['enabled']),
    poolId: asString(json['pool_id']),
    cacheByDeviceType: asBool(json['cache_by_device_type']),
    cf: asBool(json['cf']),
    hostnames: asPrimitiveList<String>(json['hostnames'], asString),
    wordpress: asBool(json['wordpress']),
    wpPlugin: asBool(json['wp_plugin']),
    strictTransportSecurity: asModel(
      json['strict_transport_security'],
      SettingValueStrictTransportSecurity.fromJson,
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// Indicates whether or not Automatic Platform Optimization is enabled.
  final bool? enabled;

  /// Egress pool id which refers to a grouping of dedicated egress IPs through
  /// which Cloudflare will connect to origin.
  final String? poolId;

  /// Indicates whether or not [cache by device
  /// type](https://developers.cloudflare.com/automatic-platform-optimization/reference/cache-device-type/)
  /// is enabled.
  final bool? cacheByDeviceType;

  /// Indicates whether or not Cloudflare proxy is enabled.
  final bool? cf;

  /// An array of hostnames where Automatic Platform Optimization for WordPress is
  /// activated.
  final List<String>? hostnames;

  /// Indicates whether or not site is powered by WordPress.
  final bool? wordpress;

  /// Indicates whether or not [Cloudflare for WordPress
  /// plugin](https://wordpress.org/plugins/cloudflare/) is installed.
  final bool? wpPlugin;

  /// Strict Transport Security.
  final SettingValueStrictTransportSecurity? strictTransportSecurity;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'enabled',
    'pool_id',
    'cache_by_device_type',
    'cf',
    'hostnames',
    'wordpress',
    'wp_plugin',
    'strict_transport_security',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
    if (poolId != null) 'pool_id': poolId!,
    if (cacheByDeviceType != null) 'cache_by_device_type': cacheByDeviceType!,
    if (cf != null) 'cf': cf!,
    if (hostnames != null) 'hostnames': hostnames!,
    if (wordpress != null) 'wordpress': wordpress!,
    if (wpPlugin != null) 'wp_plugin': wpPlugin!,
    if (strictTransportSecurity != null)
      'strict_transport_security': strictTransportSecurity!.toJson(),
  };

  SettingValue copyWith({
    bool? enabled,
    String? poolId,
    bool? cacheByDeviceType,
    bool? cf,
    List<String>? hostnames,
    bool? wordpress,
    bool? wpPlugin,
    SettingValueStrictTransportSecurity? strictTransportSecurity,
    Map<String, Object?>? extra,
  }) => SettingValue(
    enabled: enabled ?? this.enabled,
    poolId: poolId ?? this.poolId,
    cacheByDeviceType: cacheByDeviceType ?? this.cacheByDeviceType,
    cf: cf ?? this.cf,
    hostnames: hostnames ?? this.hostnames,
    wordpress: wordpress ?? this.wordpress,
    wpPlugin: wpPlugin ?? this.wpPlugin,
    strictTransportSecurity:
        strictTransportSecurity ?? this.strictTransportSecurity,
    extra: extra ?? this.extra,
  );
}

/// Strict Transport Security.
class SettingValueStrictTransportSecurity {
  const SettingValueStrictTransportSecurity({
    this.enabled,
    this.includeSubdomains,
    this.maxAge,
    this.nosniff,
    this.preload,
    this.extra = const <String, Object?>{},
  });

  factory SettingValueStrictTransportSecurity.fromJson(
    Map<String, Object?> json,
  ) => SettingValueStrictTransportSecurity(
    enabled: asBool(json['enabled']),
    includeSubdomains: asBool(json['include_subdomains']),
    maxAge: asNum(json['max_age']),
    nosniff: asBool(json['nosniff']),
    preload: asBool(json['preload']),
    extra: extraOf(json, _knownKeys),
  );

  /// Whether or not strict transport security is enabled.
  final bool? enabled;

  /// Include all subdomains for strict transport security.
  final bool? includeSubdomains;

  /// Max age in seconds of the strict transport security.
  final num? maxAge;

  /// Whether or not to include 'X-Content-Type-Options: nosniff' header.
  final bool? nosniff;

  /// Enable automatic preload of the HSTS configuration.
  final bool? preload;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'enabled',
    'include_subdomains',
    'max_age',
    'nosniff',
    'preload',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
    if (includeSubdomains != null) 'include_subdomains': includeSubdomains!,
    if (maxAge != null) 'max_age': maxAge!,
    if (nosniff != null) 'nosniff': nosniff!,
    if (preload != null) 'preload': preload!,
  };

  SettingValueStrictTransportSecurity copyWith({
    bool? enabled,
    bool? includeSubdomains,
    num? maxAge,
    bool? nosniff,
    bool? preload,
    Map<String, Object?>? extra,
  }) => SettingValueStrictTransportSecurity(
    enabled: enabled ?? this.enabled,
    includeSubdomains: includeSubdomains ?? this.includeSubdomains,
    maxAge: maxAge ?? this.maxAge,
    nosniff: nosniff ?? this.nosniff,
    preload: preload ?? this.preload,
    extra: extra ?? this.extra,
  );
}

/// Settings for the DNS record.
class Settings {
  const Settings({
    this.ipv4Only,
    this.ipv6Only,
    this.extra = const <String, Object?>{},
  });

  factory Settings.fromJson(Map<String, Object?> json) => Settings(
    ipv4Only: asBool(json['ipv4_only']),
    ipv6Only: asBool(json['ipv6_only']),
    extra: extraOf(json, _knownKeys),
  );

  /// When enabled, only A records will be generated, and AAAA records will not be
  /// created. This setting is intended for exceptional cases. Note that this
  /// option only applies to proxied records and it has no effect on whether
  /// Cloudflare communicates with the origin using IPv4 or IPv6.
  final bool? ipv4Only;

  /// When enabled, only AAAA records will be generated, and A records will not be
  /// created. This setting is intended for exceptional cases. Note that this
  /// option only applies to proxied records and it has no effect on whether
  /// Cloudflare communicates with the origin using IPv4 or IPv6.
  final bool? ipv6Only;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'ipv4_only', 'ipv6_only'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (ipv4Only != null) 'ipv4_only': ipv4Only!,
    if (ipv6Only != null) 'ipv6_only': ipv6Only!,
  };

  Settings copyWith({
    bool? ipv4Only,
    bool? ipv6Only,
    Map<String, Object?>? extra,
  }) => Settings(
    ipv4Only: ipv4Only ?? this.ipv4Only,
    ipv6Only: ipv6Only ?? this.ipv6Only,
    extra: extra ?? this.extra,
  );
}

class Settings2 {
  const Settings2({
    this.created,
    this.enabled,
    this.id,
    this.modified,
    this.name,
    this.skipWizard,
    this.status,
    this.supportSubaddress,
    this.tag,
    this.extra = const <String, Object?>{},
  });

  factory Settings2.fromJson(Map<String, Object?> json) => Settings2(
    created: asString(json['created']),
    enabled: asBool(json['enabled']),
    id: asString(json['id']),
    modified: asString(json['modified']),
    name: asString(json['name']),
    skipWizard: asBool(json['skip_wizard']),
    status: asString(json['status']),
    supportSubaddress: asBool(json['support_subaddress']),
    tag: asString(json['tag']),
    extra: extraOf(json, _knownKeys),
  );

  /// The date and time the settings have been created.
  final String? created;

  /// State of the zone settings for Email Routing. Allowed values: `true`,
  /// `false`.
  final bool? enabled;

  /// Email Routing settings identifier.
  final String? id;

  /// The date and time the settings have been modified.
  final String? modified;

  /// Domain of your zone.
  final String? name;

  /// Flag to check if the user skipped the configuration wizard. Allowed values:
  /// `true`, `false`.
  final bool? skipWizard;

  /// Show the state of your account, and the type or configuration error. Allowed
  /// values: `ready`, `unconfigured`, `misconfigured`, `misconfigured/locked`,
  /// `unlocked`.
  final String? status;

  /// Whether subaddressing (plus-addressing) is honored when matching incoming
  /// mail against routing rules. Allowed values: `true`, `false`.
  final bool? supportSubaddress;

  /// Email Routing settings tag. (Deprecated, replaced by Email Routing settings
  /// identifier)
  final String? tag;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'created',
    'enabled',
    'id',
    'modified',
    'name',
    'skip_wizard',
    'status',
    'support_subaddress',
    'tag',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (created != null) 'created': created!,
    if (enabled != null) 'enabled': enabled!,
    if (id != null) 'id': id!,
    if (modified != null) 'modified': modified!,
    if (name != null) 'name': name!,
    if (skipWizard != null) 'skip_wizard': skipWizard!,
    if (status != null) 'status': status!,
    if (supportSubaddress != null) 'support_subaddress': supportSubaddress!,
    if (tag != null) 'tag': tag!,
  };

  Settings2 copyWith({
    String? created,
    bool? enabled,
    String? id,
    String? modified,
    String? name,
    bool? skipWizard,
    String? status,
    bool? supportSubaddress,
    String? tag,
    Map<String, Object?>? extra,
  }) => Settings2(
    created: created ?? this.created,
    enabled: enabled ?? this.enabled,
    id: id ?? this.id,
    modified: modified ?? this.modified,
    name: name ?? this.name,
    skipWizard: skipWizard ?? this.skipWizard,
    status: status ?? this.status,
    supportSubaddress: supportSubaddress ?? this.supportSubaddress,
    tag: tag ?? this.tag,
    extra: extra ?? this.extra,
  );
}

/// A single query with or without parameters
class SingleQuery {
  const SingleQuery({
    this.params,
    this.sql,
    this.extra = const <String, Object?>{},
  });

  factory SingleQuery.fromJson(Map<String, Object?> json) => SingleQuery(
    params: asPrimitiveList<String>(json['params'], asString),
    sql: asString(json['sql']),
    extra: extraOf(json, _knownKeys),
  );

  final List<String>? params;

  /// Your SQL query. Supports multiple statements, joined by semicolons, which
  /// will be executed as a batch.
  final String? sql;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'params', 'sql'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (params != null) 'params': params!,
    if (sql != null) 'sql': sql!,
  };

  SingleQuery copyWith({
    List<String>? params,
    String? sql,
    Map<String, Object?>? extra,
  }) => SingleQuery(
    params: params ?? this.params,
    sql: sql ?? this.sql,
    extra: extra ?? this.extra,
  );
}

/// Configs for the project source control.
class Source {
  const Source({
    this.config,
    this.type_,
    this.extra = const <String, Object?>{},
  });

  factory Source.fromJson(Map<String, Object?> json) => Source(
    config: asModel(json['config'], SourceConfig.fromJson),
    type_: asString(json['type']),
    extra: extraOf(json, _knownKeys),
  );

  final SourceConfig? config;

  /// The source control management provider. Allowed values: `github`, `gitlab`.
  final String? type_;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'config', 'type'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (config != null) 'config': config!.toJson(),
    if (type_ != null) 'type': type_!,
  };

  Source copyWith({
    SourceConfig? config,
    String? type_,
    Map<String, Object?>? extra,
  }) => Source(
    config: config ?? this.config,
    type_: type_ ?? this.type_,
    extra: extra ?? this.extra,
  );
}

class SourceConfig {
  const SourceConfig({
    this.deploymentsEnabled,
    this.owner,
    this.ownerId,
    this.pathExcludes,
    this.pathIncludes,
    this.prCommentsEnabled,
    this.previewBranchExcludes,
    this.previewBranchIncludes,
    this.previewDeploymentSetting,
    this.productionBranch,
    this.productionDeploymentsEnabled,
    this.repoId,
    this.repoName,
    this.extra = const <String, Object?>{},
  });

  factory SourceConfig.fromJson(Map<String, Object?> json) => SourceConfig(
    deploymentsEnabled: asBool(json['deployments_enabled']),
    owner: asString(json['owner']),
    ownerId: asString(json['owner_id']),
    pathExcludes: asPrimitiveList<String>(json['path_excludes'], asString),
    pathIncludes: asPrimitiveList<String>(json['path_includes'], asString),
    prCommentsEnabled: asBool(json['pr_comments_enabled']),
    previewBranchExcludes: asPrimitiveList<String>(
      json['preview_branch_excludes'],
      asString,
    ),
    previewBranchIncludes: asPrimitiveList<String>(
      json['preview_branch_includes'],
      asString,
    ),
    previewDeploymentSetting: asString(json['preview_deployment_setting']),
    productionBranch: asString(json['production_branch']),
    productionDeploymentsEnabled: asBool(
      json['production_deployments_enabled'],
    ),
    repoId: asString(json['repo_id']),
    repoName: asString(json['repo_name']),
    extra: extraOf(json, _knownKeys),
  );

  /// Whether to enable automatic deployments when pushing to the source
  /// repository. When disabled, no deployments (production or preview) will be
  /// triggered automatically.
  final bool? deploymentsEnabled;

  /// The owner of the repository.
  final String? owner;

  /// The owner ID of the repository.
  final String? ownerId;

  /// A list of paths that should be excluded from triggering a preview
  /// deployment. Wildcard syntax (`*`) is supported.
  final List<String>? pathExcludes;

  /// A list of paths that should be watched to trigger a preview deployment.
  /// Wildcard syntax (`*`) is supported.
  final List<String>? pathIncludes;

  /// Whether to enable PR comments.
  final bool? prCommentsEnabled;

  /// A list of branches that should not trigger a preview deployment. Wildcard
  /// syntax (`*`) is supported. Must be used with `preview_deployment_setting`
  /// set to `custom`.
  final List<String>? previewBranchExcludes;

  /// A list of branches that should trigger a preview deployment. Wildcard syntax
  /// (`*`) is supported. Must be used with `preview_deployment_setting` set to
  /// `custom`.
  final List<String>? previewBranchIncludes;

  /// Controls whether commits to preview branches trigger a preview deployment.
  /// Allowed values: `all`, `none`, `custom`.
  final String? previewDeploymentSetting;

  /// The production branch of the repository.
  final String? productionBranch;

  /// Whether to trigger a production deployment on commits to the production
  /// branch.
  final bool? productionDeploymentsEnabled;

  /// The ID of the repository.
  final String? repoId;

  /// The name of the repository.
  final String? repoName;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'deployments_enabled',
    'owner',
    'owner_id',
    'path_excludes',
    'path_includes',
    'pr_comments_enabled',
    'preview_branch_excludes',
    'preview_branch_includes',
    'preview_deployment_setting',
    'production_branch',
    'production_deployments_enabled',
    'repo_id',
    'repo_name',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (deploymentsEnabled != null) 'deployments_enabled': deploymentsEnabled!,
    if (owner != null) 'owner': owner!,
    if (ownerId != null) 'owner_id': ownerId!,
    if (pathExcludes != null) 'path_excludes': pathExcludes!,
    if (pathIncludes != null) 'path_includes': pathIncludes!,
    if (prCommentsEnabled != null) 'pr_comments_enabled': prCommentsEnabled!,
    if (previewBranchExcludes != null)
      'preview_branch_excludes': previewBranchExcludes!,
    if (previewBranchIncludes != null)
      'preview_branch_includes': previewBranchIncludes!,
    if (previewDeploymentSetting != null)
      'preview_deployment_setting': previewDeploymentSetting!,
    if (productionBranch != null) 'production_branch': productionBranch!,
    if (productionDeploymentsEnabled != null)
      'production_deployments_enabled': productionDeploymentsEnabled!,
    if (repoId != null) 'repo_id': repoId!,
    if (repoName != null) 'repo_name': repoName!,
  };

  SourceConfig copyWith({
    bool? deploymentsEnabled,
    String? owner,
    String? ownerId,
    List<String>? pathExcludes,
    List<String>? pathIncludes,
    bool? prCommentsEnabled,
    List<String>? previewBranchExcludes,
    List<String>? previewBranchIncludes,
    String? previewDeploymentSetting,
    String? productionBranch,
    bool? productionDeploymentsEnabled,
    String? repoId,
    String? repoName,
    Map<String, Object?>? extra,
  }) => SourceConfig(
    deploymentsEnabled: deploymentsEnabled ?? this.deploymentsEnabled,
    owner: owner ?? this.owner,
    ownerId: ownerId ?? this.ownerId,
    pathExcludes: pathExcludes ?? this.pathExcludes,
    pathIncludes: pathIncludes ?? this.pathIncludes,
    prCommentsEnabled: prCommentsEnabled ?? this.prCommentsEnabled,
    previewBranchExcludes: previewBranchExcludes ?? this.previewBranchExcludes,
    previewBranchIncludes: previewBranchIncludes ?? this.previewBranchIncludes,
    previewDeploymentSetting:
        previewDeploymentSetting ?? this.previewDeploymentSetting,
    productionBranch: productionBranch ?? this.productionBranch,
    productionDeploymentsEnabled:
        productionDeploymentsEnabled ?? this.productionDeploymentsEnabled,
    repoId: repoId ?? this.repoId,
    repoName: repoName ?? this.repoName,
    extra: extra ?? this.extra,
  );
}

/// Sets the SSH actions the policy allows. Omit this field to allow shell, exec
/// and SFTP. Actions you leave out of the object default to false. Set at least
/// one to true. An update that omits this field resets the policy to shell,
/// exec and SFTP.
class SshCapabilities {
  const SshCapabilities({
    this.exec,
    this.localPortForwarding,
    this.sftp,
    this.shell,
    this.extra = const <String, Object?>{},
  });

  factory SshCapabilities.fromJson(Map<String, Object?> json) =>
      SshCapabilities(
        exec: asBool(json['exec']),
        localPortForwarding: asBool(json['local_port_forwarding']),
        sftp: asBool(json['sftp']),
        shell: asBool(json['shell']),
        extra: extraOf(json, _knownKeys),
      );

  /// Allows remote command execution, including rsync and legacy scp.
  final bool? exec;

  /// Allows local and dynamic port forwarding (`ssh -L` and `ssh -D`). The target
  /// opens the forwarded connections, subject to its sshd settings.
  final bool? localPortForwarding;

  /// Allows SFTP. On OpenSSH 9.0 and later, scp uses SFTP unless you pass `-O`.
  final bool? sftp;

  /// Allows an interactive shell.
  final bool? shell;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'exec',
    'local_port_forwarding',
    'sftp',
    'shell',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (exec != null) 'exec': exec!,
    if (localPortForwarding != null)
      'local_port_forwarding': localPortForwarding!,
    if (sftp != null) 'sftp': sftp!,
    if (shell != null) 'shell': shell!,
  };

  SshCapabilities copyWith({
    bool? exec,
    bool? localPortForwarding,
    bool? sftp,
    bool? shell,
    Map<String, Object?>? extra,
  }) => SshCapabilities(
    exec: exec ?? this.exec,
    localPortForwarding: localPortForwarding ?? this.localPortForwarding,
    sftp: sftp ?? this.sftp,
    shell: shell ?? this.shell,
    extra: extra ?? this.extra,
  );
}

/// SSL properties for the custom hostname.
class Ssl {
  const Ssl({
    this.bundleMethod,
    this.certificateAuthority,
    this.customCsrId,
    this.dcvDelegationRecords,
    this.expiresOn,
    this.hosts,
    this.id,
    this.issuer,
    this.method,
    this.serialNumber,
    this.settings,
    this.signature,
    this.status,
    this.type_,
    this.uploadedOn,
    this.validationErrors,
    this.validationRecords,
    this.wildcard,
    this.extra = const <String, Object?>{},
  });

  factory Ssl.fromJson(Map<String, Object?> json) => Ssl(
    bundleMethod: asString(json['bundle_method']),
    certificateAuthority: asString(json['certificate_authority']),
    customCsrId: asString(json['custom_csr_id']),
    dcvDelegationRecords: asModelList(
      json['dcv_delegation_records'],
      ValidationRecord.fromJson,
    ),
    expiresOn: asString(json['expires_on']),
    hosts: asPrimitiveList<String>(json['hosts'], asString),
    id: asString(json['id']),
    issuer: asString(json['issuer']),
    method: asString(json['method']),
    serialNumber: asString(json['serial_number']),
    settings: asModel(json['settings'], Sslsettings.fromJson),
    signature: asString(json['signature']),
    status: asString(json['status']),
    type_: asString(json['type']),
    uploadedOn: asString(json['uploaded_on']),
    validationErrors: asModelList(
      json['validation_errors'],
      SslValidationErrorsItem.fromJson,
    ),
    validationRecords: asModelList(
      json['validation_records'],
      ValidationRecord.fromJson,
    ),
    wildcard: asBool(json['wildcard']),
    extra: extraOf(json, _knownKeys),
  );

  /// A ubiquitous bundle has the highest probability of being verified
  /// everywhere, even by clients using outdated or unusual trust stores. An
  /// optimal bundle uses the shortest chain and newest intermediates. And the
  /// force bundle verifies the chain, but does not otherwise modify it. Allowed
  /// values: `ubiquitous`, `optimal`, `force`.
  final String? bundleMethod;

  /// The Certificate Authority that will issue the certificate. Allowed values:
  /// `digicert`, `google`, `lets_encrypt`, `ssl_com`.
  final String? certificateAuthority;

  /// The identifier for the Custom CSR that was used.
  final String? customCsrId;

  /// DCV Delegation records for domain validation.
  final List<ValidationRecord>? dcvDelegationRecords;

  /// The time the custom certificate expires on.
  final String? expiresOn;

  /// A list of Hostnames on a custom uploaded certificate.
  final List<String>? hosts;

  /// Custom hostname SSL identifier tag.
  final String? id;

  /// The issuer on a custom uploaded certificate.
  final String? issuer;

  /// Domain control validation (DCV) method used for this hostname. Allowed
  /// values: `http`, `txt`, `email`.
  final String? method;

  /// The serial number on a custom uploaded certificate.
  final String? serialNumber;

  /// SSL specific settings.
  final Sslsettings? settings;

  /// The signature on a custom uploaded certificate.
  final String? signature;

  /// Status of the hostname's SSL certificates. Allowed values: `initializing`,
  /// `pending_validation`, `deleted`, `pending_issuance`, `pending_deployment`,
  /// `pending_deletion`, `pending_expiration`, `expired`, `active`,
  /// `initializing_timed_out`, `validation_timed_out`, `issuance_timed_out`,
  /// `deployment_timed_out`, `deletion_timed_out`, `pending_cleanup`,
  /// `staging_deployment`, `staging_active`, `deactivating`, `inactive`,
  /// `backup_issued`, `holding_deployment`.
  final String? status;

  /// Level of validation to be used for this hostname. Domain validation (dv)
  /// must be used. Allowed values: `dv`.
  final String? type_;

  /// The time the custom certificate was uploaded.
  final String? uploadedOn;

  /// Domain validation errors that have been received by the certificate
  /// authority (CA).
  final List<SslValidationErrorsItem>? validationErrors;
  final List<ValidationRecord>? validationRecords;

  /// Indicates whether the certificate covers a wildcard.
  final bool? wildcard;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'bundle_method',
    'certificate_authority',
    'custom_csr_id',
    'dcv_delegation_records',
    'expires_on',
    'hosts',
    'id',
    'issuer',
    'method',
    'serial_number',
    'settings',
    'signature',
    'status',
    'type',
    'uploaded_on',
    'validation_errors',
    'validation_records',
    'wildcard',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (bundleMethod != null) 'bundle_method': bundleMethod!,
    if (certificateAuthority != null)
      'certificate_authority': certificateAuthority!,
    if (customCsrId != null) 'custom_csr_id': customCsrId!,
    if (dcvDelegationRecords != null)
      'dcv_delegation_records': dcvDelegationRecords!
          .map((e) => e.toJson())
          .toList(),
    if (expiresOn != null) 'expires_on': expiresOn!,
    if (hosts != null) 'hosts': hosts!,
    if (id != null) 'id': id!,
    if (issuer != null) 'issuer': issuer!,
    if (method != null) 'method': method!,
    if (serialNumber != null) 'serial_number': serialNumber!,
    if (settings != null) 'settings': settings!.toJson(),
    if (signature != null) 'signature': signature!,
    if (status != null) 'status': status!,
    if (type_ != null) 'type': type_!,
    if (uploadedOn != null) 'uploaded_on': uploadedOn!,
    if (validationErrors != null)
      'validation_errors': validationErrors!.map((e) => e.toJson()).toList(),
    if (validationRecords != null)
      'validation_records': validationRecords!.map((e) => e.toJson()).toList(),
    if (wildcard != null) 'wildcard': wildcard!,
  };

  Ssl copyWith({
    String? bundleMethod,
    String? certificateAuthority,
    String? customCsrId,
    List<ValidationRecord>? dcvDelegationRecords,
    String? expiresOn,
    List<String>? hosts,
    String? id,
    String? issuer,
    String? method,
    String? serialNumber,
    Sslsettings? settings,
    String? signature,
    String? status,
    String? type_,
    String? uploadedOn,
    List<SslValidationErrorsItem>? validationErrors,
    List<ValidationRecord>? validationRecords,
    bool? wildcard,
    Map<String, Object?>? extra,
  }) => Ssl(
    bundleMethod: bundleMethod ?? this.bundleMethod,
    certificateAuthority: certificateAuthority ?? this.certificateAuthority,
    customCsrId: customCsrId ?? this.customCsrId,
    dcvDelegationRecords: dcvDelegationRecords ?? this.dcvDelegationRecords,
    expiresOn: expiresOn ?? this.expiresOn,
    hosts: hosts ?? this.hosts,
    id: id ?? this.id,
    issuer: issuer ?? this.issuer,
    method: method ?? this.method,
    serialNumber: serialNumber ?? this.serialNumber,
    settings: settings ?? this.settings,
    signature: signature ?? this.signature,
    status: status ?? this.status,
    type_: type_ ?? this.type_,
    uploadedOn: uploadedOn ?? this.uploadedOn,
    validationErrors: validationErrors ?? this.validationErrors,
    validationRecords: validationRecords ?? this.validationRecords,
    wildcard: wildcard ?? this.wildcard,
    extra: extra ?? this.extra,
  );
}

class SslValidationErrorsItem {
  const SslValidationErrorsItem({
    this.message,
    this.extra = const <String, Object?>{},
  });

  factory SslValidationErrorsItem.fromJson(Map<String, Object?> json) =>
      SslValidationErrorsItem(
        message: asString(json['message']),
        extra: extraOf(json, _knownKeys),
      );

  /// A domain validation error.
  final String? message;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'message'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (message != null) 'message': message!,
  };

  SslValidationErrorsItem copyWith({
    String? message,
    Map<String, Object?>? extra,
  }) => SslValidationErrorsItem(
    message: message ?? this.message,
    extra: extra ?? this.extra,
  );
}

/// SSL specific settings.
class Sslsettings {
  const Sslsettings({
    this.ciphers,
    this.earlyHints,
    this.http2,
    this.minTlsVersion,
    this.tls13,
    this.extra = const <String, Object?>{},
  });

  factory Sslsettings.fromJson(Map<String, Object?> json) => Sslsettings(
    ciphers: asPrimitiveList<String>(json['ciphers'], asString),
    earlyHints: asString(json['early_hints']),
    http2: asString(json['http2']),
    minTlsVersion: asString(json['min_tls_version']),
    tls13: asString(json['tls_1_3']),
    extra: extraOf(json, _knownKeys),
  );

  /// An allowlist of ciphers for TLS termination. These ciphers must be in the
  /// BoringSSL format.
  final List<String>? ciphers;

  /// Whether or not Early Hints is enabled. Allowed values: `on`, `off`.
  final String? earlyHints;

  /// Whether or not HTTP2 is enabled. Allowed values: `on`, `off`.
  final String? http2;

  /// The minimum TLS version supported. Allowed values: `1.0`, `1.1`, `1.2`,
  /// `1.3`.
  final String? minTlsVersion;

  /// Whether or not TLS 1.3 is enabled. Allowed values: `on`, `off`.
  final String? tls13;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'ciphers',
    'early_hints',
    'http2',
    'min_tls_version',
    'tls_1_3',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (ciphers != null) 'ciphers': ciphers!,
    if (earlyHints != null) 'early_hints': earlyHints!,
    if (http2 != null) 'http2': http2!,
    if (minTlsVersion != null) 'min_tls_version': minTlsVersion!,
    if (tls13 != null) 'tls_1_3': tls13!,
  };

  Sslsettings copyWith({
    List<String>? ciphers,
    String? earlyHints,
    String? http2,
    String? minTlsVersion,
    String? tls13,
    Map<String, Object?>? extra,
  }) => Sslsettings(
    ciphers: ciphers ?? this.ciphers,
    earlyHints: earlyHints ?? this.earlyHints,
    http2: http2 ?? this.http2,
    minTlsVersion: minTlsVersion ?? this.minTlsVersion,
    tls13: tls13 ?? this.tls13,
    extra: extra ?? this.extra,
  );
}

/// The status of the deployment.
class Stage {
  const Stage({
    this.endedOn,
    this.name,
    this.startedOn,
    this.status,
    this.extra = const <String, Object?>{},
  });

  factory Stage.fromJson(Map<String, Object?> json) => Stage(
    endedOn: asString(json['ended_on']),
    name: asString(json['name']),
    startedOn: asString(json['started_on']),
    status: asString(json['status']),
    extra: extraOf(json, _knownKeys),
  );

  /// When the stage ended.
  final String? endedOn;

  /// The current build stage. Allowed values: `queued`, `initialize`,
  /// `clone_repo`, `build`, `deploy`.
  final String? name;

  /// When the stage started.
  final String? startedOn;

  /// State of the current stage. Allowed values: `success`, `idle`, `active`,
  /// `failure`, `canceled`, `skipped`.
  final String? status;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'ended_on',
    'name',
    'started_on',
    'status',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (endedOn != null) 'ended_on': endedOn!,
    if (name != null) 'name': name!,
    if (startedOn != null) 'started_on': startedOn!,
    if (status != null) 'status': status!,
  };

  Stage copyWith({
    String? endedOn,
    String? name,
    String? startedOn,
    String? status,
    Map<String, Object?>? extra,
  }) => Stage(
    endedOn: endedOn ?? this.endedOn,
    name: name ?? this.name,
    startedOn: startedOn ?? this.startedOn,
    status: status ?? this.status,
    extra: extra ?? this.extra,
  );
}

/// A reference to a script that will consume logs from the attached Worker.
class TailConsumersScript {
  const TailConsumersScript({
    this.environment,
    this.namespace,
    this.service,
    this.extra = const <String, Object?>{},
  });

  factory TailConsumersScript.fromJson(Map<String, Object?> json) =>
      TailConsumersScript(
        environment: asString(json['environment']),
        namespace: asString(json['namespace']),
        service: asString(json['service']),
        extra: extraOf(json, _knownKeys),
      );

  /// Optional environment if the Worker utilizes one.
  final String? environment;

  /// Optional dispatch namespace the script belongs to.
  final String? namespace;

  /// Name of Worker that is to be the consumer.
  final String? service;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'environment', 'namespace', 'service'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (environment != null) 'environment': environment!,
    if (namespace != null) 'namespace': namespace!,
    if (service != null) 'service': service!,
  };

  TailConsumersScript copyWith({
    String? environment,
    String? namespace,
    String? service,
    Map<String, Object?>? extra,
  }) => TailConsumersScript(
    environment: environment ?? this.environment,
    namespace: namespace ?? this.namespace,
    service: service ?? this.service,
    extra: extra ?? this.extra,
  );
}

/// A request condition target.
class Target {
  const Target({
    this.constraint,
    this.target,
    this.extra = const <String, Object?>{},
  });

  factory Target.fromJson(Map<String, Object?> json) => Target(
    constraint: asModel(json['constraint'], TargetConstraint.fromJson),
    target: asString(json['target']),
    extra: extraOf(json, _knownKeys),
  );

  /// The constraint of a target.
  final TargetConstraint? constraint;

  /// A target based on the URL of the request. Allowed values: `url`.
  final String? target;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'constraint', 'target'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (constraint != null) 'constraint': constraint!.toJson(),
    if (target != null) 'target': target!,
  };

  Target copyWith({
    TargetConstraint? constraint,
    String? target,
    Map<String, Object?>? extra,
  }) => Target(
    constraint: constraint ?? this.constraint,
    target: target ?? this.target,
    extra: extra ?? this.extra,
  );
}

/// The constraint of a target.
class TargetConstraint {
  const TargetConstraint({
    this.operator_,
    this.value,
    this.extra = const <String, Object?>{},
  });

  factory TargetConstraint.fromJson(Map<String, Object?> json) =>
      TargetConstraint(
        operator_: asString(json['operator']),
        value: asString(json['value']),
        extra: extraOf(json, _knownKeys),
      );

  /// The matches operator can use asterisks and pipes as wildcard and 'or'
  /// operators. Allowed values: `matches`, `contains`, `equals`, `not_equal`,
  /// `not_contain`.
  final String? operator_;

  /// The URL pattern to match against the current request. The pattern may
  /// contain up to four asterisks ('*') as placeholders.
  final String? value;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'operator', 'value'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (operator_ != null) 'operator': operator_!,
    if (value != null) 'value': value!,
  };

  TargetConstraint copyWith({
    String? operator_,
    String? value,
    Map<String, Object?>? extra,
  }) => TargetConstraint(
    operator_: operator_ ?? this.operator_,
    value: value ?? this.value,
    extra: extra ?? this.extra,
  );
}

class TargetCriteriaSelfHostedApp {
  const TargetCriteriaSelfHostedApp({
    this.exclude,
    this.include,
    this.port,
    this.require,
    this.targetAttributes,
    this.protocol,
    this.extra = const <String, Object?>{},
  });

  factory TargetCriteriaSelfHostedApp.fromJson(Map<String, Object?> json) =>
      TargetCriteriaSelfHostedApp(
        exclude: asModel(
          json['exclude'],
          TargetCriteriaSelfHostedAppExclude.fromJson,
        ),
        include: asModel(
          json['include'],
          TargetCriteriaSelfHostedAppInclude.fromJson,
        ),
        port: asInt(json['port']),
        require: asModel(
          json['require'],
          TargetCriteriaSelfHostedAppRequire.fromJson,
        ),
        targetAttributes: asMap(json['target_attributes']),
        protocol: asString(json['protocol']),
        extra: extraOf(json, _knownKeys),
      );

  /// Target is excluded when any selector in this rule matches.
  final TargetCriteriaSelfHostedAppExclude? exclude;

  /// Target matches when any selector in this rule matches.
  final TargetCriteriaSelfHostedAppInclude? include;
  final int? port;

  /// Target matches only when every selector in this rule matches.
  final TargetCriteriaSelfHostedAppRequire? require;
  final Map<String, Object?>? targetAttributes;
  final String? protocol;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'exclude',
    'include',
    'port',
    'require',
    'target_attributes',
    'protocol',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (exclude != null) 'exclude': exclude!.toJson(),
    if (include != null) 'include': include!.toJson(),
    if (port != null) 'port': port!,
    if (require != null) 'require': require!.toJson(),
    if (targetAttributes != null) 'target_attributes': targetAttributes!,
    if (protocol != null) 'protocol': protocol!,
  };

  TargetCriteriaSelfHostedApp copyWith({
    TargetCriteriaSelfHostedAppExclude? exclude,
    TargetCriteriaSelfHostedAppInclude? include,
    int? port,
    TargetCriteriaSelfHostedAppRequire? require,
    Map<String, Object?>? targetAttributes,
    String? protocol,
    Map<String, Object?>? extra,
  }) => TargetCriteriaSelfHostedApp(
    exclude: exclude ?? this.exclude,
    include: include ?? this.include,
    port: port ?? this.port,
    require: require ?? this.require,
    targetAttributes: targetAttributes ?? this.targetAttributes,
    protocol: protocol ?? this.protocol,
    extra: extra ?? this.extra,
  );
}

/// Target is excluded when any selector in this rule matches.
class TargetCriteriaSelfHostedAppExclude {
  const TargetCriteriaSelfHostedAppExclude({
    this.tags,
    this.targetAttributes,
    this.extra = const <String, Object?>{},
  });

  factory TargetCriteriaSelfHostedAppExclude.fromJson(
    Map<String, Object?> json,
  ) => TargetCriteriaSelfHostedAppExclude(
    tags: asMap(json['tags']),
    targetAttributes: asModel(
      json['target_attributes'],
      TargetCriteriaSelfHostedAppExcludeTargetAttributes.fromJson,
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// Map of target tag keys to values. Values within a key are OR'd.
  final Map<String, Object?>? tags;
  final TargetCriteriaSelfHostedAppExcludeTargetAttributes? targetAttributes;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'tags', 'target_attributes'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (tags != null) 'tags': tags!,
    if (targetAttributes != null)
      'target_attributes': targetAttributes!.toJson(),
  };

  TargetCriteriaSelfHostedAppExclude copyWith({
    Map<String, Object?>? tags,
    TargetCriteriaSelfHostedAppExcludeTargetAttributes? targetAttributes,
    Map<String, Object?>? extra,
  }) => TargetCriteriaSelfHostedAppExclude(
    tags: tags ?? this.tags,
    targetAttributes: targetAttributes ?? this.targetAttributes,
    extra: extra ?? this.extra,
  );
}

class TargetCriteriaSelfHostedAppExcludeTargetAttributes {
  const TargetCriteriaSelfHostedAppExcludeTargetAttributes({
    this.hostname,
    this.extra = const <String, Object?>{},
  });

  factory TargetCriteriaSelfHostedAppExcludeTargetAttributes.fromJson(
    Map<String, Object?> json,
  ) => TargetCriteriaSelfHostedAppExcludeTargetAttributes(
    hostname: asPrimitiveList<String>(json['hostname'], asString),
    extra: extraOf(json, _knownKeys),
  );

  final List<String>? hostname;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'hostname'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (hostname != null) 'hostname': hostname!,
  };

  TargetCriteriaSelfHostedAppExcludeTargetAttributes copyWith({
    List<String>? hostname,
    Map<String, Object?>? extra,
  }) => TargetCriteriaSelfHostedAppExcludeTargetAttributes(
    hostname: hostname ?? this.hostname,
    extra: extra ?? this.extra,
  );
}

/// Target matches when any selector in this rule matches.
class TargetCriteriaSelfHostedAppInclude {
  const TargetCriteriaSelfHostedAppInclude({
    this.tags,
    this.targetAttributes,
    this.extra = const <String, Object?>{},
  });

  factory TargetCriteriaSelfHostedAppInclude.fromJson(
    Map<String, Object?> json,
  ) => TargetCriteriaSelfHostedAppInclude(
    tags: asMap(json['tags']),
    targetAttributes: asModel(
      json['target_attributes'],
      TargetCriteriaSelfHostedAppIncludeTargetAttributes.fromJson,
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// Map of target tag keys to values. Values within a key are OR'd.
  final Map<String, Object?>? tags;
  final TargetCriteriaSelfHostedAppIncludeTargetAttributes? targetAttributes;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'tags', 'target_attributes'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (tags != null) 'tags': tags!,
    if (targetAttributes != null)
      'target_attributes': targetAttributes!.toJson(),
  };

  TargetCriteriaSelfHostedAppInclude copyWith({
    Map<String, Object?>? tags,
    TargetCriteriaSelfHostedAppIncludeTargetAttributes? targetAttributes,
    Map<String, Object?>? extra,
  }) => TargetCriteriaSelfHostedAppInclude(
    tags: tags ?? this.tags,
    targetAttributes: targetAttributes ?? this.targetAttributes,
    extra: extra ?? this.extra,
  );
}

class TargetCriteriaSelfHostedAppIncludeTargetAttributes {
  const TargetCriteriaSelfHostedAppIncludeTargetAttributes({
    this.hostname,
    this.extra = const <String, Object?>{},
  });

  factory TargetCriteriaSelfHostedAppIncludeTargetAttributes.fromJson(
    Map<String, Object?> json,
  ) => TargetCriteriaSelfHostedAppIncludeTargetAttributes(
    hostname: asPrimitiveList<String>(json['hostname'], asString),
    extra: extraOf(json, _knownKeys),
  );

  final List<String>? hostname;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'hostname'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (hostname != null) 'hostname': hostname!,
  };

  TargetCriteriaSelfHostedAppIncludeTargetAttributes copyWith({
    List<String>? hostname,
    Map<String, Object?>? extra,
  }) => TargetCriteriaSelfHostedAppIncludeTargetAttributes(
    hostname: hostname ?? this.hostname,
    extra: extra ?? this.extra,
  );
}

/// Target matches only when every selector in this rule matches.
class TargetCriteriaSelfHostedAppRequire {
  const TargetCriteriaSelfHostedAppRequire({
    this.tags,
    this.targetAttributes,
    this.extra = const <String, Object?>{},
  });

  factory TargetCriteriaSelfHostedAppRequire.fromJson(
    Map<String, Object?> json,
  ) => TargetCriteriaSelfHostedAppRequire(
    tags: asMap(json['tags']),
    targetAttributes: asModel(
      json['target_attributes'],
      TargetCriteriaSelfHostedAppRequireTargetAttributes.fromJson,
    ),
    extra: extraOf(json, _knownKeys),
  );

  /// Map of target tag keys to values. Values within a key are OR'd.
  final Map<String, Object?>? tags;
  final TargetCriteriaSelfHostedAppRequireTargetAttributes? targetAttributes;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'tags', 'target_attributes'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (tags != null) 'tags': tags!,
    if (targetAttributes != null)
      'target_attributes': targetAttributes!.toJson(),
  };

  TargetCriteriaSelfHostedAppRequire copyWith({
    Map<String, Object?>? tags,
    TargetCriteriaSelfHostedAppRequireTargetAttributes? targetAttributes,
    Map<String, Object?>? extra,
  }) => TargetCriteriaSelfHostedAppRequire(
    tags: tags ?? this.tags,
    targetAttributes: targetAttributes ?? this.targetAttributes,
    extra: extra ?? this.extra,
  );
}

class TargetCriteriaSelfHostedAppRequireTargetAttributes {
  const TargetCriteriaSelfHostedAppRequireTargetAttributes({
    this.hostname,
    this.extra = const <String, Object?>{},
  });

  factory TargetCriteriaSelfHostedAppRequireTargetAttributes.fromJson(
    Map<String, Object?> json,
  ) => TargetCriteriaSelfHostedAppRequireTargetAttributes(
    hostname: asPrimitiveList<String>(json['hostname'], asString),
    extra: extraOf(json, _knownKeys),
  );

  final List<String>? hostname;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'hostname'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (hostname != null) 'hostname': hostname!,
  };

  TargetCriteriaSelfHostedAppRequireTargetAttributes copyWith({
    List<String>? hostname,
    Map<String, Object?>? extra,
  }) => TargetCriteriaSelfHostedAppRequireTargetAttributes(
    hostname: hostname ?? this.hostname,
    extra: extra ?? this.extra,
  );
}

/// Matches requests by location. Set any combination of `pops`, `countries`,
/// and `regions` (at least one is required); a request matches when its value
/// appears in any populated list (e.g. `regions: ["WNAM"]` with `countries:
/// ["US"]` matches a request in either WNAM or the US).
class TopologyMatch {
  const TopologyMatch({
    this.countries,
    this.pops,
    this.regions,
    this.extra = const <String, Object?>{},
  });

  factory TopologyMatch.fromJson(Map<String, Object?> json) => TopologyMatch(
    countries: asPrimitiveList<String>(json['countries'], asString),
    pops: asPrimitiveList<String>(json['pops'], asString),
    regions: asPrimitiveList<String>(json['regions'], asString),
    extra: extraOf(json, _knownKeys),
  );

  /// A list of ISO 3166-1 alpha-2 country codes. Matches when the request's
  /// country is in this list.
  final List<String>? countries;

  /// A list of Cloudflare PoP codes. Matches when the request's PoP is in this
  /// list.
  final List<String>? pops;

  /// A list of Cloudflare region codes (e.g. `WNAM`, `ENAM`, `WEU`). Matches when
  /// the request's region is in this list.
  final List<String>? regions;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'countries', 'pops', 'regions'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (countries != null) 'countries': countries!,
    if (pops != null) 'pops': pops!,
    if (regions != null) 'regions': regions!,
  };

  TopologyMatch copyWith({
    List<String>? countries,
    List<String>? pops,
    List<String>? regions,
    Map<String, Object?>? extra,
  }) => TopologyMatch(
    countries: countries ?? this.countries,
    pops: pops ?? this.pops,
    regions: regions ?? this.regions,
    extra: extra ?? this.extra,
  );
}

/// A client (typically cloudflared) that maintains connections to a Cloudflare
/// data center.
class TunnelClient {
  const TunnelClient({
    this.arch,
    this.configVersion,
    this.conns,
    this.features,
    this.id,
    this.runAt,
    this.version,
    this.extra = const <String, Object?>{},
  });

  factory TunnelClient.fromJson(Map<String, Object?> json) => TunnelClient(
    arch: asString(json['arch']),
    configVersion: asInt(json['config_version']),
    conns: asModelList(json['conns'], SchemasConnection.fromJson),
    features: asPrimitiveList<String>(json['features'], asString),
    id: asString(json['id']),
    runAt: asString(json['run_at']),
    version: asString(json['version']),
    extra: extraOf(json, _knownKeys),
  );

  /// The cloudflared OS architecture used to establish this connection.
  final String? arch;

  /// The version of the remote tunnel configuration. Used internally to sync
  /// cloudflared with the Zero Trust dashboard.
  final int? configVersion;

  /// The Cloudflare Tunnel connections between your origin and Cloudflare's edge.
  final List<SchemasConnection>? conns;

  /// Features enabled for the Cloudflare Tunnel.
  final List<String>? features;

  /// UUID of the Cloudflare Tunnel connection.
  final String? id;

  /// Timestamp of when the tunnel connection was started.
  final String? runAt;

  /// The cloudflared version used to establish this connection.
  final String? version;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'arch',
    'config_version',
    'conns',
    'features',
    'id',
    'run_at',
    'version',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (arch != null) 'arch': arch!,
    if (configVersion != null) 'config_version': configVersion!,
    if (conns != null) 'conns': conns!.map((e) => e.toJson()).toList(),
    if (features != null) 'features': features!,
    if (id != null) 'id': id!,
    if (runAt != null) 'run_at': runAt!,
    if (version != null) 'version': version!,
  };

  TunnelClient copyWith({
    String? arch,
    int? configVersion,
    List<SchemasConnection>? conns,
    List<String>? features,
    String? id,
    String? runAt,
    String? version,
    Map<String, Object?>? extra,
  }) => TunnelClient(
    arch: arch ?? this.arch,
    configVersion: configVersion ?? this.configVersion,
    conns: conns ?? this.conns,
    features: features ?? this.features,
    id: id ?? this.id,
    runAt: runAt ?? this.runAt,
    version: version ?? this.version,
    extra: extra ?? this.extra,
  );
}

class Universal {
  const Universal({this.enabled, this.extra = const <String, Object?>{}});

  factory Universal.fromJson(Map<String, Object?> json) => Universal(
    enabled: asBool(json['enabled']),
    extra: extraOf(json, _knownKeys),
  );

  /// Disabling Universal SSL removes any currently active Universal SSL
  /// certificates for your zone from the edge and prevents any future Universal
  /// SSL certificates from being ordered. If there are no advanced certificates
  /// or custom certificates uploaded for the domain, visitors will be unable to
  /// access the domain over HTTPS. By disabling Universal SSL, you understand
  /// that the following Cloudflare settings and preferences will result in
  /// visitors being unable to visit your domain unless you have uploaded a custom
  /// certificate or purchased an advanced certificate. * HSTS * Always Use HTTPS
  /// * Opportunistic Encryption * Onion Routing * Any Page Rules redirecting
  /// traffic to HTTPS Similarly, any HTTP redirect to HTTPS at the origin while
  /// the Cloudflare proxy is enabled will result in users being unable to visit
  /// your site without a valid certificate at Cloudflare's edge. If you do not
  /// have a valid custom or advanced certificate at Cloudflare's edge and are
  /// unsure if any of the above Cloudflare settings are enabled, or if any HTTP
  /// redirects exist at your origin, we advise leaving Universal SSL enabled for
  /// your domain.
  final bool? enabled;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'enabled'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
  };

  Universal copyWith({bool? enabled, Map<String, Object?>? extra}) =>
      Universal(enabled: enabled ?? this.enabled, extra: extra ?? this.extra);
}

class UpdateZoneEntrypointRulesetBody {
  const UpdateZoneEntrypointRulesetBody({
    this.description,
    this.id,
    this.lastUpdated,
    this.name,
    this.version,
    this.rules,
    this.extra = const <String, Object?>{},
  });

  factory UpdateZoneEntrypointRulesetBody.fromJson(Map<String, Object?> json) =>
      UpdateZoneEntrypointRulesetBody(
        description: asString(json['description']),
        id: json['id'],
        lastUpdated: asString(json['last_updated']),
        name: asString(json['name']),
        version: json['version'],
        rules: asModelList(json['rules'], RequestRule.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// An informative description of the ruleset.
  final String? description;
  final Object? id;

  /// The timestamp of when the ruleset was last modified.
  final String? lastUpdated;

  /// The human-readable name of the ruleset.
  final String? name;
  final Object? version;

  /// The list of rules in the ruleset.
  final List<RequestRule>? rules;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'description',
    'id',
    'last_updated',
    'name',
    'version',
    'rules',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (description != null) 'description': description!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (name != null) 'name': name!,
    if (version != null) 'version': version!,
    if (rules != null) 'rules': rules!.map((e) => e.toJson()).toList(),
  };

  UpdateZoneEntrypointRulesetBody copyWith({
    String? description,
    Object? id,
    String? lastUpdated,
    String? name,
    Object? version,
    List<RequestRule>? rules,
    Map<String, Object?>? extra,
  }) => UpdateZoneEntrypointRulesetBody(
    description: description ?? this.description,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    name: name ?? this.name,
    version: version ?? this.version,
    rules: rules ?? this.rules,
    extra: extra ?? this.extra,
  );
}

class UpdateZoneEntrypointRulesetResult {
  const UpdateZoneEntrypointRulesetResult({
    this.description,
    this.id,
    this.lastUpdated,
    this.name,
    this.version,
    this.kind,
    this.phase,
    this.rules,
    this.extra = const <String, Object?>{},
  });

  factory UpdateZoneEntrypointRulesetResult.fromJson(
    Map<String, Object?> json,
  ) => UpdateZoneEntrypointRulesetResult(
    description: asString(json['description']),
    id: json['id'],
    lastUpdated: asString(json['last_updated']),
    name: asString(json['name']),
    version: json['version'],
    kind: asString(json['kind']),
    phase: asString(json['phase']),
    rules: asModelList(json['rules'], ResponseRule.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// An informative description of the ruleset.
  final String? description;
  final Object? id;

  /// The timestamp of when the ruleset was last modified.
  final String? lastUpdated;
  final String? name;
  final Object? version;

  /// The kind of the ruleset. Allowed values: `managed`, `custom`, `root`,
  /// `zone`.
  final String? kind;

  /// The phase of the ruleset. Allowed values: `ddos_l4`, `ddos_l7`,
  /// `http_config_settings`, `http_custom_errors`, `http_log_custom_fields`,
  /// `http_ratelimit`, `http_request_cache_settings`,
  /// `http_request_dynamic_redirect`, `http_request_firewall_custom`,
  /// `http_request_firewall_managed`, `http_request_late_transform`,
  /// `http_request_origin`, `http_request_redirect`, `http_request_sanitize`,
  /// `http_request_sbfm`, `http_request_transform`,
  /// `http_response_cache_settings`, `http_response_compression`,
  /// `http_response_firewall_custom`, `http_response_firewall_managed`,
  /// `http_response_headers_transform`, `magic_transit`,
  /// `magic_transit_ids_managed`, `magic_transit_managed`,
  /// `magic_transit_ratelimit`.
  final String? phase;

  /// The list of rules in the ruleset.
  final List<ResponseRule>? rules;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'description',
    'id',
    'last_updated',
    'name',
    'version',
    'kind',
    'phase',
    'rules',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (description != null) 'description': description!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (name != null) 'name': name!,
    if (version != null) 'version': version!,
    if (kind != null) 'kind': kind!,
    if (phase != null) 'phase': phase!,
    if (rules != null) 'rules': rules!.map((e) => e.toJson()).toList(),
  };

  UpdateZoneEntrypointRulesetResult copyWith({
    String? description,
    Object? id,
    String? lastUpdated,
    String? name,
    Object? version,
    String? kind,
    String? phase,
    List<ResponseRule>? rules,
    Map<String, Object?>? extra,
  }) => UpdateZoneEntrypointRulesetResult(
    description: description ?? this.description,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    name: name ?? this.name,
    version: version ?? this.version,
    kind: kind ?? this.kind,
    phase: phase ?? this.phase,
    rules: rules ?? this.rules,
    extra: extra ?? this.extra,
  );
}

class UpdateZoneRulesetRuleBody {
  const UpdateZoneRulesetRuleBody({
    this.action,
    this.actionParameters,
    this.categories,
    this.description,
    this.enabled,
    this.exposedCredentialCheck,
    this.expression,
    this.id,
    this.lastUpdated,
    this.logging,
    this.ratelimit,
    this.ref,
    this.version,
    this.position,
    this.extra = const <String, Object?>{},
  });

  factory UpdateZoneRulesetRuleBody.fromJson(Map<String, Object?> json) =>
      UpdateZoneRulesetRuleBody(
        action: asString(json['action']),
        actionParameters: asModel(
          json['action_parameters'],
          UpdateZoneRulesetRuleBodyActionParameters.fromJson,
        ),
        categories: asPrimitiveList<String>(json['categories'], asString),
        description: asString(json['description']),
        enabled: json['enabled'],
        exposedCredentialCheck: asModel(
          json['exposed_credential_check'],
          RuleExposedCredentialCheck.fromJson,
        ),
        expression: asString(json['expression']),
        id: asString(json['id']),
        lastUpdated: asString(json['last_updated']),
        logging: asModel(json['logging'], RuleLogging.fromJson),
        ratelimit: asModel(json['ratelimit'], RuleRatelimit.fromJson),
        ref: asString(json['ref']),
        version: asString(json['version']),
        position: asModel(
          json['position'],
          UpdateZoneRulesetRuleBodyPosition.fromJson,
        ),
        extra: extraOf(json, _knownKeys),
      );

  /// Allowed values: `transform_response_html`.
  final String? action;
  final UpdateZoneRulesetRuleBodyActionParameters? actionParameters;

  /// The categories of the rule.
  final List<String>? categories;
  final String? description;
  final Object? enabled;

  /// Configuration for exposed credential checking.
  final RuleExposedCredentialCheck? exposedCredentialCheck;

  /// The expression defining which traffic will match the rule.
  final String? expression;

  /// The unique ID of the rule.
  final String? id;

  /// The timestamp of when the rule was last modified.
  final String? lastUpdated;

  /// An object configuring the rule's logging behavior.
  final RuleLogging? logging;

  /// An object configuring the rule's rate limit behavior.
  final RuleRatelimit? ratelimit;

  /// The reference of the rule (the rule's ID by default).
  final String? ref;

  /// The version of the rule.
  final String? version;
  final UpdateZoneRulesetRuleBodyPosition? position;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'action',
    'action_parameters',
    'categories',
    'description',
    'enabled',
    'exposed_credential_check',
    'expression',
    'id',
    'last_updated',
    'logging',
    'ratelimit',
    'ref',
    'version',
    'position',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (action != null) 'action': action!,
    if (actionParameters != null)
      'action_parameters': actionParameters!.toJson(),
    if (categories != null) 'categories': categories!,
    if (description != null) 'description': description!,
    if (enabled != null) 'enabled': enabled!,
    if (exposedCredentialCheck != null)
      'exposed_credential_check': exposedCredentialCheck!.toJson(),
    if (expression != null) 'expression': expression!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (logging != null) 'logging': logging!.toJson(),
    if (ratelimit != null) 'ratelimit': ratelimit!.toJson(),
    if (ref != null) 'ref': ref!,
    if (version != null) 'version': version!,
    if (position != null) 'position': position!.toJson(),
  };

  UpdateZoneRulesetRuleBody copyWith({
    String? action,
    UpdateZoneRulesetRuleBodyActionParameters? actionParameters,
    List<String>? categories,
    String? description,
    Object? enabled,
    RuleExposedCredentialCheck? exposedCredentialCheck,
    String? expression,
    String? id,
    String? lastUpdated,
    RuleLogging? logging,
    RuleRatelimit? ratelimit,
    String? ref,
    String? version,
    UpdateZoneRulesetRuleBodyPosition? position,
    Map<String, Object?>? extra,
  }) => UpdateZoneRulesetRuleBody(
    action: action ?? this.action,
    actionParameters: actionParameters ?? this.actionParameters,
    categories: categories ?? this.categories,
    description: description ?? this.description,
    enabled: enabled ?? this.enabled,
    exposedCredentialCheck:
        exposedCredentialCheck ?? this.exposedCredentialCheck,
    expression: expression ?? this.expression,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    logging: logging ?? this.logging,
    ratelimit: ratelimit ?? this.ratelimit,
    ref: ref ?? this.ref,
    version: version ?? this.version,
    position: position ?? this.position,
    extra: extra ?? this.extra,
  );
}

class UpdateZoneRulesetRuleBodyActionParameters {
  const UpdateZoneRulesetRuleBodyActionParameters({
    this.linkMaze,
    this.extra = const <String, Object?>{},
  });

  factory UpdateZoneRulesetRuleBodyActionParameters.fromJson(
    Map<String, Object?> json,
  ) => UpdateZoneRulesetRuleBodyActionParameters(
    linkMaze: asMap(json['link_maze']),
    extra: extraOf(json, _knownKeys),
  );

  /// Enables the link maze transformation on the response.
  final Map<String, Object?>? linkMaze;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'link_maze'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (linkMaze != null) 'link_maze': linkMaze!,
  };

  UpdateZoneRulesetRuleBodyActionParameters copyWith({
    Map<String, Object?>? linkMaze,
    Map<String, Object?>? extra,
  }) => UpdateZoneRulesetRuleBodyActionParameters(
    linkMaze: linkMaze ?? this.linkMaze,
    extra: extra ?? this.extra,
  );
}

class UpdateZoneRulesetRuleBodyPosition {
  const UpdateZoneRulesetRuleBodyPosition({
    this.before,
    this.after,
    this.index,
    this.extra = const <String, Object?>{},
  });

  factory UpdateZoneRulesetRuleBodyPosition.fromJson(
    Map<String, Object?> json,
  ) => UpdateZoneRulesetRuleBodyPosition(
    before: asString(json['before']),
    after: asString(json['after']),
    index: asInt(json['index']),
    extra: extraOf(json, _knownKeys),
  );

  /// The ID of another rule to place the rule before. An empty value causes the
  /// rule to be placed at the top.
  final String? before;

  /// The ID of another rule to place the rule after. An empty value causes the
  /// rule to be placed at the bottom.
  final String? after;

  /// An index at which to place the rule, where index 1 is the first rule.
  final int? index;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'before', 'after', 'index'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (before != null) 'before': before!,
    if (after != null) 'after': after!,
    if (index != null) 'index': index!,
  };

  UpdateZoneRulesetRuleBodyPosition copyWith({
    String? before,
    String? after,
    int? index,
    Map<String, Object?>? extra,
  }) => UpdateZoneRulesetRuleBodyPosition(
    before: before ?? this.before,
    after: after ?? this.after,
    index: index ?? this.index,
    extra: extra ?? this.extra,
  );
}

class UpdateZoneRulesetRuleResult {
  const UpdateZoneRulesetRuleResult({
    this.description,
    this.id,
    this.lastUpdated,
    this.name,
    this.version,
    this.kind,
    this.phase,
    this.rules,
    this.extra = const <String, Object?>{},
  });

  factory UpdateZoneRulesetRuleResult.fromJson(Map<String, Object?> json) =>
      UpdateZoneRulesetRuleResult(
        description: asString(json['description']),
        id: json['id'],
        lastUpdated: asString(json['last_updated']),
        name: asString(json['name']),
        version: json['version'],
        kind: asString(json['kind']),
        phase: asString(json['phase']),
        rules: asModelList(json['rules'], ResponseRule.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// An informative description of the ruleset.
  final String? description;
  final Object? id;

  /// The timestamp of when the ruleset was last modified.
  final String? lastUpdated;
  final String? name;
  final Object? version;

  /// The kind of the ruleset. Allowed values: `managed`, `custom`, `root`,
  /// `zone`.
  final String? kind;

  /// The phase of the ruleset. Allowed values: `ddos_l4`, `ddos_l7`,
  /// `http_config_settings`, `http_custom_errors`, `http_log_custom_fields`,
  /// `http_ratelimit`, `http_request_cache_settings`,
  /// `http_request_dynamic_redirect`, `http_request_firewall_custom`,
  /// `http_request_firewall_managed`, `http_request_late_transform`,
  /// `http_request_origin`, `http_request_redirect`, `http_request_sanitize`,
  /// `http_request_sbfm`, `http_request_transform`,
  /// `http_response_cache_settings`, `http_response_compression`,
  /// `http_response_firewall_custom`, `http_response_firewall_managed`,
  /// `http_response_headers_transform`, `magic_transit`,
  /// `magic_transit_ids_managed`, `magic_transit_managed`,
  /// `magic_transit_ratelimit`.
  final String? phase;

  /// The list of rules in the ruleset.
  final List<ResponseRule>? rules;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'description',
    'id',
    'last_updated',
    'name',
    'version',
    'kind',
    'phase',
    'rules',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (description != null) 'description': description!,
    if (id != null) 'id': id!,
    if (lastUpdated != null) 'last_updated': lastUpdated!,
    if (name != null) 'name': name!,
    if (version != null) 'version': version!,
    if (kind != null) 'kind': kind!,
    if (phase != null) 'phase': phase!,
    if (rules != null) 'rules': rules!.map((e) => e.toJson()).toList(),
  };

  UpdateZoneRulesetRuleResult copyWith({
    String? description,
    Object? id,
    String? lastUpdated,
    String? name,
    Object? version,
    String? kind,
    String? phase,
    List<ResponseRule>? rules,
    Map<String, Object?>? extra,
  }) => UpdateZoneRulesetRuleResult(
    description: description ?? this.description,
    id: id ?? this.id,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    name: name ?? this.name,
    version: version ?? this.version,
    kind: kind ?? this.kind,
    phase: phase ?? this.phase,
    rules: rules ?? this.rules,
    extra: extra ?? this.extra,
  );
}

class UserApiTokensVerifyTokenResult {
  const UserApiTokensVerifyTokenResult({
    this.expiresOn,
    this.id,
    this.notBefore,
    this.status,
    this.extra = const <String, Object?>{},
  });

  factory UserApiTokensVerifyTokenResult.fromJson(Map<String, Object?> json) =>
      UserApiTokensVerifyTokenResult(
        expiresOn: asString(json['expires_on']),
        id: asString(json['id']),
        notBefore: asString(json['not_before']),
        status: asString(json['status']),
        extra: extraOf(json, _knownKeys),
      );

  /// The expiration time on or after which the JWT MUST NOT be accepted for
  /// processing.
  final String? expiresOn;

  /// Token identifier tag.
  final String? id;

  /// The time before which the token MUST NOT be accepted for processing.
  final String? notBefore;

  /// Status of the token. Allowed values: `active`, `disabled`, `expired`.
  final String? status;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'expires_on',
    'id',
    'not_before',
    'status',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (expiresOn != null) 'expires_on': expiresOn!,
    if (id != null) 'id': id!,
    if (notBefore != null) 'not_before': notBefore!,
    if (status != null) 'status': status!,
  };

  UserApiTokensVerifyTokenResult copyWith({
    String? expiresOn,
    String? id,
    String? notBefore,
    String? status,
    Map<String, Object?>? extra,
  }) => UserApiTokensVerifyTokenResult(
    expiresOn: expiresOn ?? this.expiresOn,
    id: id ?? this.id,
    notBefore: notBefore ?? this.notBefore,
    status: status ?? this.status,
    extra: extra ?? this.extra,
  );
}

class UserUserDetailsResult {
  const UserUserDetailsResult({
    this.betas,
    this.country,
    this.email,
    this.firstName,
    this.hasBusinessZones,
    this.hasEnterpriseZones,
    this.hasProZones,
    this.id,
    this.lastName,
    this.organizations,
    this.suspended,
    this.telephone,
    this.twoFactorAuthenticationEnabled,
    this.twoFactorAuthenticationLocked,
    this.zipcode,
    this.extra = const <String, Object?>{},
  });

  factory UserUserDetailsResult.fromJson(Map<String, Object?> json) =>
      UserUserDetailsResult(
        betas: asPrimitiveList<String>(json['betas'], asString),
        country: asString(json['country']),
        email: asString(json['email']),
        firstName: asString(json['first_name']),
        hasBusinessZones: asBool(json['has_business_zones']),
        hasEnterpriseZones: asBool(json['has_enterprise_zones']),
        hasProZones: asBool(json['has_pro_zones']),
        id: asString(json['id']),
        lastName: asString(json['last_name']),
        organizations: asModelList(
          json['organizations'],
          Organization.fromJson,
        ),
        suspended: asBool(json['suspended']),
        telephone: asString(json['telephone']),
        twoFactorAuthenticationEnabled: asBool(
          json['two_factor_authentication_enabled'],
        ),
        twoFactorAuthenticationLocked: asBool(
          json['two_factor_authentication_locked'],
        ),
        zipcode: asString(json['zipcode']),
        extra: extraOf(json, _knownKeys),
      );

  /// Lists the betas that the user is participating in.
  final List<String>? betas;

  /// The country in which the user lives.
  final String? country;

  /// Current email address of the user.
  final String? email;

  /// User's first name
  final String? firstName;

  /// Indicates whether user has any business zones
  final bool? hasBusinessZones;

  /// Indicates whether user has any enterprise zones
  final bool? hasEnterpriseZones;

  /// Indicates whether user has any pro zones
  final bool? hasProZones;

  /// Identifier of the user.
  final String? id;

  /// User's last name
  final String? lastName;
  final List<Organization>? organizations;

  /// Indicates whether user has been suspended
  final bool? suspended;

  /// User's telephone number
  final String? telephone;

  /// Indicates whether two-factor authentication is enabled for the user account.
  /// Does not apply to API authentication.
  final bool? twoFactorAuthenticationEnabled;

  /// Indicates whether two-factor authentication is required by one of the
  /// accounts that the user is a member of.
  final bool? twoFactorAuthenticationLocked;

  /// The zipcode or postal code where the user lives.
  final String? zipcode;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'betas',
    'country',
    'email',
    'first_name',
    'has_business_zones',
    'has_enterprise_zones',
    'has_pro_zones',
    'id',
    'last_name',
    'organizations',
    'suspended',
    'telephone',
    'two_factor_authentication_enabled',
    'two_factor_authentication_locked',
    'zipcode',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (betas != null) 'betas': betas!,
    if (country != null) 'country': country!,
    if (email != null) 'email': email!,
    if (firstName != null) 'first_name': firstName!,
    if (hasBusinessZones != null) 'has_business_zones': hasBusinessZones!,
    if (hasEnterpriseZones != null) 'has_enterprise_zones': hasEnterpriseZones!,
    if (hasProZones != null) 'has_pro_zones': hasProZones!,
    if (id != null) 'id': id!,
    if (lastName != null) 'last_name': lastName!,
    if (organizations != null)
      'organizations': organizations!.map((e) => e.toJson()).toList(),
    if (suspended != null) 'suspended': suspended!,
    if (telephone != null) 'telephone': telephone!,
    if (twoFactorAuthenticationEnabled != null)
      'two_factor_authentication_enabled': twoFactorAuthenticationEnabled!,
    if (twoFactorAuthenticationLocked != null)
      'two_factor_authentication_locked': twoFactorAuthenticationLocked!,
    if (zipcode != null) 'zipcode': zipcode!,
  };

  UserUserDetailsResult copyWith({
    List<String>? betas,
    String? country,
    String? email,
    String? firstName,
    bool? hasBusinessZones,
    bool? hasEnterpriseZones,
    bool? hasProZones,
    String? id,
    String? lastName,
    List<Organization>? organizations,
    bool? suspended,
    String? telephone,
    bool? twoFactorAuthenticationEnabled,
    bool? twoFactorAuthenticationLocked,
    String? zipcode,
    Map<String, Object?>? extra,
  }) => UserUserDetailsResult(
    betas: betas ?? this.betas,
    country: country ?? this.country,
    email: email ?? this.email,
    firstName: firstName ?? this.firstName,
    hasBusinessZones: hasBusinessZones ?? this.hasBusinessZones,
    hasEnterpriseZones: hasEnterpriseZones ?? this.hasEnterpriseZones,
    hasProZones: hasProZones ?? this.hasProZones,
    id: id ?? this.id,
    lastName: lastName ?? this.lastName,
    organizations: organizations ?? this.organizations,
    suspended: suspended ?? this.suspended,
    telephone: telephone ?? this.telephone,
    twoFactorAuthenticationEnabled:
        twoFactorAuthenticationEnabled ?? this.twoFactorAuthenticationEnabled,
    twoFactorAuthenticationLocked:
        twoFactorAuthenticationLocked ?? this.twoFactorAuthenticationLocked,
    zipcode: zipcode ?? this.zipcode,
    extra: extra ?? this.extra,
  );
}

/// Certificate's required validation record.
class ValidationRecord {
  const ValidationRecord({
    this.cname,
    this.cnameTarget,
    this.emails,
    this.httpBody,
    this.httpUrl,
    this.status,
    this.txtName,
    this.txtValue,
    this.extra = const <String, Object?>{},
  });

  factory ValidationRecord.fromJson(Map<String, Object?> json) =>
      ValidationRecord(
        cname: asString(json['cname']),
        cnameTarget: asString(json['cname_target']),
        emails: asPrimitiveList<String>(json['emails'], asString),
        httpBody: asString(json['http_body']),
        httpUrl: asString(json['http_url']),
        status: asString(json['status']),
        txtName: asString(json['txt_name']),
        txtValue: asString(json['txt_value']),
        extra: extraOf(json, _knownKeys),
      );

  /// The CNAME record hostname for DCV delegation.
  final String? cname;

  /// The CNAME record target value for DCV delegation.
  final String? cnameTarget;

  /// The set of email addresses that the certificate authority (CA) will use to
  /// complete domain validation.
  final List<String>? emails;

  /// The content that the certificate authority (CA) will expect to find at the
  /// http_url during the domain validation.
  final String? httpBody;

  /// The url that will be checked during domain validation.
  final String? httpUrl;

  /// Status of the validation record.
  final String? status;

  /// The hostname that the certificate authority (CA) will check for a TXT record
  /// during domain validation .
  final String? txtName;

  /// The TXT record that the certificate authority (CA) will check during domain
  /// validation.
  final String? txtValue;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'cname',
    'cname_target',
    'emails',
    'http_body',
    'http_url',
    'status',
    'txt_name',
    'txt_value',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (cname != null) 'cname': cname!,
    if (cnameTarget != null) 'cname_target': cnameTarget!,
    if (emails != null) 'emails': emails!,
    if (httpBody != null) 'http_body': httpBody!,
    if (httpUrl != null) 'http_url': httpUrl!,
    if (status != null) 'status': status!,
    if (txtName != null) 'txt_name': txtName!,
    if (txtValue != null) 'txt_value': txtValue!,
  };

  ValidationRecord copyWith({
    String? cname,
    String? cnameTarget,
    List<String>? emails,
    String? httpBody,
    String? httpUrl,
    String? status,
    String? txtName,
    String? txtValue,
    Map<String, Object?>? extra,
  }) => ValidationRecord(
    cname: cname ?? this.cname,
    cnameTarget: cnameTarget ?? this.cnameTarget,
    emails: emails ?? this.emails,
    httpBody: httpBody ?? this.httpBody,
    httpUrl: httpUrl ?? this.httpUrl,
    status: status ?? this.status,
    txtName: txtName ?? this.txtName,
    txtValue: txtValue ?? this.txtValue,
    extra: extra ?? this.extra,
  );
}

class Waitingroom {
  const Waitingroom({
    this.additionalRoutes,
    this.cookieAttributes,
    this.cookieSuffix,
    this.createdOn,
    this.customPageHtml,
    this.defaultTemplateLanguage,
    this.description,
    this.disableSessionRenewal,
    this.enabledOriginCommands,
    this.host,
    this.id,
    this.jsonResponseEnabled,
    this.modifiedOn,
    this.name,
    this.newUsersPerMinute,
    this.nextEventPrequeueStartTime,
    this.nextEventStartTime,
    this.path,
    this.queueAll,
    this.queueingMethod,
    this.queueingStatusCode,
    this.sessionDuration,
    this.suspended,
    this.totalActiveUsers,
    this.turnstileAction,
    this.turnstileMode,
    this.extra = const <String, Object?>{},
  });

  factory Waitingroom.fromJson(Map<String, Object?> json) => Waitingroom(
    additionalRoutes: asModelList(
      json['additional_routes'],
      WaitingroomAdditionalRoutesItem.fromJson,
    ),
    cookieAttributes: asModel(
      json['cookie_attributes'],
      CookieAttributes.fromJson,
    ),
    cookieSuffix: asString(json['cookie_suffix']),
    createdOn: asString(json['created_on']),
    customPageHtml: asString(json['custom_page_html']),
    defaultTemplateLanguage: asString(json['default_template_language']),
    description: asString(json['description']),
    disableSessionRenewal: asBool(json['disable_session_renewal']),
    enabledOriginCommands: asPrimitiveList<String>(
      json['enabled_origin_commands'],
      asString,
    ),
    host: asString(json['host']),
    id: asString(json['id']),
    jsonResponseEnabled: asBool(json['json_response_enabled']),
    modifiedOn: asString(json['modified_on']),
    name: asString(json['name']),
    newUsersPerMinute: asInt(json['new_users_per_minute']),
    nextEventPrequeueStartTime: asString(
      json['next_event_prequeue_start_time'],
    ),
    nextEventStartTime: asString(json['next_event_start_time']),
    path: asString(json['path']),
    queueAll: asBool(json['queue_all']),
    queueingMethod: asString(json['queueing_method']),
    queueingStatusCode: asInt(json['queueing_status_code']),
    sessionDuration: asInt(json['session_duration']),
    suspended: asBool(json['suspended']),
    totalActiveUsers: asInt(json['total_active_users']),
    turnstileAction: asString(json['turnstile_action']),
    turnstileMode: asString(json['turnstile_mode']),
    extra: extraOf(json, _knownKeys),
  );

  /// Only available for the Waiting Room Advanced subscription. Additional
  /// hostname and path combinations to which this waiting room will be applied.
  /// There is an implied wildcard at the end of the path. The hostname and path
  /// combination must be unique to this and all other waiting rooms.
  final List<WaitingroomAdditionalRoutesItem>? additionalRoutes;

  /// Configures cookie attributes for the waiting room cookie. This encrypted
  /// cookie stores a user's status in the waiting room, such as queue position.
  final CookieAttributes? cookieAttributes;

  /// Appends a '_' + a custom suffix to the end of Cloudflare Waiting Room's
  /// cookie name(__cf_waitingroom). If `cookie_suffix` is "abcd", the cookie name
  /// will be `__cf_waitingroom_abcd`. This field is required if using
  /// `additional_routes`.
  final String? cookieSuffix;
  final String? createdOn;

  /// Only available for the Waiting Room Advanced subscription. This is a
  /// template html file that will be rendered at the edge. If no custom_page_html
  /// is provided, the default waiting room will be used. The template is based on
  /// mustache ( https://mustache.github.io/ ). There are several variables that
  /// are evaluated by the Cloudflare edge: 1. {{`waitTimeKnown`}} Acts like a
  /// boolean value that indicates the behavior to take when wait time is not
  /// available, for instance when queue_all is **true**. 2.
  /// {{`waitTimeFormatted`}} Estimated wait time for the user. For example, five
  /// minutes. Alternatively, you can use: 3. {{`waitTime`}} Number of minutes of
  /// estimated wait for a user. 4. {{`waitTimeHours`}} Number of hours of
  /// estimated wait for a user (`Math.floor(waitTime/60)`). 5.
  /// {{`waitTimeHourMinutes`}} Number of minutes above the `waitTimeHours` value
  /// (`waitTime%60`). 6. {{`queueIsFull`}} Changes to **true** when no more
  /// people can be added to the queue. To view the full list of variables, look
  /// at the `cfWaitingRoom` object described under the `json_response_enabled`
  /// property in other Waiting Room API calls.
  final String? customPageHtml;

  /// The language of the default page template. If no default_template_language
  /// is provided, then `en-US` (English) will be used. Allowed values: `en-US`,
  /// `es-ES`, `de-DE`, `fr-FR`, `it-IT`, `ja-JP`, `ko-KR`, `pt-BR`, `zh-CN`,
  /// `zh-TW`, `nl-NL`, `pl-PL`, `id-ID`, `tr-TR`, `ar-EG`, `ru-RU`, `fa-IR`,
  /// `bg-BG`, `hr-HR`, `cs-CZ`, `da-DK`, `fi-FI`, `lt-LT`, `lv-LV`, `ms-MY`,
  /// `nb-NO`, `ro-RO`, `el-GR`, `he-IL`, `hi-IN`, `hu-HU`, `sr-BA`, `sk-SK`,
  /// `sl-SI`, `sv-SE`, `tl-PH`, `th-TH`, `uk-UA`, `vi-VN`.
  final String? defaultTemplateLanguage;

  /// A note that you can use to add more details about the waiting room.
  final String? description;

  /// Only available for the Waiting Room Advanced subscription. Disables
  /// automatic renewal of session cookies. If `true`, an accepted user will have
  /// session_duration minutes to browse the site. After that, they will have to
  /// go through the waiting room again. If `false`, a user's session cookie will
  /// be automatically renewed on every request.
  final bool? disableSessionRenewal;

  /// A list of enabled origin commands.
  final List<String>? enabledOriginCommands;

  /// The host name to which the waiting room will be applied (no wildcards).
  /// Please do not include the scheme (http:// or https://). The host and path
  /// combination must be unique.
  final String? host;
  final String? id;

  /// Only available for the Waiting Room Advanced subscription. If `true`,
  /// requests to the waiting room with the header `Accept: application/json` will
  /// receive a JSON response object with information on the user's status in the
  /// waiting room as opposed to the configured static HTML page. This JSON
  /// response object has one property `cfWaitingRoom` which is an object
  /// containing the following fields: 1. `inWaitingRoom`: Boolean indicating if
  /// the user is in the waiting room (always **true**). 2. `waitTimeKnown`:
  /// Boolean indicating if the current estimated wait times are accurate. If
  /// **false**, they are not available. 3. `waitTime`: Valid only when
  /// `waitTimeKnown` is **true**. Integer indicating the current estimated time
  /// in minutes the user will wait in the waiting room. When `queueingMethod` is
  /// **random**, this is set to `waitTime50Percentile`. 4.
  /// `waitTime25Percentile`: Valid only when `queueingMethod` is **random** and
  /// `waitTimeKnown` is **true**. Integer indicating the current estimated
  /// maximum wait time for the 25% of users that gain entry the fastest (25th
  /// percentile). 5. `waitTime50Percentile`: Valid only when `queueingMethod` is
  /// **random** and `waitTimeKnown` is **true**. Integer indicating the current
  /// estimated maximum wait time for the 50% of users that gain entry the fastest
  /// (50th percentile). In other words, half of the queued users are expected to
  /// let into the origin website before `waitTime50Percentile` and half are
  /// expected to be let in after it. 6. `waitTime75Percentile`: Valid only when
  /// `queueingMethod` is **random** and `waitTimeKnown` is **true**. Integer
  /// indicating the current estimated maximum wait time for the 75% of users that
  /// gain entry the fastest (75th percentile). 7. `waitTimeFormatted`: String
  /// displaying the `waitTime` formatted in English for users. If `waitTimeKnown`
  /// is **false**, `waitTimeFormatted` will display **unavailable**. 8.
  /// `queueIsFull`: Boolean indicating if the waiting room's queue is currently
  /// full and not accepting new users at the moment. 9. `queueAll`: Boolean
  /// indicating if all users will be queued in the waiting room and no one will
  /// be let into the origin website. 10. `lastUpdated`: String displaying the
  /// timestamp as an ISO 8601 string of the user's last attempt to leave the
  /// waiting room and be let into the origin website. The user is able to make
  /// another attempt after `refreshIntervalSeconds` past this time. If the user
  /// makes a request too soon, it will be ignored and `lastUpdated` will not
  /// change. 11. `refreshIntervalSeconds`: Integer indicating the number of
  /// seconds after `lastUpdated` until the user is able to make another attempt
  /// to leave the waiting room and be let into the origin website. When the
  /// `queueingMethod` is `reject`, there is no specified refresh time —\_it will
  /// always be **zero**. 12. `queueingMethod`: The queueing method currently used
  /// by the waiting room. It is either **fifo**, **random**, **passthrough**, or
  /// **reject**. 13. `isFIFOQueue`: Boolean indicating if the waiting room uses a
  /// FIFO (First-In-First-Out) queue. 14. `isRandomQueue`: Boolean indicating if
  /// the waiting room uses a Random queue where users gain access randomly. 15.
  /// `isPassthroughQueue`: Boolean indicating if the waiting room uses a
  /// passthrough queue. Keep in mind that when passthrough is enabled, this JSON
  /// response will only exist when `queueAll` is **true** or `isEventPrequeueing`
  /// is **true** because in all other cases requests will go directly to the
  /// origin. 16. `isRejectQueue`: Boolean indicating if the waiting room uses a
  /// reject queue. 17. `isEventActive`: Boolean indicating if an event is
  /// currently occurring. Events are able to change a waiting room's behavior
  /// during a specified period of time. For additional information, look at the
  /// event properties `prequeue_start_time`, `event_start_time`, and
  /// `event_end_time` in the documentation for creating waiting room events.
  /// Events are considered active between these start and end times, as well as
  /// during the prequeueing period if it exists. 18. `isEventPrequeueing`: Valid
  /// only when `isEventActive` is **true**. Boolean indicating if an event is
  /// currently prequeueing users before it starts. 19. `timeUntilEventStart`:
  /// Valid only when `isEventPrequeueing` is **true**. Integer indicating the
  /// number of minutes until the event starts. 20.
  /// `timeUntilEventStartFormatted`: String displaying the `timeUntilEventStart`
  /// formatted in English for users. If `isEventPrequeueing` is **false**,
  /// `timeUntilEventStartFormatted` will display **unavailable**. 21.
  /// `timeUntilEventEnd`: Valid only when `isEventActive` is **true**. Integer
  /// indicating the number of minutes until the event ends. 22.
  /// `timeUntilEventEndFormatted`: String displaying the `timeUntilEventEnd`
  /// formatted in English for users. If `isEventActive` is **false**,
  /// `timeUntilEventEndFormatted` will display **unavailable**. 23.
  /// `shuffleAtEventStart`: Valid only when `isEventActive` is **true**. Boolean
  /// indicating if the users in the prequeue are shuffled randomly when the event
  /// starts. 24. `turnstile`: Empty when turnstile isn't enabled. String
  /// displaying an html tag to display the Turnstile widget. Please add the
  /// `{{{turnstile}}}` tag to the `custom_html` template to ensure the Turnstile
  /// widget appears. 25. `infiniteQueue`: Boolean indicating whether the response
  /// is for a user in the infinite queue. An example cURL to a waiting room could
  /// be: curl -X GET "https://example.com/waitingroom" \ -H "Accept:
  /// application/json" If `json_response_enabled` is **true** and the request
  /// hits the waiting room, an example JSON response when `queueingMethod` is
  /// **fifo** and no event is active could be: { "cfWaitingRoom": {
  /// "inWaitingRoom": true, "waitTimeKnown": true, "waitTime": 10,
  /// "waitTime25Percentile": 0, "waitTime50Percentile": 0,
  /// "waitTime75Percentile": 0, "waitTimeFormatted": "10 minutes", "queueIsFull":
  /// false, "queueAll": false, "lastUpdated": "2020-08-03T23:46:00.000Z",
  /// "refreshIntervalSeconds": 20, "queueingMethod": "fifo", "isFIFOQueue": true,
  /// "isRandomQueue": false, "isPassthroughQueue": false, "isRejectQueue": false,
  /// "isEventActive": false, "isEventPrequeueing": false, "timeUntilEventStart":
  /// 0, "timeUntilEventStartFormatted": "unavailable", "timeUntilEventEnd": 0,
  /// "timeUntilEventEndFormatted": "unavailable", "shuffleAtEventStart": false }
  /// } If `json_response_enabled` is **true** and the request hits the waiting
  /// room, an example JSON response when `queueingMethod` is **random** and an
  /// event is active could be: { "cfWaitingRoom": { "inWaitingRoom": true,
  /// "waitTimeKnown": true, "waitTime": 10, "waitTime25Percentile": 5,
  /// "waitTime50Percentile": 10, "waitTime75Percentile": 15, "waitTimeFormatted":
  /// "5 minutes to 15 minutes", "queueIsFull": false, "queueAll": false,
  /// "lastUpdated": "2020-08-03T23:46:00.000Z", "refreshIntervalSeconds": 20,
  /// "queueingMethod": "random", "isFIFOQueue": false, "isRandomQueue": true,
  /// "isPassthroughQueue": false, "isRejectQueue": false, "isEventActive": true,
  /// "isEventPrequeueing": false, "timeUntilEventStart": 0,
  /// "timeUntilEventStartFormatted": "unavailable", "timeUntilEventEnd": 15,
  /// "timeUntilEventEndFormatted": "15 minutes", "shuffleAtEventStart": true } }
  final bool? jsonResponseEnabled;
  final String? modifiedOn;

  /// A unique name to identify the waiting room. Only alphanumeric characters,
  /// hyphens and underscores are allowed.
  final String? name;

  /// Sets the number of new users that will be let into the route every minute.
  /// This value is used as baseline for the number of users that are let in per
  /// minute. So it is possible that there is a little more or little less traffic
  /// coming to the route based on the traffic patterns at that time around the
  /// world.
  final int? newUsersPerMinute;

  /// An ISO 8601 timestamp that marks when the next event will begin queueing.
  final String? nextEventPrequeueStartTime;

  /// An ISO 8601 timestamp that marks when the next event will start.
  final String? nextEventStartTime;

  /// Sets the path within the host to enable the waiting room on. The waiting
  /// room will be enabled for all subpaths as well. If there are two waiting
  /// rooms on the same subpath, the waiting room for the most specific path will
  /// be chosen. Wildcards and query parameters are not supported.
  final String? path;

  /// If queue_all is `true`, all the traffic that is coming to a route will be
  /// sent to the waiting room. No new traffic can get to the route once this
  /// field is set and estimated time will become unavailable.
  final bool? queueAll;

  /// Sets the queueing method used by the waiting room. Changing this parameter
  /// from the **default** queueing method is only available for the Waiting Room
  /// Advanced subscription. Regardless of the queueing method, if `queue_all` is
  /// enabled or an event is prequeueing, users in the waiting room will not be
  /// accepted to the origin. These users will always see a waiting room page that
  /// refreshes automatically. The valid queueing methods are: 1. `fifo`
  /// **(default)**: First-In-First-Out queue where customers gain access in the
  /// order they arrived. 2. `random`: Random queue where customers gain access
  /// randomly, regardless of arrival time. 3. `passthrough`: Users will pass
  /// directly through the waiting room and into the origin website. As a result,
  /// any configured limits will not be respected while this is enabled. This
  /// method can be used as an alternative to disabling a waiting room (with
  /// `suspended`) so that analytics are still reported. This can be used if you
  /// wish to allow all traffic normally, but want to restrict traffic during a
  /// waiting room event, or vice versa. 4. `reject`: Users will be immediately
  /// rejected from the waiting room. As a result, no users will reach the origin
  /// website while this is enabled. This can be used if you wish to reject all
  /// traffic while performing maintenance, block traffic during a specified
  /// period of time (an event), or block traffic while events are not occurring.
  /// Consider a waiting room used for vaccine distribution that only allows
  /// traffic during sign-up events, and otherwise blocks all traffic. For this
  /// case, the waiting room uses `reject`, and its events override this with
  /// `fifo`, `random`, or `passthrough`. When this queueing method is enabled and
  /// neither `queueAll` is enabled nor an event is prequeueing, the waiting room
  /// page **will not refresh automatically**. Allowed values: `fifo`, `random`,
  /// `passthrough`, `reject`.
  final String? queueingMethod;

  /// HTTP status code returned to a user while in the queue. Allowed values:
  /// `200`, `202`, `429`.
  final int? queueingStatusCode;

  /// Lifetime of a cookie (in minutes) set by Cloudflare for users who get access
  /// to the route. If a user is not seen by Cloudflare again in that time period,
  /// they will be treated as a new user that visits the route.
  final int? sessionDuration;

  /// Suspends or allows traffic going to the waiting room. If set to `true`, the
  /// traffic will not go to the waiting room.
  final bool? suspended;

  /// Sets the total number of active user sessions on the route at a point in
  /// time. A route is a combination of host and path on which a waiting room is
  /// available. This value is used as a baseline for the total number of active
  /// user sessions on the route. It is possible to have a situation where there
  /// are more or less active users sessions on the route based on the traffic
  /// patterns at that time around the world.
  final int? totalActiveUsers;

  /// Which action to take when a bot is detected using Turnstile. `log` will have
  /// no impact on queueing behavior, simply keeping track of how many bots are
  /// detected in Waiting Room Analytics. `infinite_queue` will send bots to a
  /// false queueing state, where they will never reach your origin.
  /// `infinite_queue` requires Advanced Waiting Room. Allowed values: `log`,
  /// `infinite_queue`.
  final String? turnstileAction;

  /// Which Turnstile widget type to use for detecting bot traffic. See [the
  /// Turnstile
  /// documentation](https://developers.cloudflare.com/turnstile/concepts/widget/#widget-types)
  /// for the definitions of these widget types. Set to `off` to disable the
  /// Turnstile integration entirely. Setting this to anything other than `off` or
  /// `invisible` requires Advanced Waiting Room. Allowed values: `off`,
  /// `invisible`, `visible_non_interactive`, `visible_managed`.
  final String? turnstileMode;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'additional_routes',
    'cookie_attributes',
    'cookie_suffix',
    'created_on',
    'custom_page_html',
    'default_template_language',
    'description',
    'disable_session_renewal',
    'enabled_origin_commands',
    'host',
    'id',
    'json_response_enabled',
    'modified_on',
    'name',
    'new_users_per_minute',
    'next_event_prequeue_start_time',
    'next_event_start_time',
    'path',
    'queue_all',
    'queueing_method',
    'queueing_status_code',
    'session_duration',
    'suspended',
    'total_active_users',
    'turnstile_action',
    'turnstile_mode',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (additionalRoutes != null)
      'additional_routes': additionalRoutes!.map((e) => e.toJson()).toList(),
    if (cookieAttributes != null)
      'cookie_attributes': cookieAttributes!.toJson(),
    if (cookieSuffix != null) 'cookie_suffix': cookieSuffix!,
    if (createdOn != null) 'created_on': createdOn!,
    if (customPageHtml != null) 'custom_page_html': customPageHtml!,
    if (defaultTemplateLanguage != null)
      'default_template_language': defaultTemplateLanguage!,
    if (description != null) 'description': description!,
    if (disableSessionRenewal != null)
      'disable_session_renewal': disableSessionRenewal!,
    if (enabledOriginCommands != null)
      'enabled_origin_commands': enabledOriginCommands!,
    if (host != null) 'host': host!,
    if (id != null) 'id': id!,
    if (jsonResponseEnabled != null)
      'json_response_enabled': jsonResponseEnabled!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (name != null) 'name': name!,
    if (newUsersPerMinute != null) 'new_users_per_minute': newUsersPerMinute!,
    if (nextEventPrequeueStartTime != null)
      'next_event_prequeue_start_time': nextEventPrequeueStartTime!,
    if (nextEventStartTime != null)
      'next_event_start_time': nextEventStartTime!,
    if (path != null) 'path': path!,
    if (queueAll != null) 'queue_all': queueAll!,
    if (queueingMethod != null) 'queueing_method': queueingMethod!,
    if (queueingStatusCode != null) 'queueing_status_code': queueingStatusCode!,
    if (sessionDuration != null) 'session_duration': sessionDuration!,
    if (suspended != null) 'suspended': suspended!,
    if (totalActiveUsers != null) 'total_active_users': totalActiveUsers!,
    if (turnstileAction != null) 'turnstile_action': turnstileAction!,
    if (turnstileMode != null) 'turnstile_mode': turnstileMode!,
  };

  Waitingroom copyWith({
    List<WaitingroomAdditionalRoutesItem>? additionalRoutes,
    CookieAttributes? cookieAttributes,
    String? cookieSuffix,
    String? createdOn,
    String? customPageHtml,
    String? defaultTemplateLanguage,
    String? description,
    bool? disableSessionRenewal,
    List<String>? enabledOriginCommands,
    String? host,
    String? id,
    bool? jsonResponseEnabled,
    String? modifiedOn,
    String? name,
    int? newUsersPerMinute,
    String? nextEventPrequeueStartTime,
    String? nextEventStartTime,
    String? path,
    bool? queueAll,
    String? queueingMethod,
    int? queueingStatusCode,
    int? sessionDuration,
    bool? suspended,
    int? totalActiveUsers,
    String? turnstileAction,
    String? turnstileMode,
    Map<String, Object?>? extra,
  }) => Waitingroom(
    additionalRoutes: additionalRoutes ?? this.additionalRoutes,
    cookieAttributes: cookieAttributes ?? this.cookieAttributes,
    cookieSuffix: cookieSuffix ?? this.cookieSuffix,
    createdOn: createdOn ?? this.createdOn,
    customPageHtml: customPageHtml ?? this.customPageHtml,
    defaultTemplateLanguage:
        defaultTemplateLanguage ?? this.defaultTemplateLanguage,
    description: description ?? this.description,
    disableSessionRenewal: disableSessionRenewal ?? this.disableSessionRenewal,
    enabledOriginCommands: enabledOriginCommands ?? this.enabledOriginCommands,
    host: host ?? this.host,
    id: id ?? this.id,
    jsonResponseEnabled: jsonResponseEnabled ?? this.jsonResponseEnabled,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    name: name ?? this.name,
    newUsersPerMinute: newUsersPerMinute ?? this.newUsersPerMinute,
    nextEventPrequeueStartTime:
        nextEventPrequeueStartTime ?? this.nextEventPrequeueStartTime,
    nextEventStartTime: nextEventStartTime ?? this.nextEventStartTime,
    path: path ?? this.path,
    queueAll: queueAll ?? this.queueAll,
    queueingMethod: queueingMethod ?? this.queueingMethod,
    queueingStatusCode: queueingStatusCode ?? this.queueingStatusCode,
    sessionDuration: sessionDuration ?? this.sessionDuration,
    suspended: suspended ?? this.suspended,
    totalActiveUsers: totalActiveUsers ?? this.totalActiveUsers,
    turnstileAction: turnstileAction ?? this.turnstileAction,
    turnstileMode: turnstileMode ?? this.turnstileMode,
    extra: extra ?? this.extra,
  );
}

class WaitingroomAdditionalRoutesItem {
  const WaitingroomAdditionalRoutesItem({
    this.host,
    this.path,
    this.extra = const <String, Object?>{},
  });

  factory WaitingroomAdditionalRoutesItem.fromJson(Map<String, Object?> json) =>
      WaitingroomAdditionalRoutesItem(
        host: asString(json['host']),
        path: asString(json['path']),
        extra: extraOf(json, _knownKeys),
      );

  /// The hostname to which this waiting room will be applied (no wildcards). The
  /// hostname must be the primary domain, subdomain, or custom hostname (if using
  /// SSL for SaaS) of this zone. Please do not include the scheme (http:// or
  /// https://).
  final String? host;

  /// Sets the path within the host to enable the waiting room on. The waiting
  /// room will be enabled for all subpaths as well. If there are two waiting
  /// rooms on the same subpath, the waiting room for the most specific path will
  /// be chosen. Wildcards and query parameters are not supported.
  final String? path;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'host', 'path'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (host != null) 'host': host!,
    if (path != null) 'path': path!,
  };

  WaitingroomAdditionalRoutesItem copyWith({
    String? host,
    String? path,
    Map<String, Object?>? extra,
  }) => WaitingroomAdditionalRoutesItem(
    host: host ?? this.host,
    path: path ?? this.path,
    extra: extra ?? this.extra,
  );
}

/// A Turnstile Widgets configuration as it appears in listings
class WidgetList {
  const WidgetList({
    this.botFightMode,
    this.clearanceLevel,
    this.createdOn,
    this.deployedVia,
    this.domains,
    this.ephemeralId,
    this.lastModifiedVia,
    this.mode,
    this.modifiedOn,
    this.name,
    this.offlabel,
    this.region,
    this.sitekey,
    this.extra = const <String, Object?>{},
  });

  factory WidgetList.fromJson(Map<String, Object?> json) => WidgetList(
    botFightMode: asBool(json['bot_fight_mode']),
    clearanceLevel: asString(json['clearance_level']),
    createdOn: asString(json['created_on']),
    deployedVia: asString(json['deployed_via']),
    domains: asPrimitiveList<String>(json['domains'], asString),
    ephemeralId: asBool(json['ephemeral_id']),
    lastModifiedVia: asString(json['last_modified_via']),
    mode: asString(json['mode']),
    modifiedOn: asString(json['modified_on']),
    name: asString(json['name']),
    offlabel: asBool(json['offlabel']),
    region: asString(json['region']),
    sitekey: asString(json['sitekey']),
    extra: extraOf(json, _knownKeys),
  );

  /// If bot_fight_mode is set to `true`, Cloudflare issues computationally
  /// expensive challenges in response to malicious bots (ENT only).
  final bool? botFightMode;

  /// If Turnstile is embedded on a Cloudflare site and the widget should grant
  /// challenge clearance, this setting can determine the clearance level to be
  /// set Allowed values: `no_clearance`, `jschallenge`, `managed`, `interactive`.
  final String? clearanceLevel;

  /// When the widget was created.
  final String? createdOn;

  /// Origin that created this widget, recorded at creation time and immutable
  /// afterward. Server-derived from the create request; not client-settable.
  /// Omitted from the response for widgets created before this field existed.
  /// Allowed values: `wrangler`, `dashboard`, `spin`, `api`, `unknown`.
  final String? deployedVia;
  final List<String>? domains;

  /// Return the Ephemeral ID in /siteverify (ENT only).
  final bool? ephemeralId;

  /// Origin of the most recent mutation (create, update, delete, or secret
  /// rotation). Server-derived; not client-settable. Omitted for widgets last
  /// mutated before this field existed. Allowed values: `wrangler`, `dashboard`,
  /// `spin`, `api`, `unknown`.
  final String? lastModifiedVia;

  /// Widget Mode Allowed values: `non-interactive`, `invisible`, `managed`.
  final String? mode;

  /// When the widget was modified.
  final String? modifiedOn;

  /// Human readable widget name. Not unique. Cloudflare suggests that you set
  /// this to a meaningful string to make it easier to identify your widget, and
  /// where it is used.
  final String? name;

  /// Do not show any Cloudflare branding on the widget (ENT only).
  final bool? offlabel;

  /// Region where this widget can be used. This cannot be changed after creation.
  /// Allowed values: `world`, `china`.
  final String? region;

  /// Unique identifier for a Turnstile widget.
  final String? sitekey;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'bot_fight_mode',
    'clearance_level',
    'created_on',
    'deployed_via',
    'domains',
    'ephemeral_id',
    'last_modified_via',
    'mode',
    'modified_on',
    'name',
    'offlabel',
    'region',
    'sitekey',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (botFightMode != null) 'bot_fight_mode': botFightMode!,
    if (clearanceLevel != null) 'clearance_level': clearanceLevel!,
    if (createdOn != null) 'created_on': createdOn!,
    if (deployedVia != null) 'deployed_via': deployedVia!,
    if (domains != null) 'domains': domains!,
    if (ephemeralId != null) 'ephemeral_id': ephemeralId!,
    if (lastModifiedVia != null) 'last_modified_via': lastModifiedVia!,
    if (mode != null) 'mode': mode!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (name != null) 'name': name!,
    if (offlabel != null) 'offlabel': offlabel!,
    if (region != null) 'region': region!,
    if (sitekey != null) 'sitekey': sitekey!,
  };

  WidgetList copyWith({
    bool? botFightMode,
    String? clearanceLevel,
    String? createdOn,
    String? deployedVia,
    List<String>? domains,
    bool? ephemeralId,
    String? lastModifiedVia,
    String? mode,
    String? modifiedOn,
    String? name,
    bool? offlabel,
    String? region,
    String? sitekey,
    Map<String, Object?>? extra,
  }) => WidgetList(
    botFightMode: botFightMode ?? this.botFightMode,
    clearanceLevel: clearanceLevel ?? this.clearanceLevel,
    createdOn: createdOn ?? this.createdOn,
    deployedVia: deployedVia ?? this.deployedVia,
    domains: domains ?? this.domains,
    ephemeralId: ephemeralId ?? this.ephemeralId,
    lastModifiedVia: lastModifiedVia ?? this.lastModifiedVia,
    mode: mode ?? this.mode,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    name: name ?? this.name,
    offlabel: offlabel ?? this.offlabel,
    region: region ?? this.region,
    sitekey: sitekey ?? this.sitekey,
    extra: extra ?? this.extra,
  );
}

class WorkerCronTriggerGetCronTriggersResult {
  const WorkerCronTriggerGetCronTriggersResult({
    this.schedules,
    this.extra = const <String, Object?>{},
  });

  factory WorkerCronTriggerGetCronTriggersResult.fromJson(
    Map<String, Object?> json,
  ) => WorkerCronTriggerGetCronTriggersResult(
    schedules: asModelList(json['schedules'], Schedule.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  final List<Schedule>? schedules;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'schedules'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (schedules != null)
      'schedules': schedules!.map((e) => e.toJson()).toList(),
  };

  WorkerCronTriggerGetCronTriggersResult copyWith({
    List<Schedule>? schedules,
    Map<String, Object?>? extra,
  }) => WorkerCronTriggerGetCronTriggersResult(
    schedules: schedules ?? this.schedules,
    extra: extra ?? this.extra,
  );
}

class WorkerCronTriggerUpdateCronTriggersResult {
  const WorkerCronTriggerUpdateCronTriggersResult({
    this.schedules,
    this.extra = const <String, Object?>{},
  });

  factory WorkerCronTriggerUpdateCronTriggersResult.fromJson(
    Map<String, Object?> json,
  ) => WorkerCronTriggerUpdateCronTriggersResult(
    schedules: asModelList(json['schedules'], Schedule.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  final List<Schedule>? schedules;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'schedules'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (schedules != null)
      'schedules': schedules!.map((e) => e.toJson()).toList(),
  };

  WorkerCronTriggerUpdateCronTriggersResult copyWith({
    List<Schedule>? schedules,
    Map<String, Object?>? extra,
  }) => WorkerCronTriggerUpdateCronTriggersResult(
    schedules: schedules ?? this.schedules,
    extra: extra ?? this.extra,
  );
}

class WorkerScriptListWorkersItem {
  const WorkerScriptListWorkersItem({
    this.cacheOptions,
    this.compatibilityDate,
    this.compatibilityFlags,
    this.createdOn,
    this.etag,
    this.exports,
    this.handlers,
    this.hasAssets,
    this.hasModules,
    this.id,
    this.lastDeployedFrom,
    this.logpush,
    this.migrationTag,
    this.modifiedOn,
    this.namedHandlers,
    this.observability,
    this.placement,
    this.placementMode,
    this.placementStatus,
    this.tag,
    this.tags,
    this.tailConsumers,
    this.usageModel,
    this.routes,
    this.extra = const <String, Object?>{},
  });

  factory WorkerScriptListWorkersItem.fromJson(Map<String, Object?> json) =>
      WorkerScriptListWorkersItem(
        cacheOptions: asModel(json['cache_options'], CacheOptions.fromJson),
        compatibilityDate: asString(json['compatibility_date']),
        compatibilityFlags: asPrimitiveList<String>(
          json['compatibility_flags'],
          asString,
        ),
        createdOn: asString(json['created_on']),
        etag: asString(json['etag']),
        exports: asMap(json['exports']),
        handlers: asPrimitiveList<String>(json['handlers'], asString),
        hasAssets: asBool(json['has_assets']),
        hasModules: asBool(json['has_modules']),
        id: asString(json['id']),
        lastDeployedFrom: asString(json['last_deployed_from']),
        logpush: asBool(json['logpush']),
        migrationTag: asString(json['migration_tag']),
        modifiedOn: asString(json['modified_on']),
        namedHandlers: asModelList(
          json['named_handlers'],
          WorkerScriptListWorkersItemNamedHandlersItem.fromJson,
        ),
        observability: asModel(json['observability'], Observability2.fromJson),
        placement: asModel(json['placement'], PlacementInfo.fromJson),
        placementMode: json['placement_mode'],
        placementStatus: json['placement_status'],
        tag: asString(json['tag']),
        tags: asPrimitiveList<String>(json['tags'], asString),
        tailConsumers: asModelList(
          json['tail_consumers'],
          TailConsumersScript.fromJson,
        ),
        usageModel: asString(json['usage_model']),
        routes: asModelList(json['routes'], Route.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// Global CacheW configuration for the Worker. When caching is on, the platform
  /// provisions a `cloudflare.app` zone for the Worker. A `type: worker` entry in
  /// the `exports` map can override this value for a single entrypoint.
  final CacheOptions? cacheOptions;

  /// Date indicating targeted support in the Workers runtime. Backwards
  /// incompatible fixes to the runtime following this date will not affect this
  /// Worker.
  final String? compatibilityDate;

  /// Flags that enable or disable certain features in the Workers runtime. Used
  /// to enable upcoming features or opt in or out of specific changes not
  /// included in a `compatibility_date`.
  final List<String>? compatibilityFlags;

  /// When the script was created.
  final String? createdOn;

  /// Hashed script content, can be used in a If-None-Match header when updating.
  final String? etag;

  /// Declarative exports for the Worker, keyed by export name. Worker entrypoint
  /// entries (`type: worker`) carry cache configuration for that entrypoint.
  /// Durable Object entries (`type: durable-object`) are also configured here and
  /// drive namespace reconciliation. At most 100 entries; class names are at most
  /// 128 characters.
  final Map<String, Object?>? exports;

  /// The names of handlers exported as part of the default export.
  final List<String>? handlers;

  /// Whether a Worker contains assets.
  final bool? hasAssets;

  /// Whether a Worker contains modules.
  final bool? hasModules;

  /// The name used to identify the script.
  final String? id;

  /// The client most recently used to deploy this Worker.
  final String? lastDeployedFrom;

  /// Whether Logpush is turned on for the Worker.
  final bool? logpush;

  /// The tag of the Durable Object migration that was most recently applied for
  /// this Worker.
  final String? migrationTag;

  /// When the script was last modified.
  final String? modifiedOn;

  /// Named exports, such as Durable Object class implementations and named
  /// entrypoints.
  final List<WorkerScriptListWorkersItemNamedHandlersItem>? namedHandlers;

  /// Observability settings for the Worker.
  final Observability2? observability;

  /// Configuration for [Smart
  /// Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
  /// Specify mode='smart' for Smart Placement, or one of region/hostname/host.
  final PlacementInfo? placement;
  final Object? placementMode;
  final Object? placementStatus;

  /// The immutable ID of the script.
  final String? tag;

  /// Tags associated with the Worker.
  final List<String>? tags;

  /// List of Workers that will consume logs from the attached Worker.
  final List<TailConsumersScript>? tailConsumers;

  /// Usage model for the Worker invocations. Allowed values: `standard`,
  /// `bundled`, `unbound`.
  final String? usageModel;

  /// Routes associated with the Worker.
  final List<Route>? routes;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'cache_options',
    'compatibility_date',
    'compatibility_flags',
    'created_on',
    'etag',
    'exports',
    'handlers',
    'has_assets',
    'has_modules',
    'id',
    'last_deployed_from',
    'logpush',
    'migration_tag',
    'modified_on',
    'named_handlers',
    'observability',
    'placement',
    'placement_mode',
    'placement_status',
    'tag',
    'tags',
    'tail_consumers',
    'usage_model',
    'routes',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (cacheOptions != null) 'cache_options': cacheOptions!.toJson(),
    if (compatibilityDate != null) 'compatibility_date': compatibilityDate!,
    if (compatibilityFlags != null) 'compatibility_flags': compatibilityFlags!,
    if (createdOn != null) 'created_on': createdOn!,
    if (etag != null) 'etag': etag!,
    if (exports != null) 'exports': exports!,
    if (handlers != null) 'handlers': handlers!,
    if (hasAssets != null) 'has_assets': hasAssets!,
    if (hasModules != null) 'has_modules': hasModules!,
    if (id != null) 'id': id!,
    if (lastDeployedFrom != null) 'last_deployed_from': lastDeployedFrom!,
    if (logpush != null) 'logpush': logpush!,
    if (migrationTag != null) 'migration_tag': migrationTag!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (namedHandlers != null)
      'named_handlers': namedHandlers!.map((e) => e.toJson()).toList(),
    if (observability != null) 'observability': observability!.toJson(),
    if (placement != null) 'placement': placement!.toJson(),
    if (placementMode != null) 'placement_mode': placementMode!,
    if (placementStatus != null) 'placement_status': placementStatus!,
    if (tag != null) 'tag': tag!,
    if (tags != null) 'tags': tags!,
    if (tailConsumers != null)
      'tail_consumers': tailConsumers!.map((e) => e.toJson()).toList(),
    if (usageModel != null) 'usage_model': usageModel!,
    if (routes != null) 'routes': routes!.map((e) => e.toJson()).toList(),
  };

  WorkerScriptListWorkersItem copyWith({
    CacheOptions? cacheOptions,
    String? compatibilityDate,
    List<String>? compatibilityFlags,
    String? createdOn,
    String? etag,
    Map<String, Object?>? exports,
    List<String>? handlers,
    bool? hasAssets,
    bool? hasModules,
    String? id,
    String? lastDeployedFrom,
    bool? logpush,
    String? migrationTag,
    String? modifiedOn,
    List<WorkerScriptListWorkersItemNamedHandlersItem>? namedHandlers,
    Observability2? observability,
    PlacementInfo? placement,
    Object? placementMode,
    Object? placementStatus,
    String? tag,
    List<String>? tags,
    List<TailConsumersScript>? tailConsumers,
    String? usageModel,
    List<Route>? routes,
    Map<String, Object?>? extra,
  }) => WorkerScriptListWorkersItem(
    cacheOptions: cacheOptions ?? this.cacheOptions,
    compatibilityDate: compatibilityDate ?? this.compatibilityDate,
    compatibilityFlags: compatibilityFlags ?? this.compatibilityFlags,
    createdOn: createdOn ?? this.createdOn,
    etag: etag ?? this.etag,
    exports: exports ?? this.exports,
    handlers: handlers ?? this.handlers,
    hasAssets: hasAssets ?? this.hasAssets,
    hasModules: hasModules ?? this.hasModules,
    id: id ?? this.id,
    lastDeployedFrom: lastDeployedFrom ?? this.lastDeployedFrom,
    logpush: logpush ?? this.logpush,
    migrationTag: migrationTag ?? this.migrationTag,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    namedHandlers: namedHandlers ?? this.namedHandlers,
    observability: observability ?? this.observability,
    placement: placement ?? this.placement,
    placementMode: placementMode ?? this.placementMode,
    placementStatus: placementStatus ?? this.placementStatus,
    tag: tag ?? this.tag,
    tags: tags ?? this.tags,
    tailConsumers: tailConsumers ?? this.tailConsumers,
    usageModel: usageModel ?? this.usageModel,
    routes: routes ?? this.routes,
    extra: extra ?? this.extra,
  );
}

class WorkerScriptListWorkersItemNamedHandlersItem {
  const WorkerScriptListWorkersItemNamedHandlersItem({
    this.handlers,
    this.name,
    this.extra = const <String, Object?>{},
  });

  factory WorkerScriptListWorkersItemNamedHandlersItem.fromJson(
    Map<String, Object?> json,
  ) => WorkerScriptListWorkersItemNamedHandlersItem(
    handlers: asPrimitiveList<String>(json['handlers'], asString),
    name: asString(json['name']),
    extra: extraOf(json, _knownKeys),
  );

  /// The names of handlers exported as part of the named export.
  final List<String>? handlers;

  /// The name of the export.
  final String? name;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'handlers', 'name'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (handlers != null) 'handlers': handlers!,
    if (name != null) 'name': name!,
  };

  WorkerScriptListWorkersItemNamedHandlersItem copyWith({
    List<String>? handlers,
    String? name,
    Map<String, Object?>? extra,
  }) => WorkerScriptListWorkersItemNamedHandlersItem(
    handlers: handlers ?? this.handlers,
    name: name ?? this.name,
    extra: extra ?? this.extra,
  );
}

class Zone {
  const Zone({
    this.account,
    this.activatedOn,
    this.cnameSuffix,
    this.createdOn,
    this.developmentMode,
    this.id,
    this.meta,
    this.modifiedOn,
    this.name,
    this.nameServers,
    this.originalDnshost,
    this.originalNameServers,
    this.originalRegistrar,
    this.owner,
    this.paused,
    this.permissions,
    this.plan,
    this.status,
    this.tenant,
    this.tenantUnit,
    this.type_,
    this.vanityNameServers,
    this.verificationKey,
    this.extra = const <String, Object?>{},
  });

  factory Zone.fromJson(Map<String, Object?> json) => Zone(
    account: asModel(json['account'], ZoneAccount.fromJson),
    activatedOn: asString(json['activated_on']),
    cnameSuffix: asString(json['cname_suffix']),
    createdOn: asString(json['created_on']),
    developmentMode: asNum(json['development_mode']),
    id: asString(json['id']),
    meta: asModel(json['meta'], ZoneMeta.fromJson),
    modifiedOn: asString(json['modified_on']),
    name: asString(json['name']),
    nameServers: asPrimitiveList<String>(json['name_servers'], asString),
    originalDnshost: asString(json['original_dnshost']),
    originalNameServers: asPrimitiveList<String>(
      json['original_name_servers'],
      asString,
    ),
    originalRegistrar: asString(json['original_registrar']),
    owner: asModel(json['owner'], ZoneOwner.fromJson),
    paused: asBool(json['paused']),
    permissions: asPrimitiveList<String>(json['permissions'], asString),
    plan: asModel(json['plan'], ZonePlan.fromJson),
    status: asString(json['status']),
    tenant: asModel(json['tenant'], ZoneTenant.fromJson),
    tenantUnit: asModel(json['tenant_unit'], ZoneTenantUnit.fromJson),
    type_: asString(json['type']),
    vanityNameServers: asPrimitiveList<String>(
      json['vanity_name_servers'],
      asString,
    ),
    verificationKey: asString(json['verification_key']),
    extra: extraOf(json, _knownKeys),
  );

  /// The account the zone belongs to.
  final ZoneAccount? account;

  /// The last time proof of ownership was detected and the zone was made active.
  final String? activatedOn;

  /// Allows the customer to use a custom apex. *Tenants Only Configuration*.
  final String? cnameSuffix;

  /// When the zone was created.
  final String? createdOn;

  /// The interval (in seconds) from when development mode expires (positive
  /// integer) or last expired (negative integer) for the domain. If development
  /// mode has never been enabled, this value is 0.
  final num? developmentMode;

  /// Identifier
  final String? id;

  /// Metadata about the zone.
  final ZoneMeta? meta;

  /// When the zone was last modified.
  final String? modifiedOn;

  /// The domain name. Per [RFC
  /// 1035](https://datatracker.ietf.org/doc/html/rfc1035#section-2.3.4) the
  /// overall zone name can be up to 253 characters, with each segment ("label")
  /// not exceeding 63 characters.
  final String? name;

  /// The name servers Cloudflare assigns to a zone.
  final List<String>? nameServers;

  /// DNS host at the time of switching to Cloudflare.
  final String? originalDnshost;

  /// Original name servers before moving to Cloudflare.
  final List<String>? originalNameServers;

  /// Registrar for the domain at the time of switching to Cloudflare.
  final String? originalRegistrar;

  /// The owner of the zone.
  final ZoneOwner? owner;

  /// Indicates whether the zone is only using Cloudflare DNS services. A true
  /// value means the zone will not receive security or performance benefits.
  final bool? paused;

  /// Legacy permissions based on legacy user membership information.
  final List<String>? permissions;

  /// A Zones subscription information.
  final ZonePlan? plan;

  /// The zone status on Cloudflare. Allowed values: `initializing`, `pending`,
  /// `active`, `moved`.
  final String? status;

  /// The root organizational unit that this zone belongs to (such as a tenant or
  /// organization).
  final ZoneTenant? tenant;

  /// The immediate parent organizational unit that this zone belongs to (such as
  /// under a tenant or sub-organization).
  final ZoneTenantUnit? tenantUnit;

  /// A full zone implies that DNS is hosted with Cloudflare. A partial zone is
  /// typically a partner-hosted zone or a CNAME setup. Allowed values: `full`,
  /// `partial`, `secondary`, `internal`.
  final String? type_;

  /// An array of domains used for custom name servers. This is only available for
  /// Business and Enterprise plans.
  final List<String>? vanityNameServers;

  /// Verification key for partial zone setup.
  final String? verificationKey;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'account',
    'activated_on',
    'cname_suffix',
    'created_on',
    'development_mode',
    'id',
    'meta',
    'modified_on',
    'name',
    'name_servers',
    'original_dnshost',
    'original_name_servers',
    'original_registrar',
    'owner',
    'paused',
    'permissions',
    'plan',
    'status',
    'tenant',
    'tenant_unit',
    'type',
    'vanity_name_servers',
    'verification_key',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (account != null) 'account': account!.toJson(),
    if (activatedOn != null) 'activated_on': activatedOn!,
    if (cnameSuffix != null) 'cname_suffix': cnameSuffix!,
    if (createdOn != null) 'created_on': createdOn!,
    if (developmentMode != null) 'development_mode': developmentMode!,
    if (id != null) 'id': id!,
    if (meta != null) 'meta': meta!.toJson(),
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (name != null) 'name': name!,
    if (nameServers != null) 'name_servers': nameServers!,
    if (originalDnshost != null) 'original_dnshost': originalDnshost!,
    if (originalNameServers != null)
      'original_name_servers': originalNameServers!,
    if (originalRegistrar != null) 'original_registrar': originalRegistrar!,
    if (owner != null) 'owner': owner!.toJson(),
    if (paused != null) 'paused': paused!,
    if (permissions != null) 'permissions': permissions!,
    if (plan != null) 'plan': plan!.toJson(),
    if (status != null) 'status': status!,
    if (tenant != null) 'tenant': tenant!.toJson(),
    if (tenantUnit != null) 'tenant_unit': tenantUnit!.toJson(),
    if (type_ != null) 'type': type_!,
    if (vanityNameServers != null) 'vanity_name_servers': vanityNameServers!,
    if (verificationKey != null) 'verification_key': verificationKey!,
  };

  Zone copyWith({
    ZoneAccount? account,
    String? activatedOn,
    String? cnameSuffix,
    String? createdOn,
    num? developmentMode,
    String? id,
    ZoneMeta? meta,
    String? modifiedOn,
    String? name,
    List<String>? nameServers,
    String? originalDnshost,
    List<String>? originalNameServers,
    String? originalRegistrar,
    ZoneOwner? owner,
    bool? paused,
    List<String>? permissions,
    ZonePlan? plan,
    String? status,
    ZoneTenant? tenant,
    ZoneTenantUnit? tenantUnit,
    String? type_,
    List<String>? vanityNameServers,
    String? verificationKey,
    Map<String, Object?>? extra,
  }) => Zone(
    account: account ?? this.account,
    activatedOn: activatedOn ?? this.activatedOn,
    cnameSuffix: cnameSuffix ?? this.cnameSuffix,
    createdOn: createdOn ?? this.createdOn,
    developmentMode: developmentMode ?? this.developmentMode,
    id: id ?? this.id,
    meta: meta ?? this.meta,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    name: name ?? this.name,
    nameServers: nameServers ?? this.nameServers,
    originalDnshost: originalDnshost ?? this.originalDnshost,
    originalNameServers: originalNameServers ?? this.originalNameServers,
    originalRegistrar: originalRegistrar ?? this.originalRegistrar,
    owner: owner ?? this.owner,
    paused: paused ?? this.paused,
    permissions: permissions ?? this.permissions,
    plan: plan ?? this.plan,
    status: status ?? this.status,
    tenant: tenant ?? this.tenant,
    tenantUnit: tenantUnit ?? this.tenantUnit,
    type_: type_ ?? this.type_,
    vanityNameServers: vanityNameServers ?? this.vanityNameServers,
    verificationKey: verificationKey ?? this.verificationKey,
    extra: extra ?? this.extra,
  );
}

/// The account the zone belongs to.
class ZoneAccount {
  const ZoneAccount({
    this.id,
    this.name,
    this.extra = const <String, Object?>{},
  });

  factory ZoneAccount.fromJson(Map<String, Object?> json) => ZoneAccount(
    id: asString(json['id']),
    name: asString(json['name']),
    extra: extraOf(json, _knownKeys),
  );

  /// Identifier
  final String? id;

  /// The name of the account.
  final String? name;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id', 'name'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
    if (name != null) 'name': name!,
  };

  ZoneAccount copyWith({
    String? id,
    String? name,
    Map<String, Object?>? extra,
  }) => ZoneAccount(
    id: id ?? this.id,
    name: name ?? this.name,
    extra: extra ?? this.extra,
  );
}

/// Metadata about the zone.
class ZoneMeta {
  const ZoneMeta({
    this.cdnOnly,
    this.customCertificateQuota,
    this.dnsOnly,
    this.foundationDns,
    this.pageRuleQuota,
    this.phishingDetected,
    this.step,
    this.extra = const <String, Object?>{},
  });

  factory ZoneMeta.fromJson(Map<String, Object?> json) => ZoneMeta(
    cdnOnly: asBool(json['cdn_only']),
    customCertificateQuota: asInt(json['custom_certificate_quota']),
    dnsOnly: asBool(json['dns_only']),
    foundationDns: asBool(json['foundation_dns']),
    pageRuleQuota: asInt(json['page_rule_quota']),
    phishingDetected: asBool(json['phishing_detected']),
    step: asInt(json['step']),
    extra: extraOf(json, _knownKeys),
  );

  /// The zone is only configured for CDN.
  final bool? cdnOnly;

  /// Number of Custom Certificates the zone can have.
  final int? customCertificateQuota;

  /// The zone is only configured for DNS.
  final bool? dnsOnly;

  /// The zone is setup with Foundation DNS.
  final bool? foundationDns;

  /// Number of Page Rules a zone can have.
  final int? pageRuleQuota;

  /// The zone has been flagged for phishing.
  final bool? phishingDetected;
  final int? step;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'cdn_only',
    'custom_certificate_quota',
    'dns_only',
    'foundation_dns',
    'page_rule_quota',
    'phishing_detected',
    'step',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (cdnOnly != null) 'cdn_only': cdnOnly!,
    if (customCertificateQuota != null)
      'custom_certificate_quota': customCertificateQuota!,
    if (dnsOnly != null) 'dns_only': dnsOnly!,
    if (foundationDns != null) 'foundation_dns': foundationDns!,
    if (pageRuleQuota != null) 'page_rule_quota': pageRuleQuota!,
    if (phishingDetected != null) 'phishing_detected': phishingDetected!,
    if (step != null) 'step': step!,
  };

  ZoneMeta copyWith({
    bool? cdnOnly,
    int? customCertificateQuota,
    bool? dnsOnly,
    bool? foundationDns,
    int? pageRuleQuota,
    bool? phishingDetected,
    int? step,
    Map<String, Object?>? extra,
  }) => ZoneMeta(
    cdnOnly: cdnOnly ?? this.cdnOnly,
    customCertificateQuota:
        customCertificateQuota ?? this.customCertificateQuota,
    dnsOnly: dnsOnly ?? this.dnsOnly,
    foundationDns: foundationDns ?? this.foundationDns,
    pageRuleQuota: pageRuleQuota ?? this.pageRuleQuota,
    phishingDetected: phishingDetected ?? this.phishingDetected,
    step: step ?? this.step,
    extra: extra ?? this.extra,
  );
}

/// The owner of the zone.
class ZoneOwner {
  const ZoneOwner({
    this.id,
    this.name,
    this.type_,
    this.extra = const <String, Object?>{},
  });

  factory ZoneOwner.fromJson(Map<String, Object?> json) => ZoneOwner(
    id: asString(json['id']),
    name: asString(json['name']),
    type_: asString(json['type']),
    extra: extraOf(json, _knownKeys),
  );

  /// Identifier
  final String? id;

  /// Name of the owner.
  final String? name;

  /// The type of owner.
  final String? type_;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id', 'name', 'type'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
    if (name != null) 'name': name!,
    if (type_ != null) 'type': type_!,
  };

  ZoneOwner copyWith({
    String? id,
    String? name,
    String? type_,
    Map<String, Object?>? extra,
  }) => ZoneOwner(
    id: id ?? this.id,
    name: name ?? this.name,
    type_: type_ ?? this.type_,
    extra: extra ?? this.extra,
  );
}

/// A Zones subscription information.
class ZonePlan {
  const ZonePlan({
    this.canSubscribe,
    this.currency,
    this.externallyManaged,
    this.frequency,
    this.id,
    this.isSubscribed,
    this.legacyDiscount,
    this.legacyId,
    this.name,
    this.price,
    this.extra = const <String, Object?>{},
  });

  factory ZonePlan.fromJson(Map<String, Object?> json) => ZonePlan(
    canSubscribe: asBool(json['can_subscribe']),
    currency: asString(json['currency']),
    externallyManaged: asBool(json['externally_managed']),
    frequency: asString(json['frequency']),
    id: asString(json['id']),
    isSubscribed: asBool(json['is_subscribed']),
    legacyDiscount: asBool(json['legacy_discount']),
    legacyId: asString(json['legacy_id']),
    name: asString(json['name']),
    price: asNum(json['price']),
    extra: extraOf(json, _knownKeys),
  );

  /// States if the subscription can be activated.
  final bool? canSubscribe;

  /// The denomination of the customer.
  final String? currency;

  /// If this Zone is managed by another company.
  final bool? externallyManaged;

  /// How often the customer is billed.
  final String? frequency;

  /// Identifier
  final String? id;

  /// States if the subscription active.
  final bool? isSubscribed;

  /// If the legacy discount applies to this Zone.
  final bool? legacyDiscount;

  /// The legacy name of the plan.
  final String? legacyId;

  /// Name of the owner.
  final String? name;

  /// How much the customer is paying.
  final num? price;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'can_subscribe',
    'currency',
    'externally_managed',
    'frequency',
    'id',
    'is_subscribed',
    'legacy_discount',
    'legacy_id',
    'name',
    'price',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (canSubscribe != null) 'can_subscribe': canSubscribe!,
    if (currency != null) 'currency': currency!,
    if (externallyManaged != null) 'externally_managed': externallyManaged!,
    if (frequency != null) 'frequency': frequency!,
    if (id != null) 'id': id!,
    if (isSubscribed != null) 'is_subscribed': isSubscribed!,
    if (legacyDiscount != null) 'legacy_discount': legacyDiscount!,
    if (legacyId != null) 'legacy_id': legacyId!,
    if (name != null) 'name': name!,
    if (price != null) 'price': price!,
  };

  ZonePlan copyWith({
    bool? canSubscribe,
    String? currency,
    bool? externallyManaged,
    String? frequency,
    String? id,
    bool? isSubscribed,
    bool? legacyDiscount,
    String? legacyId,
    String? name,
    num? price,
    Map<String, Object?>? extra,
  }) => ZonePlan(
    canSubscribe: canSubscribe ?? this.canSubscribe,
    currency: currency ?? this.currency,
    externallyManaged: externallyManaged ?? this.externallyManaged,
    frequency: frequency ?? this.frequency,
    id: id ?? this.id,
    isSubscribed: isSubscribed ?? this.isSubscribed,
    legacyDiscount: legacyDiscount ?? this.legacyDiscount,
    legacyId: legacyId ?? this.legacyId,
    name: name ?? this.name,
    price: price ?? this.price,
    extra: extra ?? this.extra,
  );
}

class ZonePurgeBody {
  const ZonePurgeBody({
    this.tags,
    this.hosts,
    this.prefixes,
    this.purgeEverything,
    this.files,
    this.extra = const <String, Object?>{},
  });

  factory ZonePurgeBody.fromJson(Map<String, Object?> json) => ZonePurgeBody(
    tags: asPrimitiveList<String>(json['tags'], asString),
    hosts: asPrimitiveList<String>(json['hosts'], asString),
    prefixes: asPrimitiveList<String>(json['prefixes'], asString),
    purgeEverything: asBool(json['purge_everything']),
    files: asModelList(json['files'], ZonePurgeBodyFilesItem.fromJson),
    extra: extraOf(json, _knownKeys),
  );

  /// Cache tags. Targets all content whose `Cache-Tag` response header contains
  /// at least one of these tags. See [Purge cache by
  /// cache-tags](https://developers.cloudflare.com/cache/how-to/purge-cache/purge-by-tags/).
  final List<String>? tags;

  /// Hostnames, such as `www.example.com`. Targets all content cached for these
  /// hostnames. See [Purge cache by
  /// hostname](https://developers.cloudflare.com/cache/how-to/purge-cache/purge-by-hostname/).
  final List<String>? hosts;

  /// URL prefixes, each a hostname followed by a path, such as
  /// `www.example.com/blog/`. Targets all content whose URL starts with one of
  /// these prefixes. Do not include a scheme, query string, or fragment. See
  /// [Purge cache by
  /// prefix](https://developers.cloudflare.com/cache/how-to/purge-cache/purge_by_prefix/).
  final List<String>? prefixes;

  /// Set to `true` to target all cached content in the zone, or in the
  /// environment for the environment endpoints. Must be the only field in the
  /// request. See [Purge
  /// everything](https://developers.cloudflare.com/cache/how-to/purge-cache/purge-everything/).
  final bool? purgeEverything;

  /// URLs with the request headers your cache key uses. Use this form when your
  /// cache key includes request headers, or the visitor's device type, country,
  /// or language: send the header values each URL was cached with, such as
  /// `CF-Device-Type`, `CF-IPCountry`, or `Accept-Language`. When you send the
  /// `Origin` header, include the scheme and hostname. Include the port unless it
  /// is the default for the scheme: 80 for `http`, 443 for `https`. See [Purge by
  /// single-file](https://developers.cloudflare.com/cache/how-to/purge-cache/purge-by-single-file/).
  final List<ZonePurgeBodyFilesItem>? files;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'tags',
    'hosts',
    'prefixes',
    'purge_everything',
    'files',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (tags != null) 'tags': tags!,
    if (hosts != null) 'hosts': hosts!,
    if (prefixes != null) 'prefixes': prefixes!,
    if (purgeEverything != null) 'purge_everything': purgeEverything!,
    if (files != null) 'files': files!.map((e) => e.toJson()).toList(),
  };

  ZonePurgeBody copyWith({
    List<String>? tags,
    List<String>? hosts,
    List<String>? prefixes,
    bool? purgeEverything,
    List<ZonePurgeBodyFilesItem>? files,
    Map<String, Object?>? extra,
  }) => ZonePurgeBody(
    tags: tags ?? this.tags,
    hosts: hosts ?? this.hosts,
    prefixes: prefixes ?? this.prefixes,
    purgeEverything: purgeEverything ?? this.purgeEverything,
    files: files ?? this.files,
    extra: extra ?? this.extra,
  );
}

class ZonePurgeBodyFilesItem {
  const ZonePurgeBodyFilesItem({
    this.headers,
    this.url,
    this.extra = const <String, Object?>{},
  });

  factory ZonePurgeBodyFilesItem.fromJson(Map<String, Object?> json) =>
      ZonePurgeBodyFilesItem(
        headers: asMap(json['headers']),
        url: asString(json['url']),
        extra: extraOf(json, _knownKeys),
      );

  /// Request headers and the values the content was cached with.
  final Map<String, Object?>? headers;

  /// Full URL of the content.
  final String? url;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'headers', 'url'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (headers != null) 'headers': headers!,
    if (url != null) 'url': url!,
  };

  ZonePurgeBodyFilesItem copyWith({
    Map<String, Object?>? headers,
    String? url,
    Map<String, Object?>? extra,
  }) => ZonePurgeBodyFilesItem(
    headers: headers ?? this.headers,
    url: url ?? this.url,
    extra: extra ?? this.extra,
  );
}

class ZonePurgeResult {
  const ZonePurgeResult({this.id, this.extra = const <String, Object?>{}});

  factory ZonePurgeResult.fromJson(Map<String, Object?> json) =>
      ZonePurgeResult(
        id: asString(json['id']),
        extra: extraOf(json, _knownKeys),
      );

  final String? id;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
  };

  ZonePurgeResult copyWith({String? id, Map<String, Object?>? extra}) =>
      ZonePurgeResult(id: id ?? this.id, extra: extra ?? this.extra);
}

class ZoneSettingsGetAllZoneSettingsItem {
  const ZoneSettingsGetAllZoneSettingsItem({
    this.editable,
    this.id,
    this.modifiedOn,
    this.value,
    this.timeRemaining,
    this.enabled,
    this.extra = const <String, Object?>{},
  });

  factory ZoneSettingsGetAllZoneSettingsItem.fromJson(
    Map<String, Object?> json,
  ) => ZoneSettingsGetAllZoneSettingsItem(
    editable: asBool(json['editable']),
    id: asString(json['id']),
    modifiedOn: asString(json['modified_on']),
    value: asString(json['value']),
    timeRemaining: asNum(json['time_remaining']),
    enabled: asBool(json['enabled']),
    extra: extraOf(json, _knownKeys),
  );

  /// Whether or not this setting can be modified for this zone (based on your
  /// Cloudflare plan level). Allowed values: `true`, `false`.
  final bool? editable;

  /// ID of the zone setting. Allowed values: `websockets`.
  final String? id;

  /// last time this setting was modified.
  final String? modifiedOn;

  /// Value of the zone setting. Allowed values: `off`, `on`.
  final String? value;

  /// Value of the zone setting. Notes: The interval (in seconds) from when
  /// development mode expires (positive integer) or last expired (negative
  /// integer) for the domain. If development mode has never been enabled, this
  /// value is false.
  final num? timeRemaining;

  /// ssl-recommender enrollment setting.
  final bool? enabled;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {
    'editable',
    'id',
    'modified_on',
    'value',
    'time_remaining',
    'enabled',
  };

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (editable != null) 'editable': editable!,
    if (id != null) 'id': id!,
    if (modifiedOn != null) 'modified_on': modifiedOn!,
    if (value != null) 'value': value!,
    if (timeRemaining != null) 'time_remaining': timeRemaining!,
    if (enabled != null) 'enabled': enabled!,
  };

  ZoneSettingsGetAllZoneSettingsItem copyWith({
    bool? editable,
    String? id,
    String? modifiedOn,
    String? value,
    num? timeRemaining,
    bool? enabled,
    Map<String, Object?>? extra,
  }) => ZoneSettingsGetAllZoneSettingsItem(
    editable: editable ?? this.editable,
    id: id ?? this.id,
    modifiedOn: modifiedOn ?? this.modifiedOn,
    value: value ?? this.value,
    timeRemaining: timeRemaining ?? this.timeRemaining,
    enabled: enabled ?? this.enabled,
    extra: extra ?? this.extra,
  );
}

class ZoneSettingsSingleRequest {
  const ZoneSettingsSingleRequest({
    this.enabled,
    this.value,
    this.extra = const <String, Object?>{},
  });

  factory ZoneSettingsSingleRequest.fromJson(Map<String, Object?> json) =>
      ZoneSettingsSingleRequest(
        enabled: asBool(json['enabled']),
        value: asModel(json['value'], SettingValue.fromJson),
        extra: extraOf(json, _knownKeys),
      );

  /// ssl-recommender enrollment setting.
  final bool? enabled;
  final SettingValue? value;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'enabled', 'value'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (enabled != null) 'enabled': enabled!,
    if (value != null) 'value': value!.toJson(),
  };

  ZoneSettingsSingleRequest copyWith({
    bool? enabled,
    SettingValue? value,
    Map<String, Object?>? extra,
  }) => ZoneSettingsSingleRequest(
    enabled: enabled ?? this.enabled,
    value: value ?? this.value,
    extra: extra ?? this.extra,
  );
}

/// The root organizational unit that this zone belongs to (such as a tenant or
/// organization).
class ZoneTenant {
  const ZoneTenant({
    this.id,
    this.name,
    this.extra = const <String, Object?>{},
  });

  factory ZoneTenant.fromJson(Map<String, Object?> json) => ZoneTenant(
    id: asString(json['id']),
    name: asString(json['name']),
    extra: extraOf(json, _knownKeys),
  );

  /// Identifier
  final String? id;

  /// The name of the Tenant account.
  final String? name;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id', 'name'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
    if (name != null) 'name': name!,
  };

  ZoneTenant copyWith({
    String? id,
    String? name,
    Map<String, Object?>? extra,
  }) => ZoneTenant(
    id: id ?? this.id,
    name: name ?? this.name,
    extra: extra ?? this.extra,
  );
}

/// The immediate parent organizational unit that this zone belongs to (such as
/// under a tenant or sub-organization).
class ZoneTenantUnit {
  const ZoneTenantUnit({this.id, this.extra = const <String, Object?>{}});

  factory ZoneTenantUnit.fromJson(Map<String, Object?> json) => ZoneTenantUnit(
    id: asString(json['id']),
    extra: extraOf(json, _knownKeys),
  );

  /// Identifier
  final String? id;

  /// Keys returned by Cloudflare that this spec snapshot does
  /// not describe. Preserved so an edit round-trip cannot
  /// silently drop them.
  final Map<String, Object?> extra;

  static const Set<String> _knownKeys = {'id'};

  Map<String, Object?> toJson() => <String, Object?>{
    ...extra,
    if (id != null) 'id': id!,
  };

  ZoneTenantUnit copyWith({String? id, Map<String, Object?>? extra}) =>
      ZoneTenantUnit(id: id ?? this.id, extra: extra ?? this.extra);
}
