import { Observable } from 'rxjs';
import { DeviceInfo, EngineEvent, OpenOptions, SendOptions } from './events';

/**
 * The peer engine as an app sees it. The real one is js-libp2p around the
 * protocol core in WebAssembly (`Libp2pEngine`); tests provide a fake.
 *
 * No framework here: an app that injects it registers this class as its
 * token (with `@microphi/di`, `Injectable()(Engine)`).
 */
export abstract class Engine {
  /** Opens (or makes) this browser's device for `profile`. */
  abstract open(profile: string, options?: OpenOptions): Observable<DeviceInfo>;
  /** The message the wallet at `address` signs to link the device. */
  abstract linkMessage(address: string): string;
  /** Completes the link with the wallet's signature; returns the address. */
  abstract link(signature: string): string;
  /** Runs the engine on `relays`; completes never, errors if it cannot start. */
  abstract start(relays: string[]): Observable<EngineEvent>;
  /** Queues `text` to every device of `to`, or only `options.device`;
   * returns the message id. */
  abstract send(to: string, text: string, options?: SendOptions): string;
  abstract markRead(from: string, device: string, id: string): void;
}
