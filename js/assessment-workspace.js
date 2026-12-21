const frame = document.getElementById('assessment-portal-frame');
const shell = document.getElementById('portal-frame-shell');
const message = document.getElementById('portal-message');
const retryButton = document.getElementById('portal-retry');
const status = document.getElementById('portal-status');
const frameUrl = frame.dataset.src;
const handshakeTimeoutMs = 15000;

let timeoutId;
let connected = false;

function isAppsScriptOrigin(origin) {
  let url;
  try {
    url = new URL(origin);
  } catch {
    return false;
  }

  return url.protocol === 'https:'
    && url.origin === origin
    && (
      url.hostname === 'script.google.com'
      || /^[a-z0-9-]+-script\.googleusercontent\.com$/i.test(url.hostname)
    );
}

function removeHandshakeListener() {
  window.removeEventListener('message', handlePortalMessage);
  window.clearTimeout(timeoutId);
}

function handlePortalMessage(event) {
  const data = event.data;
  if (
    !isAppsScriptOrigin(event.origin)
    || !event.source
    || typeof event.source.postMessage !== 'function'
    || !data
    || data.type !== 'TDS_CSL_EMBED_READY_V1'
    || typeof data.nonce !== 'string'
    || !/^[a-f0-9]{32}$/i.test(data.nonce)
  ) {
    return;
  }

  event.source.postMessage(
    { type: 'TDS_CSL_EMBED_ACK_V1', nonce: data.nonce },
    event.origin,
  );
  connected = true;
  window.clearTimeout(timeoutId);
  window.removeEventListener('message', handlePortalMessage);
  shell.classList.remove('is-connecting', 'has-error');
  shell.setAttribute('aria-busy', 'false');
  status.textContent = 'Connected to the assessment portal.';
}

function startPortal() {
  connected = false;
  shell.classList.remove('has-error');
  shell.classList.add('is-connecting');
  shell.setAttribute('aria-busy', 'true');
  retryButton.hidden = true;
  message.textContent = 'Connecting securely to the assessment portal…';

  window.removeEventListener('message', handlePortalMessage);
  window.addEventListener('message', handlePortalMessage);
  timeoutId = window.setTimeout(() => {
    if (connected) return;
    shell.classList.remove('is-connecting');
    shell.classList.add('has-error');
    shell.setAttribute('aria-busy', 'false');
    message.textContent = 'The secure connection could not be established. Open this page from the approved TDS domain, then try again.';
    retryButton.hidden = false;
    status.textContent = 'Unable to connect securely to the assessment portal.';
  }, handshakeTimeoutMs);

  frame.src = frameUrl;
}

function handlePageHide() {
  removeHandshakeListener();
}

function handlePageShow(event) {
  if (event.persisted) {
    window.addEventListener('pagehide', handlePageHide);
    startPortal();
  }
}

retryButton.addEventListener('click', startPortal);
window.addEventListener('pagehide', handlePageHide);
window.addEventListener('pageshow', handlePageShow);
startPortal();
