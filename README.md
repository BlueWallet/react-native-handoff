# react-native-handoff

A React Native TurboModule for advertising iOS Handoff activities. Requires the React Native New Architecture. Other platforms render nothing.

Install the package and run `pod install` in the app's iOS directory. Add each supported activity type to `NSUserActivityTypes` in the app's Info.plist. The app is responsible for handling incoming activities through its application or scene delegate.

```jsx
import Handoff from 'react-native-handoff';

<Handoff
  type="com.example.myapp.page"
  title="Example page"
  userInfo={{ pageId: '123' }}
/>
```

An optional `url` provides a web continuation. The activity is updated when its props change and invalidated on unmount. `userInfo` must be JSON-serializable; avoid including secrets or data the receiving device does not need.
