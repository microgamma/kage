/** Engine events as `kage-web` hands them over: Unix seconds, strings for ids. */
export type Via = 'direct' | 'mailbox';

export type EngineEvent =
  | { type: 'reachable' }
  | { type: 'offline' }
  | {
      type: 'received';
      id: string;
      from: string;
      device: string;
      text: string;
      sentAt: number;
      receivedAt: number;
      via: Via;
    }
  | {
      type: 'sent';
      id: string;
      to: string;
      device: string;
      via: Via;
      at: number;
    }
  | { type: 'noDevices'; id: string; to: string; at: number }
  | {
      type: 'undeliverable';
      id: string;
      to: string;
      device: string;
      reason: string;
      at: number;
    }
  | {
      type: 'receipt';
      id: string;
      from: string;
      device: string;
      kind: 'delivered' | 'read';
      at: number;
    }
  | {
      type: 'sentElsewhere';
      id: string;
      to: string;
      device: string;
      text: string;
      sentAt: number;
      receivedAt: number;
    };

export interface OpenOptions {
  /** Fresh keys kept in memory only: nothing is read from or written to
   * `localStorage`, and the device is gone with the page. */
  ephemeral?: boolean;
}

export interface SendOptions {
  /** Only this device of the recipient (its peer id), e.g. to answer the
   * device a request came from. */
  device?: string;
}

/** This browser as a device. */
export interface DeviceInfo {
  peerId: string;
  /** The wallet it acts for, once linked. */
  address: string | null;
}
