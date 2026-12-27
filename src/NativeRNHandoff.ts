import type { TurboModule } from 'react-native';
import { TurboModuleRegistry } from 'react-native';

export interface Spec extends TurboModule {
  becomeCurrent(id: string, type: string, title: string, userInfoJson: string, url: string): void;
  invalidateActivity(id: string): void;
}

export default TurboModuleRegistry.getEnforcing<Spec>('RNHandoff');
