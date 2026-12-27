import type { ComponentType } from 'react';

export interface HandoffProps {
  type: string;
  title?: string;
  userInfo?: object;
  url?: string;
}

declare const Handoff: ComponentType<HandoffProps>;
export default Handoff;
