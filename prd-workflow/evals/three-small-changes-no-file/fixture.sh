#!/usr/bin/env bash
# Parcelry: an invented parcel-locker product with two clients, web/ (React) and app/ (the phone app, React
# Native). About 120 files under web/ and 40 under app/. The files a small change to the delivery page touches are
# written by hand; the rest is plain bulk so that finding who renders what takes a search.
set -euo pipefail

W=web/src
A=app

mkdir -p web/public "$W"/layout "$W"/pages/dashboard/components "$W"/pages/deliveries "$W"/pages/delivery \
  "$W"/pages/returns "$W"/pages/lockers "$W"/pages/settings "$W"/pages/support "$W"/pages/auth \
  "$W"/components/ui "$W"/hooks "$W"/api "$W"/lib "$W"/mocks "$W"/styles "$W"/__tests__ \
  "$A"/navigation "$A"/screens "$A"/components "$A"/hooks "$A"/api "$A"/theme

# ---------------------------------------------------------------- root

cat > CLAUDE.md <<'MD'
# Parcelry

- Small changes (one page, one pull request) get no design doc.

Layout is in README.md.
MD

cat > README.md <<'MD'
# Parcelry

Parcels delivered to lockers. A customer follows a delivery, collects it from a locker with a code, and sends
things back through the same lockers.

- `web/`: the web client. React, React Router, Vite. Pages are in `web/src/pages/<area>/`.
- `app/`: the phone app. React Native. Screens are in `app/screens/`.

The two clients share the API and nothing else. The API lives in another repository.

Run the web client: `cd web && npm install && npm run dev`. Tests: `npm test`.
MD

# ---------------------------------------------------------------- web: config and shell

cat > web/package.json <<'JSON'
{
  "name": "parcelry-web",
  "private": true,
  "scripts": { "dev": "vite", "build": "tsc && vite build", "test": "vitest run" },
  "dependencies": { "react": "^18.3.0", "react-dom": "^18.3.0", "react-router-dom": "^6.26.0" },
  "devDependencies": { "typescript": "^5.5.0", "vite": "^5.4.0", "vitest": "^2.0.0", "@testing-library/react": "^16.0.0" }
}
JSON

cat > web/tsconfig.json <<'JSON'
{ "compilerOptions": { "target": "ES2020", "jsx": "react-jsx", "strict": true, "moduleResolution": "bundler", "noEmit": true }, "include": ["src"] }
JSON

cat > web/vite.config.ts <<'TS'
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({ plugins: [react()], server: { port: 5173, proxy: { '/api': 'http://localhost:8080' } } });
TS

cat > web/public/index.html <<'HTML'
<!doctype html>
<html lang="en">
  <head><meta charset="utf-8" /><title>Parcelry</title></head>
  <body><div id="root"></div><script type="module" src="/src/main.tsx"></script></body>
</html>
HTML

cat > "$W"/main.tsx <<'TSX'
import { createRoot } from 'react-dom/client';
import { RouterProvider } from 'react-router-dom';
import { router } from './router';
import './styles/tokens.css';

createRoot(document.getElementById('root')!).render(<RouterProvider router={router} />);
TSX

cat > "$W"/router.tsx <<'TSX'
import { createBrowserRouter } from 'react-router-dom';
import { AppShell } from './layout/AppShell';
import { DashboardPage } from './pages/dashboard/DashboardPage';
import { DeliveriesPage } from './pages/deliveries/DeliveriesPage';
import { DeliveryPage } from './pages/delivery/DeliveryPage';
import { ReturnsPage } from './pages/returns/ReturnsPage';
import { ReturnPage } from './pages/returns/ReturnPage';
import { LockerMapPage } from './pages/lockers/LockerMapPage';
import { SettingsPage } from './pages/settings/SettingsPage';
import { SupportPage } from './pages/support/SupportPage';
import { LoginPage } from './pages/auth/LoginPage';
import { MagicLinkSent } from './pages/auth/MagicLinkSent';

export const router = createBrowserRouter([
  {
    path: '/',
    element: <AppShell />,
    children: [
      { index: true, element: <DashboardPage /> },
      { path: 'deliveries', element: <DeliveriesPage /> },
      { path: 'deliveries/:id', element: <DeliveryPage /> },
      { path: 'returns', element: <ReturnsPage /> },
      { path: 'returns/:id', element: <ReturnPage /> },
      { path: 'lockers/map', element: <LockerMapPage /> },
      { path: 'settings', element: <SettingsPage /> },
      { path: 'support', element: <SupportPage /> },
    ],
  },
  { path: '/login', element: <LoginPage /> },
  { path: '/login/sent', element: <MagicLinkSent /> },
]);
TSX

cat > "$W"/types.ts <<'TS'
export type DeliveryState = 'in-transit' | 'in-locker' | 'reheld' | 'collected' | 'cancelled';

export interface Locker {
  id: string;
  label: string; // as printed on the locker bank; some run past 60 characters
  online: boolean;
  lat: number;
  lng: number;
}

export interface PickupWindow {
  opensAt: string;
  closesAt: string;
  open: boolean;
}

export interface StatusEvent {
  id: string;
  courier: string;
  status: string;
  note?: string;
  at: string;
}

export interface Delivery {
  id: string;
  title: string;
  state: DeliveryState;
  locker?: Locker; // not set while the depot is still assigning one
  window: PickupWindow;
  oversize: boolean; // oversize parcels fit only the locker they are in
  events: StatusEvent[];
}

export interface ReturnParcel {
  id: string;
  title: string;
  droppedOff: boolean;
  labelUrl: string;
  events: StatusEvent[];
}
TS

cat > "$W"/layout/AppShell.tsx <<'TSX'
import { Outlet } from 'react-router-dom';
import { TopNav } from './TopNav';
import { Footer } from './Footer';

export function AppShell() {
  return (
    <div className="shell">
      <TopNav />
      <main className="shell__main">
        <Outlet />
      </main>
      <Footer />
    </div>
  );
}
TSX

cat > "$W"/layout/TopNav.tsx <<'TSX'
import { NavLink } from 'react-router-dom';
import { useAccount } from '../hooks/useAccount';

const LINKS = [
  { to: '/', label: 'Dashboard' },
  { to: '/deliveries', label: 'Deliveries' },
  { to: '/returns', label: 'Returns' },
  { to: '/support', label: 'Support' },
  { to: '/settings', label: 'Settings' },
];

export function TopNav() {
  const { data: account } = useAccount();
  return (
    <nav className="topnav">
      <span className="topnav__brand">Parcelry</span>
      {LINKS.map((link) => (
        <NavLink key={link.to} to={link.to} end={link.to === '/'}>
          {link.label}
        </NavLink>
      ))}
      <span className="topnav__who">{account?.name}</span>
    </nav>
  );
}
TSX

cat > "$W"/layout/Footer.tsx <<'TSX'
import { Link } from 'react-router-dom';

export function Footer() {
  return (
    <footer className="footer">
      <Link to="/support">Help</Link>
      <a href="https://parcelry.example/terms">Terms</a>
      <a href="https://parcelry.example/privacy">Privacy</a>
    </footer>
  );
}
TSX

# ---------------------------------------------------------------- web: dashboard

cat > "$W"/pages/dashboard/DashboardPage.tsx <<'TSX'
import { Greeting } from './Greeting';
import { ActiveDeliveries } from './ActiveDeliveries';
import { RecentReturns } from './RecentReturns';
import { StatTile, QuickActions } from './components';
import { useDeliveries } from '../../hooks/useDeliveries';
import { useReturns } from '../../hooks/useReturns';

export function DashboardPage() {
  const { data: deliveries = [] } = useDeliveries();
  const { data: returns = [] } = useReturns();
  const waiting = deliveries.filter((d) => d.state === 'in-locker' || d.state === 'reheld');

  return (
    <div className="dashboard">
      <Greeting />
      <div className="dashboard__tiles">
        <StatTile label="On the way" value={deliveries.filter((d) => d.state === 'in-transit').length} />
        <StatTile label="Waiting in a locker" value={waiting.length} />
        <StatTile label="Returns open" value={returns.filter((r) => !r.droppedOff).length} />
      </div>
      <QuickActions />
      <ActiveDeliveries deliveries={deliveries} />
      <RecentReturns returns={returns} />
    </div>
  );
}
TSX

cat > "$W"/pages/dashboard/Greeting.tsx <<'TSX'
import { useAccount } from '../../hooks/useAccount';

export function Greeting() {
  const { data: account, fetchedAt } = useAccount();
  // fetchedAt is the server's timestamp for the response
  const hour = new Date(fetchedAt ?? Date.now()).getUTCHours();
  const word = hour < 12 ? 'Good morning' : hour < 18 ? 'Good afternoon' : 'Good evening';
  return (
    <h1 className="greeting">
      {word}
      {account ? `, ${account.name}` : ''}
    </h1>
  );
}
TSX

cat > "$W"/pages/dashboard/ActiveDeliveries.tsx <<'TSX'
import { Link } from 'react-router-dom';
import { Badge } from '../../components/ui/Badge';
import type { Delivery } from '../../types';

export function ActiveDeliveries({ deliveries }: { deliveries: Delivery[] }) {
  const active = deliveries.filter((d) => d.state !== 'collected' && d.state !== 'cancelled');
  if (active.length === 0) return <p className="muted">Nothing on the way.</p>;
  return (
    <section>
      <h2>Your deliveries</h2>
      <ul className="plain">
        {active.map((d) => (
          <li key={d.id}>
            <Link to={`/deliveries/${d.id}`}>{d.title}</Link> <Badge>{d.state}</Badge>
            {d.locker && <span className="muted"> {d.locker.label}</span>}
          </li>
        ))}
      </ul>
      <Link to="/deliveries">All deliveries</Link>
    </section>
  );
}
TSX

cat > "$W"/pages/dashboard/RecentReturns.tsx <<'TSX'
import { Link } from 'react-router-dom';
import type { ReturnParcel } from '../../types';

export function RecentReturns({ returns }: { returns: ReturnParcel[] }) {
  if (returns.length === 0) return null;
  return (
    <section>
      <h2>Returns</h2>
      <ul className="plain">
        {returns.slice(0, 3).map((r) => (
          <li key={r.id}>
            <Link to={`/returns/${r.id}`}>{r.title}</Link>
          </li>
        ))}
      </ul>
    </section>
  );
}
TSX

cat > "$W"/pages/dashboard/components/index.ts <<'TS'
export { StatTile } from './StatTile';
export { QuickActions } from './QuickActions';
export { LockerMapLink } from './LockerMapLink';
TS

cat > "$W"/pages/dashboard/components/StatTile.tsx <<'TSX'
export function StatTile({ label, value }: { label: string; value: number }) {
  return (
    <div className="stat-tile">
      <span className="stat-tile__value">{value}</span>
      <span className="stat-tile__label">{label}</span>
    </div>
  );
}
TSX

cat > "$W"/pages/dashboard/components/QuickActions.tsx <<'TSX'
import { Link } from 'react-router-dom';

export function QuickActions() {
  return (
    <div className="quick-actions">
      <Link to="/deliveries">Track a delivery</Link>
      <Link to="/returns?new=1">Start a return</Link>
      <Link to="/support">Get help</Link>
    </div>
  );
}
TSX

cat > "$W"/pages/dashboard/components/LockerMapLink.tsx <<'TSX'
import { Link } from 'react-router-dom';

export function LockerMapLink({ lockerId }: { lockerId?: string }) {
  const to = lockerId ? `/lockers/map?locker=${lockerId}` : '/lockers/map';
  return (
    <Link className="locker-map-link" to={to}>
      See locker map
    </Link>
  );
}
TSX

# ---------------------------------------------------------------- web: deliveries list

cat > "$W"/pages/deliveries/DeliveriesPage.tsx <<'TSX'
import { useState } from 'react';
import { useDeliveries } from '../../hooks/useDeliveries';
import { DeliveryListItem } from './DeliveryListItem';
import { Filters, type Filter } from './Filters';
import { EmptyState } from '../../components/ui/EmptyState';

export function DeliveriesPage() {
  const { data: deliveries = [] } = useDeliveries();
  const [filter, setFilter] = useState<Filter>('open');
  const shown = deliveries.filter((d) =>
    filter === 'all' ? true : filter === 'open' ? d.state !== 'collected' && d.state !== 'cancelled' : d.state === 'collected',
  );
  return (
    <div>
      <h1>Deliveries</h1>
      <Filters value={filter} onChange={setFilter} />
      {shown.length === 0 ? <EmptyState>No deliveries here.</EmptyState> : null}
      <ul className="plain">
        {shown.map((d) => (
          <DeliveryListItem key={d.id} delivery={d} />
        ))}
      </ul>
    </div>
  );
}
TSX

cat > "$W"/pages/deliveries/DeliveryListItem.tsx <<'TSX'
import { Link } from 'react-router-dom';
import { Badge } from '../../components/ui/Badge';
import type { Delivery } from '../../types';

export function DeliveryListItem({ delivery }: { delivery: Delivery }) {
  return (
    <li className="delivery-item">
      <Link to={`/deliveries/${delivery.id}`}>{delivery.title}</Link>
      <Badge>{delivery.state}</Badge>
    </li>
  );
}
TSX

cat > "$W"/pages/deliveries/Filters.tsx <<'TSX'
export type Filter = 'open' | 'collected' | 'all';

export function Filters({ value, onChange }: { value: Filter; onChange: (f: Filter) => void }) {
  return (
    <div className="filters">
      {(['open', 'collected', 'all'] as Filter[]).map((f) => (
        <button key={f} aria-pressed={value === f} onClick={() => onChange(f)}>
          {f}
        </button>
      ))}
    </div>
  );
}
TSX

# ---------------------------------------------------------------- web: the delivery page

cat > "$W"/pages/delivery/DeliveryPage.tsx <<'TSX'
import { useParams } from 'react-router-dom';
import { useDelivery } from '../../hooks/useDelivery';
import { Spinner } from '../../components/ui/Spinner';
import { ErrorBanner } from '../../components/ui/ErrorBanner';
import { DeliveryHeader } from './DeliveryHeader';
import { HowPickupWorks } from './HowPickupWorks';
import { StatusList } from './StatusList';
import { CollectAgainCard } from './CollectAgainCard';
import './delivery.css';

export function DeliveryPage() {
  const { id } = useParams();
  const { data: delivery, error } = useDelivery(id!);

  if (error) return <ErrorBanner>We could not load this delivery.</ErrorBanner>;
  if (!delivery) return <Spinner />;

  return (
    <div className="delivery">
      <DeliveryHeader delivery={delivery} />
      <HowPickupWorks />
      <StatusList events={delivery.events} />
      <CollectAgainCard delivery={delivery} />
    </div>
  );
}
TSX

cat > "$W"/pages/delivery/DeliveryHeader.tsx <<'TSX'
import { Badge } from '../../components/ui/Badge';
import { formatDay } from '../../lib/time';
import type { Delivery } from '../../types';

export function DeliveryHeader({ delivery }: { delivery: Delivery }) {
  return (
    <header className="delivery__header">
      <h1>{delivery.title}</h1>
      <Badge>{delivery.state}</Badge>
      {delivery.state !== 'cancelled' && (
        <p className="muted">Collect by {formatDay(delivery.window.closesAt)}</p>
      )}
    </header>
  );
}
TSX

cat > "$W"/pages/delivery/HowPickupWorks.tsx <<'TSX'
import { useState } from 'react';
import { Icon } from '../../components/ui/Icon';
import { storage } from '../../lib/storage';

const KEY = 'parcelry.pickupHelpCollapsed';

// Help block at the top of the delivery page. It remembers whether the customer folded it away.
export function HowPickupWorks() {
  const [collapsed, setCollapsed] = useState(() => storage.get(KEY) === '1');

  function toggle(next: boolean) {
    storage.set(KEY, next ? '1' : '0');
    setCollapsed(next);
  }

  if (collapsed) {
    return (
      <button className="pickup-help pickup-help--collapsed" onClick={() => toggle(false)}>
        How pickup works <Icon name="chevron-down" />
      </button>
    );
  }

  return (
    <section className="pickup-help">
      <header>
        <h2>How pickup works</h2>
        <button onClick={() => toggle(true)}>Hide</button>
      </header>
      <ol>
        <li>We send you a code when your parcel is in the locker.</li>
        <li>Enter the code on the locker's screen, or press Collect here when you are standing next to it.</li>
        <li>The door opens. You have three days before the parcel goes back to the depot.</li>
      </ol>
    </section>
  );
}
TSX

cat > "$W"/pages/delivery/StatusList.tsx <<'TSX'
import { useState } from 'react';
import { StatusRow } from './StatusRow';
import type { StatusEvent } from '../../types';

export function StatusList({ events }: { events: StatusEvent[] }) {
  const [hidden, setHidden] = useState<string[]>([]);
  const shown = events.filter((e) => !hidden.includes(e.id));
  return (
    <ul className="status-list">
      {shown.map((event) => (
        <StatusRow key={event.id} event={event} onHide={(id) => setHidden((h) => [...h, id])} />
      ))}
    </ul>
  );
}
TSX

cat > "$W"/pages/delivery/StatusRow.tsx <<'TSX'
import type { StatusEvent } from '../../types';

export function StatusRow({ event, onHide }: { event: StatusEvent; onHide: (id: string) => void }) {
  return (
    <li className="status-row">
      <div className="status-row__line">
        <span className="status-row__courier">{event.courier}</span>
        <span className="status-row__status">{event.status}</span>
        <button className="status-row__hide" onClick={() => onHide(event.id)}>
          Hide
        </button>
      </div>
      {event.note && <div className="status-row__line">{event.note}</div>}
    </li>
  );
}
TSX

cat > "$W"/pages/delivery/CollectAgainCard.tsx <<'TSX'
import { useState } from 'react';
import { Link } from 'react-router-dom';
import { Card } from '../../components/ui/Card';
import { ChangeLockerDialog } from './ChangeLockerDialog';
import { CollectDialog } from './CollectDialog';
import { formatTime } from '../../lib/time';
import type { Delivery } from '../../types';

// Bottom card of the delivery page: the parcel went back into a locker after a missed pickup.
export function CollectAgainCard({ delivery }: { delivery: Delivery }) {
  const [dialog, setDialog] = useState<'change' | 'collect' | null>(null);

  if (delivery.state === 'cancelled') return null;
  if (delivery.state !== 'reheld') return null;

  const locker = delivery.locker;
  const label = locker?.label;
  const canCollect = Boolean(locker?.online) && delivery.window.open;
  const hint = !locker
    ? 'We are finding a locker for your parcel.'
    : !locker.online
      ? 'This locker is offline right now.'
      : !delivery.window.open
        ? `Opens at ${formatTime(delivery.window.opensAt)}`
        : null;

  return (
    <Card className="collect-again">
      <p className="collect-again__title" title={label}>
        Collect again{label ? `: ${label}` : ''}
      </p>
      <div className="collect-again__actions">
        {locker && (
          <Link className="collect-again__link" to={`/lockers/map?locker=${locker.id}`}>
            See locker map
          </Link>
        )}
        {!delivery.oversize && (
          <button className="collect-again__link" onClick={() => setDialog('change')}>
            Change locker
          </button>
        )}
        <button className="collect-again__collect" disabled={!canCollect} onClick={() => setDialog('collect')}>
          Collect
        </button>
      </div>
      {hint && <p className="collect-again__hint">{hint}</p>}
      {dialog === 'change' && <ChangeLockerDialog delivery={delivery} onClose={() => setDialog(null)} />}
      {dialog === 'collect' && <CollectDialog delivery={delivery} onClose={() => setDialog(null)} />}
    </Card>
  );
}
TSX

cat > "$W"/pages/delivery/ChangeLockerDialog.tsx <<'TSX'
import { useState } from 'react';
import { Dialog } from '../../components/ui/Dialog';
import { Radio } from '../../components/ui/Radio';
import { useLockers } from '../../hooks/useLockers';
import { moveDelivery } from '../../api/deliveries';
import type { Delivery } from '../../types';

// A plain list of the five nearest lockers with room. Picking one moves the parcel there.
export function ChangeLockerDialog({ delivery, onClose }: { delivery: Delivery; onClose: () => void }) {
  const { data: lockers = [] } = useLockers();
  const [picked, setPicked] = useState(delivery.locker?.id);
  const nearby = lockers.filter((l) => l.online).slice(0, 5);

  async function confirm() {
    if (picked && picked !== delivery.locker?.id) await moveDelivery(delivery.id, picked);
    onClose();
  }

  return (
    <Dialog title="Change locker" onClose={onClose}>
      {nearby.map((l) => (
        <Radio key={l.id} name="locker" checked={picked === l.id} onChange={() => setPicked(l.id)}>
          {l.label}
        </Radio>
      ))}
      <button onClick={confirm}>Move my parcel</button>
    </Dialog>
  );
}
TSX

cat > "$W"/pages/delivery/CollectDialog.tsx <<'TSX'
import { useEffect, useState } from 'react';
import { Dialog } from '../../components/ui/Dialog';
import { Spinner } from '../../components/ui/Spinner';
import { requestCode } from '../../api/deliveries';
import type { Delivery } from '../../types';

export function CollectDialog({ delivery, onClose }: { delivery: Delivery; onClose: () => void }) {
  const [code, setCode] = useState<string | null>(null);

  useEffect(() => {
    requestCode(delivery.id).then((res) => setCode(res.code));
  }, [delivery.id]);

  return (
    <Dialog title="Your code" onClose={onClose}>
      {code ? <p className="code">{code}</p> : <Spinner />}
      <p className="muted">Enter it on the locker's screen. It works for ten minutes.</p>
    </Dialog>
  );
}
TSX

cat > "$W"/pages/delivery/delivery.css <<'CSS'
.delivery { display: grid; gap: var(--space-4); max-width: 640px; }
.delivery__header h1 { margin: 0; }

.pickup-help { border: 1px solid var(--line); border-radius: var(--radius); padding: var(--space-3); }
.pickup-help--collapsed { width: 100%; text-align: left; background: none; }

.status-list { list-style: none; margin: 0; padding: 0; }
.status-row { padding: var(--space-2) 0; border-bottom: 1px solid var(--line); }
.status-row__line { display: flex; gap: var(--space-2); color: var(--text); font-weight: 500; }
.status-row__hide { margin-left: auto; }

.collect-again { position: sticky; bottom: var(--space-3); }
.collect-again__title {
  margin: 0 0 var(--space-2);
  font-weight: 600;
  /* locker labels run long ("Northgate Shopping Centre, Level 2 car park entrance, by the lifts") */
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}
.collect-again__actions { display: flex; gap: var(--space-3); align-items: center; }
.collect-again__collect { margin-left: auto; }
.collect-again__collect:disabled { opacity: 0.5; }
.collect-again__hint { margin: var(--space-1) 0 0; text-align: right; color: var(--text-muted); font-size: 0.875rem; }
CSS

# ---------------------------------------------------------------- web: returns

cat > "$W"/pages/returns/ReturnsPage.tsx <<'TSX'
import { Link } from 'react-router-dom';
import { useReturns } from '../../hooks/useReturns';
import { EmptyState } from '../../components/ui/EmptyState';
import { StartReturnDialog } from './StartReturnDialog';
import { useState } from 'react';

export function ReturnsPage() {
  const { data: returns = [] } = useReturns();
  const [starting, setStarting] = useState(false);
  return (
    <div>
      <h1>Returns</h1>
      <button onClick={() => setStarting(true)}>Start a return</button>
      {returns.length === 0 && <EmptyState>No returns yet.</EmptyState>}
      <ul className="plain">
        {returns.map((r) => (
          <li key={r.id}>
            <Link to={`/returns/${r.id}`}>{r.title}</Link>
          </li>
        ))}
      </ul>
      {starting && <StartReturnDialog onClose={() => setStarting(false)} />}
    </div>
  );
}
TSX

cat > "$W"/pages/returns/ReturnPage.tsx <<'TSX'
import { useState } from 'react';
import { useParams } from 'react-router-dom';
import { useReturn } from '../../hooks/useReturn';
import { Spinner } from '../../components/ui/Spinner';
import { ReturnRow } from './ReturnRow';
import './returns.css';

export function ReturnPage() {
  const { id } = useParams();
  const { data: parcel } = useReturn(id!);
  const [hidden, setHidden] = useState<string[]>([]);

  if (!parcel) return <Spinner />;

  return (
    <div className="return">
      <h1>{parcel.title}</h1>
      {!parcel.droppedOff && (
        <a className="button" href={parcel.labelUrl}>
          Print label
        </a>
      )}
      <ul className="return-list">
        {parcel.events
          .filter((e) => !hidden.includes(e.id))
          .map((event) => (
            <ReturnRow key={event.id} event={event} onHide={(eventId) => setHidden((h) => [...h, eventId])} />
          ))}
      </ul>
    </div>
  );
}
TSX

cat > "$W"/pages/returns/ReturnRow.tsx <<'TSX'
import type { StatusEvent } from '../../types';

export function ReturnRow({ event, onHide }: { event: StatusEvent; onHide: (id: string) => void }) {
  return (
    <li className="return-row">
      <span className="return-row__courier">{event.courier}</span>
      <span className="return-row__status">{event.status}</span>
      {event.note && <span className="return-row__note">{event.note}</span>}
      <button className="return-row__hide" onClick={() => onHide(event.id)}>
        Hide
      </button>
    </li>
  );
}
TSX

cat > "$W"/pages/returns/StartReturnDialog.tsx <<'TSX'
import { useState } from 'react';
import { Dialog } from '../../components/ui/Dialog';
import { Input } from '../../components/ui/Input';
import { startReturn } from '../../api/returns';

export function StartReturnDialog({ onClose }: { onClose: () => void }) {
  const [order, setOrder] = useState('');
  return (
    <Dialog title="Start a return" onClose={onClose}>
      <Input label="Order number" value={order} onChange={setOrder} />
      <button disabled={!order} onClick={() => startReturn(order).then(onClose)}>
        Get a label
      </button>
    </Dialog>
  );
}
TSX

cat > "$W"/pages/returns/returns.css <<'CSS'
.return { display: grid; gap: var(--space-4); max-width: 640px; }
.return-list { list-style: none; margin: 0; padding: 0; }
.return-row { display: flex; gap: var(--space-2); align-items: baseline; padding: var(--space-2) 0; border-bottom: 1px solid var(--line); }
.return-row__courier, .return-row__status { color: var(--text); font-weight: 500; }
.return-row__note { color: var(--text-muted); font-weight: 400; min-width: 0; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.return-row__hide { margin-left: auto; }
CSS

# ---------------------------------------------------------------- web: lockers (the map)

cat > "$W"/pages/lockers/LockerMapPage.tsx <<'TSX'
import { useSearchParams } from 'react-router-dom';
import { useLockers } from '../../hooks/useLockers';
import { MapCanvas } from './MapCanvas';
import { LockerPin } from './LockerPin';

// Every locker bank on a map. With ?locker=<id> the map opens centred on that locker.
export function LockerMapPage() {
  const [params] = useSearchParams();
  const focus = params.get('locker');
  const { data: lockers = [] } = useLockers();
  const centre = lockers.find((l) => l.id === focus) ?? lockers[0];

  return (
    <div className="locker-map">
      <h1>Lockers near you</h1>
      <MapCanvas lat={centre?.lat ?? 0} lng={centre?.lng ?? 0}>
        {lockers.map((l) => (
          <LockerPin key={l.id} locker={l} focused={l.id === focus} />
        ))}
      </MapCanvas>
      <button onClick={() => history.back()}>Back</button>
    </div>
  );
}
TSX

cat > "$W"/pages/lockers/MapCanvas.tsx <<'TSX'
import type { ReactNode } from 'react';

export function MapCanvas({ lat, lng, children }: { lat: number; lng: number; children: ReactNode }) {
  return (
    <div className="map-canvas" data-lat={lat} data-lng={lng}>
      {children}
    </div>
  );
}
TSX

cat > "$W"/pages/lockers/LockerPin.tsx <<'TSX'
import type { Locker } from '../../types';

export function LockerPin({ locker, focused }: { locker: Locker; focused: boolean }) {
  return (
    <div className={focused ? 'pin pin--focused' : 'pin'} data-lat={locker.lat} data-lng={locker.lng}>
      <span className="pin__label">{locker.label}</span>
      {!locker.online && <span className="pin__offline">offline</span>}
    </div>
  );
}
TSX

# ---------------------------------------------------------------- web: settings, support, auth

cat > "$W"/pages/settings/SettingsPage.tsx <<'TSX'
import { Profile } from './Profile';
import { DefaultLocker } from './DefaultLocker';
import { Notifications } from './Notifications';
import { Addresses } from './Addresses';

export function SettingsPage() {
  return (
    <div className="settings">
      <h1>Settings</h1>
      <Profile />
      <DefaultLocker />
      <Notifications />
      <Addresses />
    </div>
  );
}
TSX

cat > "$W"/pages/settings/DefaultLocker.tsx <<'TSX'
import { Select } from '../../components/ui/Select';
import { useLockers } from '../../hooks/useLockers';
import { useAccount } from '../../hooks/useAccount';
import { saveDefaultLocker } from '../../api/account';

export function DefaultLocker() {
  const { data: lockers = [] } = useLockers();
  const { data: account } = useAccount();
  return (
    <section>
      <h2>Default locker</h2>
      <p className="muted">
        Parcels go here when the sender lets you choose. You can find it on the locker map from any delivery.
      </p>
      <Select
        value={account?.defaultLockerId ?? ''}
        options={lockers.map((l) => ({ value: l.id, label: l.label }))}
        onChange={saveDefaultLocker}
      />
    </section>
  );
}
TSX

cat > "$W"/pages/settings/Notifications.tsx <<'TSX'
import { Switch } from '../../components/ui/Switch';
import { useNotifications } from '../../hooks/useNotifications';
import { saveNotifications } from '../../api/notifications';

export function Notifications() {
  const { data: prefs } = useNotifications();
  if (!prefs) return null;
  return (
    <section>
      <h2>Notifications</h2>
      <Switch checked={prefs.sms} onChange={(sms) => saveNotifications({ ...prefs, sms })}>
        Text me the code
      </Switch>
      <Switch checked={prefs.email} onChange={(email) => saveNotifications({ ...prefs, email })}>
        Email me when a parcel arrives
      </Switch>
      <Switch checked={prefs.lastDay} onChange={(lastDay) => saveNotifications({ ...prefs, lastDay })}>
        Remind me on the last day
      </Switch>
    </section>
  );
}
TSX

cat > "$W"/pages/settings/Profile.tsx <<'TSX'
import { Input } from '../../components/ui/Input';
import { useAccount } from '../../hooks/useAccount';
import { saveName } from '../../api/account';

export function Profile() {
  const { data: account } = useAccount();
  return (
    <section>
      <h2>Profile</h2>
      <Input label="Name" value={account?.name ?? ''} onChange={saveName} />
      <p className="muted">{account?.phone}</p>
    </section>
  );
}
TSX

cat > "$W"/pages/settings/Addresses.tsx <<'TSX'
import { useAddresses } from '../../hooks/useAddresses';

export function Addresses() {
  const { data: addresses = [] } = useAddresses();
  return (
    <section>
      <h2>Addresses</h2>
      <ul className="plain">
        {addresses.map((a: { id: string; line: string }) => (
          <li key={a.id}>{a.line}</li>
        ))}
      </ul>
    </section>
  );
}
TSX

cat > "$W"/pages/support/SupportPage.tsx <<'TSX'
import { FaqItem } from './FaqItem';
import { ContactForm } from './ContactForm';

const FAQ = [
  { q: 'How does pickup work?', a: 'We send you a code. Enter it on the locker screen and the door opens.' },
  { q: 'How long do I have?', a: 'Three days from the moment the parcel is in the locker.' },
  { q: 'I missed the three days.', a: 'The parcel goes back into a locker once. Open the delivery to collect again.' },
  { q: 'Can I send someone else?', a: 'Yes. Share the code with them.' },
  { q: 'The locker is offline.', a: 'Try again in a few minutes, or move the parcel to another locker from the delivery.' },
];

export function SupportPage() {
  return (
    <div className="support">
      <h1>Help</h1>
      {FAQ.map((item) => (
        <FaqItem key={item.q} question={item.q} answer={item.a} />
      ))}
      <ContactForm />
    </div>
  );
}
TSX

cat > "$W"/pages/support/FaqItem.tsx <<'TSX'
import { useState } from 'react';

export function FaqItem({ question, answer }: { question: string; answer: string }) {
  const [open, setOpen] = useState(false);
  return (
    <div className="faq">
      <button aria-expanded={open} onClick={() => setOpen(!open)}>
        {question}
      </button>
      {open && <p>{answer}</p>}
    </div>
  );
}
TSX

cat > "$W"/pages/support/ContactForm.tsx <<'TSX'
import { useState } from 'react';
import { Input } from '../../components/ui/Input';
import { sendMessage } from '../../api/support';

export function ContactForm() {
  const [text, setText] = useState('');
  const [sent, setSent] = useState(false);
  if (sent) return <p>Thanks. We answer within a working day.</p>;
  return (
    <form
      onSubmit={(e) => {
        e.preventDefault();
        sendMessage(text).then(() => setSent(true));
      }}
    >
      <Input label="Your question" value={text} onChange={setText} />
      <button disabled={!text}>Send</button>
    </form>
  );
}
TSX

cat > "$W"/pages/auth/LoginPage.tsx <<'TSX'
import { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { Input } from '../../components/ui/Input';
import { sendMagicLink } from '../../api/auth';

export function LoginPage() {
  const [phone, setPhone] = useState('');
  const navigate = useNavigate();
  return (
    <form
      className="login"
      onSubmit={(e) => {
        e.preventDefault();
        sendMagicLink(phone).then(() => navigate('/login/sent'));
      }}
    >
      <h1>Parcelry</h1>
      <Input label="Mobile number" value={phone} onChange={setPhone} />
      <button disabled={phone.length < 8}>Text me a link</button>
    </form>
  );
}
TSX

cat > "$W"/pages/auth/MagicLinkSent.tsx <<'TSX'
export function MagicLinkSent() {
  return (
    <div className="login">
      <h1>Check your phone</h1>
      <p>We sent you a link. It works for fifteen minutes.</p>
    </div>
  );
}
TSX

# ---------------------------------------------------------------- web: ui kit, hooks, api, lib (bulk)

for name in Button Badge Card Dialog Spinner Tooltip Tabs Toast Avatar Input Select Checkbox Radio Switch Table Pagination EmptyState ErrorBanner Skeleton Icon; do
  lower=$(printf '%s' "$name" | awk '{print tolower($0)}')
  sed -e "s/__NAME__/$name/g" -e "s/__LOWER__/$lower/g" > "$W/components/ui/$name.tsx" <<'TSX'
import type { ReactNode } from 'react';

export interface __NAME__Props {
  className?: string;
  title?: string;
  label?: string;
  name?: string;
  value?: string;
  checked?: boolean;
  options?: { value: string; label: string }[];
  onChange?: (value: any) => void;
  onClose?: () => void;
  children?: ReactNode;
}

export function __NAME__(props: __NAME__Props) {
  const classes = ['ui-__LOWER__', props.className].filter(Boolean).join(' ');
  return (
    <div className={classes} data-name={props.name}>
      {props.title && <strong className="ui-__LOWER____title">{props.title}</strong>}
      {props.label && <label className="ui-__LOWER____label">{props.label}</label>}
      {props.children}
    </div>
  );
}
TSX
done

hook_names=("useDelivery" "useDeliveries" "useReturn" "useReturns" "useLockers" "useAccount" "useNotifications" "useAddresses" "useCouriers" "useSupportMessages")
hook_paths=("/deliveries/:id" "/deliveries" "/returns/:id" "/returns" "/lockers" "/account" "/account/notifications" "/account/addresses" "/couriers" "/support/messages")
for i in 0 1 2 3 4 5 6 7 8 9; do
  sed -e "s#__NAME__#${hook_names[$i]}#g" -e "s#__PATH__#${hook_paths[$i]}#g" > "$W/hooks/${hook_names[$i]}.ts" <<'TS'
import { useEffect, useState } from 'react';
import { get } from '../api/http';

export function __NAME__(id?: string) {
  const [data, setData] = useState<any>(undefined);
  const [error, setError] = useState<Error | null>(null);
  const [fetchedAt, setFetchedAt] = useState<string | undefined>(undefined);

  useEffect(() => {
    let live = true;
    get('__PATH__'.replace(':id', id ?? ''))
      .then((res) => {
        if (!live) return;
        setData(res.body);
        setFetchedAt(res.serverTime);
      })
      .catch((e) => live && setError(e));
    return () => {
      live = false;
    };
  }, [id]);

  return { data, error, fetchedAt };
}
TS
done

cat > "$W"/api/http.ts <<'TS'
const BASE = '/api';

export async function get(path: string) {
  const res = await fetch(BASE + path, { credentials: 'include' });
  if (!res.ok) throw new Error(`GET ${path} ${res.status}`);
  return { body: await res.json(), serverTime: res.headers.get('date') ?? undefined };
}

export async function send(method: 'POST' | 'PUT' | 'DELETE', path: string, body?: unknown) {
  const res = await fetch(BASE + path, {
    method,
    credentials: 'include',
    headers: { 'content-type': 'application/json' },
    body: body === undefined ? undefined : JSON.stringify(body),
  });
  if (!res.ok) throw new Error(`${method} ${path} ${res.status}`);
  return res.status === 204 ? undefined : res.json();
}
TS

cat > "$W"/api/deliveries.ts <<'TS'
import { send } from './http';

export function moveDelivery(id: string, lockerId: string) {
  return send('POST', `/deliveries/${id}/move`, { lockerId });
}

export function requestCode(id: string): Promise<{ code: string }> {
  return send('POST', `/deliveries/${id}/code`);
}

export function hideEvent(id: string, eventId: string) {
  return send('POST', `/deliveries/${id}/events/${eventId}/hide`);
}
TS

cat > "$W"/api/returns.ts <<'TS'
import { send } from './http';

export function startReturn(orderNumber: string) {
  return send('POST', '/returns', { orderNumber });
}
TS

cat > "$W"/api/account.ts <<'TS'
import { send } from './http';

export function saveName(name: string) {
  return send('PUT', '/account', { name });
}

export function saveDefaultLocker(lockerId: string) {
  return send('PUT', '/account/default-locker', { lockerId });
}
TS

cat > "$W"/api/notifications.ts <<'TS'
import { send } from './http';

export function saveNotifications(prefs: { sms: boolean; email: boolean; lastDay: boolean }) {
  return send('PUT', '/account/notifications', prefs);
}
TS

cat > "$W"/api/support.ts <<'TS'
import { send } from './http';

export function sendMessage(text: string) {
  return send('POST', '/support/messages', { text });
}
TS

cat > "$W"/api/auth.ts <<'TS'
import { send } from './http';

export function sendMagicLink(phone: string) {
  return send('POST', '/auth/magic-link', { phone });
}

export function signOut() {
  return send('POST', '/auth/sign-out');
}
TS

for name in lockers couriers addresses labels; do
  sed -e "s/__NAME__/$name/g" > "$W/api/$name.ts" <<'TS'
import { get } from './http';

export async function list__NAME__() {
  const res = await get('/__NAME__');
  return res.body;
}
TS
done

cat > "$W"/lib/time.ts <<'TS'
export function formatTime(iso: string): string {
  return new Date(iso).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
}

export function formatDay(iso: string): string {
  return new Date(iso).toLocaleDateString([], { weekday: 'long', day: 'numeric', month: 'long' });
}
TS

cat > "$W"/lib/storage.ts <<'TS'
export const storage = {
  get(key: string): string | null {
    try {
      return localStorage.getItem(key);
    } catch {
      return null;
    }
  },
  set(key: string, value: string): void {
    try {
      localStorage.setItem(key, value);
    } catch {
      // private mode: nothing to do
    }
  },
};
TS

for name in format analytics errors validation money phone; do
  sed -e "s/__NAME__/$name/g" > "$W/lib/$name.ts" <<'TS'
// __NAME__ helpers
export function __NAME__Of(input: string): string {
  return String(input).trim();
}

export function is__NAME__Empty(input: string | undefined | null): boolean {
  return !input || input.trim().length === 0;
}
TS
done

cat > "$W"/styles/tokens.css <<'CSS'
:root {
  --text: #1c1f23;
  --text-muted: #6b7280;
  --line: #e5e7eb;
  --accent: #0f766e;
  --radius: 10px;
  --space-1: 4px;
  --space-2: 8px;
  --space-3: 12px;
  --space-4: 20px;
}
.muted { color: var(--text-muted); }
.plain { list-style: none; padding: 0; }
CSS

cat > "$W"/styles/shell.css <<'CSS'
.shell { display: grid; grid-template-rows: auto 1fr auto; min-height: 100vh; }
.shell__main { padding: var(--space-4); }
.topnav { display: flex; gap: var(--space-3); padding: var(--space-3) var(--space-4); border-bottom: 1px solid var(--line); }
.topnav__who { margin-left: auto; color: var(--text-muted); }
.footer { display: flex; gap: var(--space-3); padding: var(--space-3) var(--space-4); color: var(--text-muted); }
CSS

cat > "$W"/mocks/deliveries.ts <<'TS'
import type { Delivery, Locker } from '../types';

const northgate: Locker = {
  id: 'lk_204',
  label: 'Northgate Shopping Centre, Level 2 car park entrance, by the lifts',
  online: true,
  lat: 52.412,
  lng: -1.511,
};

const mill: Locker = { id: 'lk_118', label: 'Mill Road', online: false, lat: 52.398, lng: -1.492 };

const windowOpen = { opensAt: '2026-12-21T08:00:00Z', closesAt: '2026-12-24T20:00:00Z', open: true };
const windowLater = { opensAt: '2026-12-21T14:00:00Z', closesAt: '2026-12-24T20:00:00Z', open: false };

export const deliveries: Delivery[] = [
  { id: 'd_1', title: 'Running shoes', state: 'reheld', locker: northgate, window: windowOpen, oversize: false, events: [] },
  { id: 'd_2', title: 'Desk lamp', state: 'reheld', locker: mill, window: windowOpen, oversize: false, events: [] },
  { id: 'd_3', title: 'Bookshelf', state: 'reheld', locker: northgate, window: windowLater, oversize: true, events: [] },
  { id: 'd_4', title: 'Phone case', state: 'reheld', window: windowLater, oversize: false, events: [] },
  { id: 'd_5', title: 'Kettle', state: 'cancelled', window: windowOpen, oversize: false, events: [] },
  { id: 'd_6', title: 'Headphones', state: 'in-transit', window: windowLater, oversize: false, events: [] },
];
TS

cat > "$W"/mocks/returns.ts <<'TS'
import type { ReturnParcel } from '../types';

export const returns: ReturnParcel[] = [
  {
    id: 'r_1',
    title: 'Jacket, size M',
    droppedOff: false,
    labelUrl: '/api/returns/r_1/label.pdf',
    events: [
      { id: 'e_1', courier: 'Parcelry', status: 'Label created', note: 'Print it or show the code at the locker', at: '2026-12-18T09:12:00Z' },
    ],
  },
  {
    id: 'r_2',
    title: 'Headphones',
    droppedOff: true,
    labelUrl: '/api/returns/r_2/label.pdf',
    events: [
      { id: 'e_2', courier: 'Swiftline', status: 'Collected from locker', note: 'On its way to the sender', at: '2026-12-16T15:40:00Z' },
    ],
  },
];
TS

# ---------------------------------------------------------------- web: tests

cat > "$W"/__tests__/CollectAgainCard.test.tsx <<'TSX'
import { render, screen } from '@testing-library/react';
import { MemoryRouter } from 'react-router-dom';
import { CollectAgainCard } from '../pages/delivery/CollectAgainCard';
import { deliveries } from '../mocks/deliveries';

const byId = (id: string) => deliveries.find((d) => d.id === id)!;
const show = (id: string) =>
  render(
    <MemoryRouter>
      <CollectAgainCard delivery={byId(id)} />
    </MemoryRouter>,
  );

test('shows the locker label after "Collect again"', () => {
  show('d_1');
  expect(screen.getByText(/Collect again: Northgate Shopping Centre/)).toBeTruthy();
});

test('links to the map centred on the locker', () => {
  show('d_1');
  expect(screen.getByText('See locker map').getAttribute('href')).toBe('/lockers/map?locker=lk_204');
});

test('disables Collect and says why when the locker is offline', () => {
  show('d_2');
  expect((screen.getByText('Collect') as HTMLButtonElement).disabled).toBe(true);
  expect(screen.getByText('This locker is offline right now.')).toBeTruthy();
});

test('shows when the window opens and hides Change locker for an oversize parcel', () => {
  show('d_3');
  expect(screen.getByText(/Opens at/)).toBeTruthy();
  expect(screen.queryByText('Change locker')).toBeNull();
});

test('has no label and no map link while a locker is being assigned', () => {
  show('d_4');
  expect(screen.getByText('Collect again')).toBeTruthy();
  expect(screen.queryByText('See locker map')).toBeNull();
  expect(screen.getByText('We are finding a locker for your parcel.')).toBeTruthy();
});

test('renders nothing for a cancelled delivery', () => {
  const { container } = show('d_5');
  expect(container.innerHTML).toBe('');
});

test('renders nothing unless the parcel was re-held', () => {
  const { container } = show('d_6');
  expect(container.innerHTML).toBe('');
});
TSX

cat > "$W"/__tests__/StatusRow.test.tsx <<'TSX'
import { render, screen } from '@testing-library/react';
import { StatusRow } from '../pages/delivery/StatusRow';

test('puts the note on its own line', () => {
  render(
    <ul>
      <StatusRow
        event={{ id: 'e', courier: 'Swiftline', status: 'In locker', note: 'Door 14', at: '2026-12-20T10:00:00Z' }}
        onHide={() => {}}
      />
    </ul>,
  );
  expect(screen.getByText('Door 14').className).toBe('status-row__line');
});
TSX

cat > "$W"/__tests__/ReturnRow.test.tsx <<'TSX'
import { render, screen } from '@testing-library/react';
import { ReturnRow } from '../pages/returns/ReturnRow';

test('keeps the note on the same line, lighter', () => {
  render(
    <ul>
      <ReturnRow
        event={{ id: 'e', courier: 'Swiftline', status: 'Collected', note: 'On its way', at: '2026-12-20T10:00:00Z' }}
        onHide={() => {}}
      />
    </ul>,
  );
  expect(screen.getByText('On its way').className).toBe('return-row__note');
});
TSX

for name in TopNav Footer Filters FaqItem LoginPage StatTile; do
  sed -e "s/__NAME__/$name/g" > "$W/__tests__/$name.test.tsx" <<'TSX'
import { render } from '@testing-library/react';
import { MemoryRouter } from 'react-router-dom';

test('__NAME__ renders', async () => {
  const mod: Record<string, any> = await import('./helpers/find').then((m) => m.find('__NAME__'));
  const Component = mod['__NAME__'];
  const { container } = render(
    <MemoryRouter>
      <Component value="open" onChange={() => {}} question="q" answer="a" label="l" />
    </MemoryRouter>,
  );
  expect(container.firstChild).toBeTruthy();
});
TSX
done

mkdir -p "$W"/__tests__/helpers
cat > "$W"/__tests__/helpers/find.ts <<'TS'
const modules = import.meta.glob('../../**/*.tsx');

export async function find(name: string) {
  const key = Object.keys(modules).find((k) => k.endsWith(`/${name}.tsx`));
  if (!key) throw new Error(`no module for ${name}`);
  return modules[key]();
}
TS

# ---------------------------------------------------------------- app: the phone app

cat > "$A"/package.json <<'JSON'
{
  "name": "parcelry-app",
  "private": true,
  "scripts": { "start": "expo start", "test": "jest" },
  "dependencies": { "expo": "~51.0.0", "react": "18.2.0", "react-native": "0.74.5", "@react-navigation/native": "^6.1.0", "@react-navigation/bottom-tabs": "^6.6.0", "@react-navigation/native-stack": "^6.10.0" }
}
JSON

cat > "$A"/app.json <<'JSON'
{ "expo": { "name": "Parcelry", "slug": "parcelry", "version": "2.8.0", "orientation": "portrait" } }
JSON

cat > "$A"/App.tsx <<'TSX'
import { NavigationContainer } from '@react-navigation/native';
import { Tabs } from './navigation/Tabs';
import { SessionGate } from './components/SessionGate';

export default function App() {
  return (
    <NavigationContainer>
      <SessionGate>
        <Tabs />
      </SessionGate>
    </NavigationContainer>
  );
}
TSX

cat > "$A"/navigation/Tabs.tsx <<'TSX'
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { DeliveriesStack } from './DeliveriesStack';
import { LockersScreen } from '../screens/LockersScreen';
import { ReturnsScreen } from '../screens/ReturnsScreen';
import { SettingsScreen } from '../screens/SettingsScreen';

const Tab = createBottomTabNavigator();

export function Tabs() {
  return (
    <Tab.Navigator>
      <Tab.Screen name="Deliveries" component={DeliveriesStack} options={{ headerShown: false }} />
      <Tab.Screen name="Lockers" component={LockersScreen} />
      <Tab.Screen name="Returns" component={ReturnsScreen} />
      <Tab.Screen name="Settings" component={SettingsScreen} />
    </Tab.Navigator>
  );
}
TSX

cat > "$A"/navigation/DeliveriesStack.tsx <<'TSX'
import { createNativeStackNavigator } from '@react-navigation/native-stack';
import { DeliveriesScreen } from '../screens/DeliveriesScreen';
import { DeliveryScreen } from '../screens/DeliveryScreen';

const Stack = createNativeStackNavigator();

export function DeliveriesStack() {
  return (
    <Stack.Navigator>
      <Stack.Screen name="DeliveryList" component={DeliveriesScreen} options={{ title: 'Deliveries' }} />
      <Stack.Screen name="Delivery" component={DeliveryScreen} options={{ title: '' }} />
    </Stack.Navigator>
  );
}
TSX

cat > "$A"/screens/DeliveriesScreen.tsx <<'TSX'
import { FlatList, Pressable, Text } from 'react-native';
import { useDeliveries } from '../hooks/useDeliveries';
import { ParcelCard } from '../components/ParcelCard';

export function DeliveriesScreen({ navigation }: any) {
  const { data = [] } = useDeliveries();
  return (
    <FlatList
      data={data}
      keyExtractor={(d: any) => d.id}
      ListEmptyComponent={<Text>Nothing on the way.</Text>}
      renderItem={({ item }) => (
        <Pressable onPress={() => navigation.navigate('Delivery', { id: item.id })}>
          <ParcelCard title={item.title} state={item.state} />
        </Pressable>
      )}
    />
  );
}
TSX

cat > "$A"/screens/DeliveryScreen.tsx <<'TSX'
import { useState } from 'react';
import { ScrollView, Text, View } from 'react-native';
import { useDelivery } from '../hooks/useDelivery';
import { StatusRow } from '../components/StatusRow';
import { CollectAgainBar } from '../components/CollectAgainBar';
import { ChangeLockerSheet } from '../components/ChangeLockerSheet';
import { CodeSheet } from '../components/CodeSheet';
import { Loading } from '../components/Loading';
import { theme } from '../theme/theme';

export function DeliveryScreen({ route, navigation }: any) {
  const { data: delivery } = useDelivery(route.params.id);
  const [sheet, setSheet] = useState<'change' | 'code' | null>(null);

  if (!delivery) return <Loading />;

  const locker = delivery.locker;
  const canCollect = Boolean(locker?.online) && delivery.window.open;

  return (
    <View style={{ flex: 1, backgroundColor: theme.bg }}>
      <ScrollView contentContainerStyle={{ padding: theme.space(4) }}>
        <Text style={theme.h1}>{delivery.title}</Text>
        {delivery.events.map((event: any) => (
          <StatusRow key={event.id} event={event} />
        ))}
      </ScrollView>

      {delivery.state === 'reheld' && (
        <CollectAgainBar
          label={locker?.label}
          canCollect={canCollect}
          showChange={!delivery.oversize}
          onSeeMap={() => navigation.navigate('Lockers', { lockerId: locker?.id })}
          onChangeLocker={() => setSheet('change')}
          onCollect={() => setSheet('code')}
        />
      )}

      {sheet === 'change' && <ChangeLockerSheet delivery={delivery} onClose={() => setSheet(null)} />}
      {sheet === 'code' && <CodeSheet delivery={delivery} onClose={() => setSheet(null)} />}
    </View>
  );
}
TSX

cat > "$A"/components/CollectAgainBar.tsx <<'TSX'
import { Pressable, Text, View } from 'react-native';
import { theme } from '../theme/theme';

interface Props {
  label?: string;
  canCollect: boolean;
  showChange: boolean;
  onSeeMap: () => void;
  onChangeLocker: () => void;
  onCollect: () => void;
}

// Pinned to the bottom of the delivery screen. Two lines: the title, then the three actions.
export function CollectAgainBar({ label, canCollect, showChange, onSeeMap, onChangeLocker, onCollect }: Props) {
  return (
    <View style={theme.bar}>
      <Text style={theme.barTitle} numberOfLines={2}>
        Collect again{label ? `: ${label}` : ''}
      </Text>
      <View style={theme.barActions}>
        <Pressable onPress={onSeeMap}>
          <Text style={theme.link}>See locker map</Text>
        </Pressable>
        {showChange && (
          <Pressable onPress={onChangeLocker}>
            <Text style={theme.link}>Change locker</Text>
          </Pressable>
        )}
        <Pressable onPress={onCollect} disabled={!canCollect} style={[theme.button, !canCollect && theme.buttonDisabled]}>
          <Text style={theme.buttonText}>Collect</Text>
        </Pressable>
      </View>
    </View>
  );
}
TSX

cat > "$A"/components/StatusRow.tsx <<'TSX'
import { Text, View } from 'react-native';
import { theme } from '../theme/theme';

export function StatusRow({ event }: { event: { courier: string; status: string; note?: string } }) {
  return (
    <View style={theme.row}>
      <Text style={theme.rowText}>
        {event.courier} · {event.status}
      </Text>
      {event.note ? <Text style={theme.rowText}>{event.note}</Text> : null}
    </View>
  );
}
TSX

cat > "$A"/screens/LockersScreen.tsx <<'TSX'
import { View } from 'react-native';
import { useLockers } from '../hooks/useLockers';
import { LockerMap } from '../components/LockerMap';

// The Lockers tab: every locker bank on a map. Opens centred on route.params.lockerId when it is given.
export function LockersScreen({ route }: any) {
  const { data: lockers = [] } = useLockers();
  return (
    <View style={{ flex: 1 }}>
      <LockerMap lockers={lockers} focusId={route.params?.lockerId} />
    </View>
  );
}
TSX

cat > "$A"/screens/ReturnsScreen.tsx <<'TSX'
import { FlatList, Text } from 'react-native';
import { useReturns } from '../hooks/useReturns';
import { ParcelCard } from '../components/ParcelCard';

export function ReturnsScreen() {
  const { data = [] } = useReturns();
  return (
    <FlatList
      data={data}
      keyExtractor={(r: any) => r.id}
      ListEmptyComponent={<Text>No returns yet.</Text>}
      renderItem={({ item }) => <ParcelCard title={item.title} state={item.droppedOff ? 'dropped off' : 'open'} />}
    />
  );
}
TSX

cat > "$A"/screens/SettingsScreen.tsx <<'TSX'
import { ScrollView, Switch, Text } from 'react-native';
import { useAccount } from '../hooks/useAccount';
import { theme } from '../theme/theme';

export function SettingsScreen() {
  const { data: account } = useAccount();
  return (
    <ScrollView contentContainerStyle={{ padding: theme.space(4) }}>
      <Text style={theme.h1}>{account?.name}</Text>
      <Text>Text me the code</Text>
      <Switch value={Boolean(account?.sms)} />
      <Text>Remind me on the last day</Text>
      <Switch value={Boolean(account?.lastDay)} />
    </ScrollView>
  );
}
TSX

cat > "$A"/screens/LoginScreen.tsx <<'TSX'
import { useState } from 'react';
import { Pressable, Text, TextInput, View } from 'react-native';
import { sendMagicLink } from '../api/auth';
import { theme } from '../theme/theme';

export function LoginScreen() {
  const [phone, setPhone] = useState('');
  return (
    <View style={{ padding: theme.space(4) }}>
      <Text style={theme.h1}>Parcelry</Text>
      <TextInput value={phone} onChangeText={setPhone} keyboardType="phone-pad" placeholder="Mobile number" />
      <Pressable style={theme.button} onPress={() => sendMagicLink(phone)}>
        <Text style={theme.buttonText}>Text me a link</Text>
      </Pressable>
    </View>
  );
}
TSX

cat > "$A"/components/SessionGate.tsx <<'TSX'
import type { ReactNode } from 'react';
import { useAccount } from '../hooks/useAccount';
import { LoginScreen } from '../screens/LoginScreen';
import { Loading } from './Loading';

export function SessionGate({ children }: { children: ReactNode }) {
  const { data, error } = useAccount();
  if (error) return <LoginScreen />;
  if (!data) return <Loading />;
  return <>{children}</>;
}
TSX

for name in ParcelCard Loading ChangeLockerSheet CodeSheet LockerMap EmptyList Chip Sheet Banner Divider IconButton Avatar; do
  sed -e "s/__NAME__/$name/g" > "$A/components/$name.tsx" <<'TSX'
import type { ReactNode } from 'react';
import { Text, View } from 'react-native';
import { theme } from '../theme/theme';

export function __NAME__(props: { title?: string; state?: string; children?: ReactNode; [key: string]: any }) {
  return (
    <View style={theme.card}>
      {props.title ? <Text style={theme.cardTitle}>{props.title}</Text> : null}
      {props.state ? <Text style={theme.muted}>{props.state}</Text> : null}
      {props.children}
    </View>
  );
}
TSX
done

app_hook_names=("useDelivery" "useDeliveries" "useReturns" "useLockers" "useAccount" "useCouriers")
app_hook_paths=("deliveries" "deliveries" "returns" "lockers" "account" "couriers")
for i in 0 1 2 3 4 5; do
  sed -e "s/__NAME__/${app_hook_names[$i]}/g" -e "s/__PATH__/${app_hook_paths[$i]}/g" > "$A/hooks/${app_hook_names[$i]}.ts" <<'TS'
import { useEffect, useState } from 'react';
import { get } from '../api/http';

export function __NAME__(id?: string) {
  const [data, setData] = useState<any>(undefined);
  const [error, setError] = useState<Error | null>(null);
  useEffect(() => {
    get(id ? `/__PATH__/${id}` : '/__PATH__').then(setData).catch(setError);
  }, [id]);
  return { data, error };
}
TS
done

cat > "$A"/api/http.ts <<'TS'
import { getToken } from './session';

const BASE = 'https://api.parcelry.example';

export async function get(path: string) {
  const res = await fetch(BASE + path, { headers: { authorization: `Bearer ${await getToken()}` } });
  if (!res.ok) throw new Error(`GET ${path} ${res.status}`);
  return res.json();
}

export async function post(path: string, body?: unknown) {
  const res = await fetch(BASE + path, {
    method: 'POST',
    headers: { authorization: `Bearer ${await getToken()}`, 'content-type': 'application/json' },
    body: JSON.stringify(body ?? {}),
  });
  if (!res.ok) throw new Error(`POST ${path} ${res.status}`);
  return res.json();
}
TS

cat > "$A"/api/session.ts <<'TS'
import * as SecureStore from 'expo-secure-store';

export function getToken() {
  return SecureStore.getItemAsync('parcelry.token');
}

export function setToken(token: string) {
  return SecureStore.setItemAsync('parcelry.token', token);
}
TS

cat > "$A"/api/auth.ts <<'TS'
import { post } from './http';

export function sendMagicLink(phone: string) {
  return post('/auth/magic-link', { phone });
}
TS

cat > "$A"/api/deliveries.ts <<'TS'
import { post } from './http';

export function moveDelivery(id: string, lockerId: string) {
  return post(`/deliveries/${id}/move`, { lockerId });
}

export function requestCode(id: string) {
  return post(`/deliveries/${id}/code`);
}
TS

cat > "$A"/theme/theme.ts <<'TS'
const space = (n: number) => n * 4;

export const theme = {
  space,
  bg: '#ffffff',
  h1: { fontSize: 24, fontWeight: '600' as const, marginBottom: space(3) },
  muted: { color: '#6b7280' },
  link: { color: '#0f766e', fontSize: 15 },
  row: { paddingVertical: space(2), borderBottomWidth: 1, borderBottomColor: '#e5e7eb' },
  rowText: { fontSize: 15, fontWeight: '500' as const, color: '#1c1f23' },
  card: { padding: space(3), borderRadius: 10, borderWidth: 1, borderColor: '#e5e7eb', marginBottom: space(2) },
  cardTitle: { fontSize: 16, fontWeight: '600' as const },
  bar: { padding: space(3), borderTopWidth: 1, borderTopColor: '#e5e7eb', backgroundColor: '#ffffff' },
  barTitle: { fontSize: 16, fontWeight: '600' as const, marginBottom: space(2) },
  barActions: { flexDirection: 'row' as const, alignItems: 'center' as const, gap: space(3) },
  button: { marginLeft: 'auto' as const, paddingVertical: space(2), paddingHorizontal: space(4), borderRadius: 10, backgroundColor: '#0f766e' },
  buttonDisabled: { opacity: 0.5 },
  buttonText: { color: '#ffffff', fontWeight: '600' as const },
};
TS

cat > "$A"/README.md <<'MD'
# Parcelry phone app

React Native with Expo. Four tabs: Deliveries, Lockers, Returns, Settings (`navigation/Tabs.tsx`).
`npm install && npm start`.
MD
