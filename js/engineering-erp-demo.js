const demoFrame = document.querySelector("#erp-demo-frame");
const demoShell = document.querySelector("#erp-demo-shell");
const demoStatus = document.querySelector("#erp-demo-status");
const fullscreenButton = document.querySelector("#erp-fullscreen-button");
const loadingIndicator = demoShell.querySelector(".demo-loading-indicator");

const loadingTimer = window.setTimeout(() => {
    loadingIndicator.querySelector("span:last-child").textContent = "Still waiting for the application. Open it directly if it remains blank.";
    demoStatus.textContent = "The demonstration is taking longer than expected. Use the direct link if it remains blank.";
}, 15000);

demoFrame.addEventListener("load", () => {
    window.clearTimeout(loadingTimer);
    demoShell.classList.remove("is-loading");
    demoShell.setAttribute("aria-busy", "false");
    demoStatus.textContent = "The embedded page responded. If it shows an access error or remains blank, open the demonstration directly.";
});

if (!document.fullscreenEnabled || typeof demoShell.requestFullscreen !== "function") {
    fullscreenButton.hidden = true;
} else {
    fullscreenButton.addEventListener("click", async () => {
        try {
            if (document.fullscreenElement === demoShell) {
                await document.exitFullscreen();
            } else {
                await demoShell.requestFullscreen();
            }
        } catch (error) {
            demoStatus.textContent = "Full-screen view is unavailable in this browser. Open the demonstration directly instead.";
        }
    });

    document.addEventListener("fullscreenchange", () => {
        fullscreenButton.textContent = document.fullscreenElement === demoShell ? "Exit full screen" : "Full screen";
    });
}
