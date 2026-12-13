import type { Address } from 'viem';

/**
 * Where the relay registry lives: Sonic testnet for now. The local stack
 * points the dev server at its own chain with VITE_CHAIN_RPC and
 * VITE_CONTRACT.
 */
export const environment = {
  chainRpc: import.meta.env['VITE_CHAIN_RPC'] || 'https://rpc.testnet.soniclabs.com',
  contract: (import.meta.env['VITE_CONTRACT'] ||
    '0xDef8fcc55e816997aDF30a0c2521C2E5876Ad342') as Address,
};
