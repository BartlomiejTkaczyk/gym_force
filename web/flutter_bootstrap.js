{{flutter_js}}
{{flutter_build_config}}

// Flutter 3.47 tests WasmGC and WebGL but opts WebKit out by default.
// Older Safari versions can pass the WasmGC test and still fail to start.
const safari = navigator.userAgent.match(/Version\/(\d+)\.(\d+).*Safari\//);
const supportedSafari = !!safari &&
    (+safari[1] > 26 || (+safari[1] === 26 && +safari[2] >= 2));

// Keep a way to compare both builds on the same device.
const useJavaScript = new URLSearchParams(location.search).get('wasm') === '0';
_flutter.loader.load({
  config: useJavaScript
      ? { renderer: 'canvaskit' }
      : { wasmAllowList: { webkit: supportedSafari } },
});
