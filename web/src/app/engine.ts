import { Engine } from '@kage/engine';
import { Injectable } from '@microphi/di';

// @kage/engine knows no framework: the app makes its Engine an injection
// token here, so every import of it goes through this file.
Injectable()(Engine);

export { Engine };
export type { DeviceInfo, EngineEvent } from '@kage/engine';
