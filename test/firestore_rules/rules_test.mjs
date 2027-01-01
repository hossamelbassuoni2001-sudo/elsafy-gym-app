const BASE =
  'http://127.0.0.1:8080/v1/projects/elsafy-72eef/databases/(default)/documents';

function b64url(obj) {
  return Buffer.from(JSON.stringify(obj))
    .toString('base64')
    .replace(/=/g, '')
    .replace(/\+/g, '-')
    .replace(/\//g, '_');
}

function makeFakeJwt(uid) {
  const header = b64url({ alg: 'none', typ: 'JWT' });
  const now = Math.floor(Date.now() / 1000);
  const payload = b64url({
    iss: 'https://securetoken.google.com/elsafy-72eef',
    aud: 'elsafy-72eef',
    auth_time: now,
    user_id: uid,
    sub: uid,
    iat: now,
    exp: now + 3600,
    firebase: { sign_in_provider: 'password' },
  });
  return `${header}.${payload}.`;
}

async function req(method, path, { token, body, serverTimeFields, exists } = {}) {
  const headers = { 'Content-Type': 'application/json' };
  if (token) headers['Authorization'] = `Bearer ${token}`;

  if (serverTimeFields && serverTimeFields.length > 0) {
    const cleanPath = path.split('?')[0];
    const docName = `projects/elsafy-72eef/databases/(default)/documents/${cleanPath}`;
    const write = {
      update: { name: docName, fields: body },
      updateTransforms: serverTimeFields.map((f) => ({
        fieldPath: f,
        setToServerValue: 'REQUEST_TIME',
      })),
    };
    if (typeof exists === 'boolean') {
      write.currentDocument = { exists };
    }
    if (path.includes('updateMask.fieldPaths=')) {
      const params = new URLSearchParams(path.split('?')[1]);
      write.updateMask = { fieldPaths: params.getAll('updateMask.fieldPaths') };
    }
    const res = await fetch(
      'http://127.0.0.1:8080/v1/projects/elsafy-72eef/databases/(default)/documents:commit',
      { method: 'POST', headers, body: JSON.stringify({ writes: [write] }) },
    );
    return res.status;
  }

  const payload = body ? JSON.stringify({ fields: body }) : undefined;
  const res = await fetch(`${BASE}/${path}`, { method, headers, body: payload });
  return res.status;
}

const s = (v) => ({ stringValue: v });
const b = (v) => ({ booleanValue: v });
const n = (v) => ({ doubleValue: v });
const ts = (iso) => ({ timestampValue: iso });
const arr = (vals) => ({ arrayValue: { values: vals.map(s) } });

const futureIso = new Date(Date.now() + 30 * 86400e3).toISOString();
const newFutureIso = new Date(Date.now() + 90 * 86400e3).toISOString();
const pastIso = new Date(Date.now() - 5 * 86400e3).toISOString();
const todayKey = '2026-12-30';

async function seed() {
  const owner = 'owner';
  const docs = [
    ['users/admin-1', { role: s('admin'), active: b(true), name: s('Admin') }],
    ['users/trainer-1', { role: s('trainer'), active: b(true), name: s('Trainer') }],
    [
      'users/vip-1',
      {
        role: s('trainee'),
        level: s('vip'),
        active: b(true),
        name: s('VIP'),
        code: s('111111'),
        qrToken: s('QR-VIP-1'),
        currentSubscriptionId: s('sub-1'),
        subscriptionEndDate: ts(futureIso),
      },
    ],
    [
      'users/reg-1',
      {
        role: s('trainee'),
        level: s('regular'),
        active: b(true),
        name: s('Regular'),
        phone: s('01000000001'),
        code: s('222222'),
        qrToken: s('QR-REG-1'),
        currentSubscriptionId: s('sub-2'),
        subscriptionEndDate: ts(futureIso),
      },
    ],
    [
      'users/exp-vip',
      {
        role: s('trainee'),
        level: s('vip'),
        active: b(true),
        subscriptionEndDate: ts(pastIso),
      },
    ],
    ['users/dead-1', { role: s('trainee'), level: s('vip'), active: b(false) }],
    ['settings/exit', { token: s('EXIT-1') }],
    ['subscriptions/sub-1', { traineeId: s('vip-1'), finalAmount: n(500) }],
    ['subscriptions/sub-2', { traineeId: s('reg-1'), finalAmount: n(300) }],
    ['expenses/e1', { category: s('rent'), amount: n(1000), createdBy: s('admin-1') }],
    ['equipment/eq1', { name: s('Treadmill'), status: s('working') }],
    ['maintenance_logs/m1', { equipmentId: s('eq1'), cost: n(200) }],
    [
      'practices/p1',
      {
        traineeId: s('vip-1'),
        trainerId: s('trainer-1'),
        title: s('Chest'),
        isDone: b(false),
      },
    ],
    [
      'notifications/n1',
      {
        title: s('VIP Notice'),
        body: s('Hi'),
        audienceKeys: arr(['vip']),
        createdBy: s('admin-1'),
        readBy: arr([]),
      },
    ],
    [
      'discounts/d1',
      {
        name: s('Winter'),
        type: s('percentage'),
        value: n(15),
        active: b(true),
        createdBy: s('admin-1'),
      },
    ],
    [
      `attendance/vip-1_${todayKey}`,
      {
        traineeId: s('vip-1'),
        dateKey: s(todayKey),
        status: s('active'),
        checkInAt: ts(pastIso),
        checkInBy: s('trainer-1'),
        checkInMethod: s('trainer_qr'),
      },
    ],
    [
      `attendance/reg-1_${todayKey}`,
      {
        traineeId: s('reg-1'),
        dateKey: s(todayKey),
        status: s('completed'),
        checkInAt: ts(pastIso),
        checkInBy: s('trainer-1'),
        checkInMethod: s('trainer_code'),
        checkOutMethod: s('exit_qr'),
      },
    ],
    [
      'upgrade_requests/req-1',
      {
        traineeId: s('reg-1'),
        type: s('remaining_days'),
        durationMonths: n(1),
        estimatedAmount: n(200),
        status: s('pending'),
      },
    ],
  ];

  for (const [path, body] of docs) {
    const code = await req('PATCH', path, { token: owner, body });
    if (code >= 400) throw new Error(`Seed failed ${path}: ${code}`);
  }
}

const checks = [];
function expectCode(label, actual, allowed) {
  const ok = allowed.includes(actual);
  checks.push({ label, actual, allowed, ok });
  console.log(`${ok ? 'PASS' : 'FAIL'} | ${label} -> HTTP ${actual}`);
}

await seed();

const adminTok = makeFakeJwt('admin-1');
const trainerTok = makeFakeJwt('trainer-1');
const vipTok = makeFakeJwt('vip-1');
const regTok = makeFakeJwt('reg-1');
const expVipTok = makeFakeJwt('exp-vip');
const deadTok = makeFakeJwt('dead-1');

// 1. Unauthenticated & Deactivated
expectCode('Unauthenticated denied reading users', await req('GET', 'users/vip-1'), [403]);
expectCode('Unauthenticated denied reading expenses', await req('GET', 'expenses/e1'), [403]);
expectCode('Deactivated user denied reading own profile', await req('GET', 'users/dead-1', { token: deadTok }), [403]);
expectCode('Deactivated user denied reading discounts', await req('GET', 'discounts/d1', { token: deadTok }), [403]);
expectCode('Deactivated user denied reading practices', await req('GET', 'practices/p1', { token: deadTok }), [403]);

// 2. Users allow-list & role protection
expectCode(
  'Trainee allowed updating own editable profile (phone)',
  await req('PATCH', 'users/reg-1?updateMask.fieldPaths=phone', {
    token: regTok,
    body: { phone: s('01099999999') },
  }),
  [200],
);
expectCode(
  'Trainee denied changing own code',
  await req('PATCH', 'users/reg-1?updateMask.fieldPaths=code', {
    token: regTok,
    body: { code: s('999999') },
  }),
  [403],
);
expectCode(
  'Trainee denied changing own qrToken',
  await req('PATCH', 'users/reg-1?updateMask.fieldPaths=qrToken', {
    token: regTok,
    body: { qrToken: s('QR-HACK') },
  }),
  [403],
);
expectCode(
  'Trainee denied changing own level',
  await req('PATCH', 'users/reg-1?updateMask.fieldPaths=level', {
    token: regTok,
    body: { level: s('vip') },
  }),
  [403],
);
expectCode(
  'Trainee denied changing own subscriptionEndDate',
  await req('PATCH', 'users/reg-1?updateMask.fieldPaths=subscriptionEndDate', {
    token: regTok,
    body: { subscriptionEndDate: ts(newFutureIso) },
  }),
  [403],
);
expectCode(
  'Trainee denied changing own role',
  await req('PATCH', 'users/reg-1?updateMask.fieldPaths=role', {
    token: regTok,
    body: { role: s('admin') },
  }),
  [403],
);
expectCode(
  'Trainer denied changing own role',
  await req('PATCH', 'users/trainer-1?updateMask.fieldPaths=role', {
    token: trainerTok,
    body: { role: s('admin') },
  }),
  [403],
);
expectCode(
  'Admin denied changing own role',
  await req('PATCH', 'users/admin-1?updateMask.fieldPaths=role', {
    token: adminTok,
    body: { role: s('trainer') },
  }),
  [403],
);

// 3. Cross-user access, subscriptions, notifications, practices
expectCode('Regular trainee allowed reading discounts', await req('GET', 'discounts/d1', { token: regTok }), [200]);
expectCode('Regular trainee denied VIP notification', await req('GET', 'notifications/n1', { token: regTok }), [403]);
expectCode('Regular trainee denied VIP practice', await req('GET', 'practices/p1', { token: regTok }), [403]);
expectCode('Expired VIP trainee denied VIP practice', await req('GET', 'practices/p1', { token: expVipTok }), [403]);
expectCode('Active VIP allowed reading own practice', await req('GET', 'practices/p1', { token: vipTok }), [200]);
expectCode(
  'Active VIP allowed marking own practice done',
  await req('PATCH', 'practices/p1?updateMask.fieldPaths=isDone', {
    token: vipTok,
    body: { isDone: b(true) },
  }),
  [200],
);
expectCode(
  'Active VIP denied editing practice title',
  await req('PATCH', 'practices/p1?updateMask.fieldPaths=title', {
    token: vipTok,
    body: { title: s('Hacked') },
  }),
  [403],
);
expectCode('Trainee denied reading another user subscription', await req('GET', 'subscriptions/sub-1', { token: regTok }), [403]);
expectCode('Trainee denied reading another user attendance', await req('GET', `attendance/vip-1_${todayKey}`, { token: regTok }), [403]);
expectCode('Trainee denied reading another user upgrade request', await req('GET', 'upgrade_requests/req-1', { token: vipTok }), [403]);
expectCode(
  'Trainee denied writing subscriptions',
  await req('PATCH', 'subscriptions/sub-hack', {
    token: regTok,
    body: { traineeId: s('reg-1'), finalAmount: n(0), recordedBy: s('reg-1') },
    serverTimeFields: ['paidAt'],
    exists: false,
  }),
  [403],
);
expectCode(
  'Trainer denied creating subscription with negative finalAmount',
  await req('PATCH', 'subscriptions/sub-bad-amt', {
    token: trainerTok,
    body: {
      traineeId: s('reg-1'),
      level: s('regular'),
      durationMonths: n(1),
      basePrice: n(300),
      discountAmount: n(0),
      finalAmount: n(-10),
      recordedBy: s('trainer-1'),
    },
    serverTimeFields: ['paidAt'],
    exists: false,
  }),
  [403],
);
expectCode(
  'Trainer denied creating level_change with negative priceDifference',
  await req('PATCH', 'level_changes/lc-bad', {
    token: trainerTok,
    body: {
      traineeId: s('reg-1'),
      fromLevel: s('regular'),
      toLevel: s('vip'),
      priceDifference: n(-50),
      changedBy: s('trainer-1'),
    },
    serverTimeFields: ['changedAt'],
    exists: false,
  }),
  [403],
);

// 4. Upgrade requests
expectCode(
  'Trainee denied creating pre-approved upgrade request',
  await req('PATCH', 'upgrade_requests/req-hack', {
    token: regTok,
    body: {
      traineeId: s('reg-1'),
      type: s('remaining_days'),
      durationMonths: n(1),
      estimatedAmount: n(0),
      status: s('approved'),
    },
    serverTimeFields: ['requestedAt'],
    exists: false,
  }),
  [403],
);
expectCode(
  'Trainee denied self-approving pending upgrade request',
  await req('PATCH', 'upgrade_requests/req-1?updateMask.fieldPaths=status', {
    token: regTok,
    body: { status: s('approved') },
  }),
  [403],
);

// 5. Attendance check-in & check-out
expectCode(
  'Trainer denied checking in expired trainee',
  await req('PATCH', `attendance/exp-vip_${todayKey}`, {
    token: trainerTok,
    body: {
      traineeId: s('exp-vip'),
      dateKey: s(todayKey),
      status: s('active'),
      checkInBy: s('trainer-1'),
      checkInMethod: s('trainer_qr'),
    },
    serverTimeFields: ['checkInAt'],
    exists: false,
  }),
  [403],
);
expectCode(
  'Trainer denied duplicate check-in on existing active attendance doc',
  await req('PATCH', `attendance/vip-1_${todayKey}`, {
    token: trainerTok,
    body: {
      traineeId: s('vip-1'),
      dateKey: s(todayKey),
      status: s('active'),
      checkInBy: s('trainer-1'),
      checkInMethod: s('trainer_qr'),
    },
    serverTimeFields: ['checkInAt'],
    exists: true,
  }),
  [403],
);
expectCode(
  'Trainee denied check-out with wrong exitToken',
  await req('PATCH', `attendance/vip-1_${todayKey}?updateMask.fieldPaths=status&updateMask.fieldPaths=checkOutMethod&updateMask.fieldPaths=checkOutBy&updateMask.fieldPaths=exitToken`, {
    token: vipTok,
    body: {
      status: s('completed'),
      checkOutMethod: s('exit_qr'),
      checkOutBy: s('vip-1'),
      exitToken: s('WRONG-TOKEN'),
    },
    serverTimeFields: ['checkOutAt'],
    exists: true,
  }),
  [403],
);
expectCode(
  'Trainee denied double check-out on already completed session',
  await req('PATCH', `attendance/reg-1_${todayKey}?updateMask.fieldPaths=status&updateMask.fieldPaths=checkOutMethod&updateMask.fieldPaths=checkOutBy&updateMask.fieldPaths=exitToken`, {
    token: regTok,
    body: {
      status: s('completed'),
      checkOutMethod: s('exit_qr'),
      checkOutBy: s('reg-1'),
      exitToken: s('EXIT-1'),
    },
    serverTimeFields: ['checkOutAt'],
    exists: true,
  }),
  [403],
);
expectCode(
  'Trainee denied changing checkInMethod during check-out',
  await req('PATCH', `attendance/vip-1_${todayKey}?updateMask.fieldPaths=status&updateMask.fieldPaths=checkInMethod&updateMask.fieldPaths=checkOutMethod&updateMask.fieldPaths=checkOutBy&updateMask.fieldPaths=exitToken`, {
    token: vipTok,
    body: {
      status: s('completed'),
      checkInMethod: s('hacked'),
      checkOutMethod: s('exit_qr'),
      checkOutBy: s('vip-1'),
      exitToken: s('EXIT-1'),
    },
    serverTimeFields: ['checkOutAt'],
    exists: true,
  }),
  [403],
);

// 6. Financials, Maintenance, Discounts, and Admin
expectCode('Trainer allowed reading settings/exit', await req('GET', 'settings/exit', { token: trainerTok }), [200]);
expectCode('Trainer denied reading expenses', await req('GET', 'expenses/e1', { token: trainerTok }), [403]);
expectCode('Trainer denied writing expenses', await req('PATCH', 'expenses/e2', { token: trainerTok, body: { category: s('other'), amount: n(50), createdBy: s('trainer-1') } }), [403]);
expectCode('Trainer denied reading equipment', await req('GET', 'equipment/eq1', { token: trainerTok }), [403]);
expectCode('Trainer denied reading maintenance_logs', await req('GET', 'maintenance_logs/m1', { token: trainerTok }), [403]);
expectCode(
  'Trainer denied creating discount',
  await req('PATCH', 'discounts/d2', {
    token: trainerTok,
    body: { name: s('Hack'), type: s('percentage'), value: n(50), createdBy: s('trainer-1') },
  }),
  [403],
);
expectCode('Admin allowed reading expenses', await req('GET', 'expenses/e1', { token: adminTok }), [200]);
expectCode('Admin allowed reading equipment', await req('GET', 'equipment/eq1', { token: adminTok }), [200]);
expectCode('Admin allowed reading maintenance_logs', await req('GET', 'maintenance_logs/m1', { token: adminTok }), [200]);

// 7. Deletion requests
expectCode(
  'User denied creating deletion request for another user',
  await req('PATCH', 'deletion_requests/vip-1', {
    token: regTok,
    body: { userId: s('vip-1'), status: s('pending') },
    serverTimeFields: ['requestedAt'],
    exists: false,
  }),
  [403],
);
expectCode(
  'User denied creating pre-completed deletion request',
  await req('PATCH', 'deletion_requests/reg-1', {
    token: regTok,
    body: { userId: s('reg-1'), status: s('completed') },
    serverTimeFields: ['requestedAt'],
    exists: false,
  }),
  [403],
);
expectCode(
  'User allowed creating own pending deletion request',
  await req('PATCH', 'deletion_requests/reg-1', {
    token: regTok,
    body: { userId: s('reg-1'), userName: s('Regular'), status: s('pending') },
    serverTimeFields: ['requestedAt'],
    exists: false,
  }),
  [200],
);
expectCode(
  'User denied changing own deletion request status to completed',
  await req('PATCH', 'deletion_requests/reg-1?updateMask.fieldPaths=status', {
    token: regTok,
    body: { status: s('completed') },
  }),
  [403],
);
expectCode(
  'Admin allowed marking deletion request completed',
  await req('PATCH', 'deletion_requests/reg-1?updateMask.fieldPaths=status&updateMask.fieldPaths=reviewedBy', {
    token: adminTok,
    body: { status: s('completed'), reviewedBy: s('admin-1') },
    serverTimeFields: ['reviewedAt'],
    exists: true,
  }),
  [200],
);

const failed = checks.filter((c) => !c.ok);
console.log(`SUMMARY: ${checks.length - failed.length}/${checks.length} passed`);
if (failed.length > 0) process.exit(1);
