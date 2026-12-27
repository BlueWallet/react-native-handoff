import React, { useEffect, useRef } from 'react';
import NativeRNHandoff from './src/NativeRNHandoff';

let nextId = 0;

export default function Handoff({ type, title = '', userInfo, url = '' }) {
  const id = useRef(null);
  if (id.current === null) id.current = String(++nextId);
  const userInfoJson = JSON.stringify(userInfo ?? {});

  useEffect(() => {
    const activityId = id.current;
    if (!type || (!url && userInfoJson === '{}')) return;
    NativeRNHandoff.becomeCurrent(activityId, type, title, userInfoJson, url);
    return () => NativeRNHandoff.invalidateActivity(activityId);
  }, [type, title, userInfoJson, url]);

  return null;
}
