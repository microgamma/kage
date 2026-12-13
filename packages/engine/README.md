# @kage/engine

kage in the browser: js-libp2p (WebSockets to relays, WebRTC between
browsers) around the protocol core, `kage-web`, in WebAssembly. The kage web
app runs on it, and so can any page that wants to talk kage.

TypeScript source, no build step: a Vite app imports it as it is. Build the
core first, from the repo root: `scripts/build-wasm.sh` (into `wasm/`).

```ts
import { Libp2pEngine } from '@kage/engine';

const engine = new Libp2pEngine();
engine.open('default').subscribe(({ peerId, address }) => { … });
const statement = engine.linkMessage(wallet);   // the wallet signs it once
engine.link(signature);
engine.start(relays).subscribe((event) => { … });
const id = engine.send(to, 'hello');
```

- `new Libp2pEngine({ wasm })`: where the core's `.wasm` is. By default the
  copy in this package, which Vite emits as an asset; pass a URL, a
  `Response` or a compiled module to serve it yourself.
- `open(profile, { ephemeral: true })`: fresh keys in memory only, gone with
  the page. A page can run several engines, each with its own profile or an
  ephemeral device; the core is loaded once.
- `send(to, text, { device })`: to one device of `to` (a peer id from an
  incoming event's `device`) instead of all of them.
- `markRead(from, device, id)` sends a read receipt.
- Messages are up to 10 MiB.

`Engine` is the abstract class an app injects; it depends on no framework.
With `@microphi/di`, make it a token with `Injectable()(Engine)` and provide
`{ provide: Engine, useClass: Libp2pEngine }`.

`rxjs` is a peer dependency: the app's copy is used.
